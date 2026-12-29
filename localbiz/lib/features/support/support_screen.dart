import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:provider/provider.dart';
import 'package:record/record.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:whisper_wrapper/whisper_wrapper.dart';

import '../../../core/locale/locale_controller.dart';
import '../../../core/services/support_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/checker_background.dart';
import '../../../widgets/chat_bubble.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final SupportService _supportService = SupportService.instance;
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final stt.SpeechToText _speech = stt.SpeechToText();
  final AudioRecorder _voiceRecorder = AudioRecorder();
  final WhisperController _whisper = WhisperController();
  final FlutterTts _tts = FlutterTts();
  Timer? _idleTimer;

  List<Map<String, dynamic>> _messages = [];
  String? _conversationId;
  bool _isSending = false;
  bool _isLoadingConversation = true;
  bool _showStarterPrompts = true;
  bool _showIdleActions = false;
  bool _isChangingConversation = false;
  bool _initialized = false;
  bool _speechInitialized = false;
  bool _speechAvailable = false;
  bool _isListening = false;
  bool _isPreparingVoice = false;
  WhisperLiveSession? _whisperSession;
  StreamSubscription<String>? _whisperPartials;
  String? _speakingMessage;

  static const Duration _idlePromptDelay = Duration(minutes: 10);

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    _messages = [_welcomeEntry()];
    _loadConversation();
    _tts.setCompletionHandler(() {
      if (mounted) setState(() => _speakingMessage = null);
    });
    _tts.setCancelHandler(() {
      if (mounted) setState(() => _speakingMessage = null);
    });
  }

  void _onSpeechStatus(String status) {
    if (!mounted) return;
    final listening = status == 'listening';
    if (_isListening != listening) setState(() => _isListening = listening);
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    if (!mounted || result.recognizedWords.isEmpty) return;
    setState(() => _messageController.text = result.recognizedWords);
    _resetIdleTimer();
  }

  Future<void> _toggleVoiceInput() async {
    if (defaultTargetPlatform == TargetPlatform.windows) {
      await _toggleWhisperVoiceInput();
      return;
    }

    final l10n = AppLocalizations.of(context);
    if (_speech.isListening) {
      await _speech.stop();
      if (mounted) setState(() => _isListening = false);
      return;
    }

    try {
      if (!_speechInitialized) {
        _speechAvailable = await _speech.initialize(
          onStatus: _onSpeechStatus,
          onError: (_) {
            if (mounted) {
              _showSnackBar(
                AppLocalizations.of(context).supportVoiceUnavailable,
              );
            }
          },
        );
        _speechInitialized = true;
      }
      if (!_speechAvailable) {
        _showSnackBar(l10n.supportVoiceUnavailable);
        return;
      }

      final languageCode = context.read<LocaleController>().languageCode;
      final languagePrefix = switch (languageCode) {
        'kn' => 'kn',
        'hi' => 'hi',
        _ => 'en',
      };
      final locales = await _speech.locales();
      stt.LocaleName? selectedLocale;
      for (final locale in locales) {
        final localeId = locale.localeId.replaceAll('_', '-').toLowerCase();
        if (localeId.startsWith(languagePrefix)) {
          selectedLocale = locale;
          break;
        }
      }
      if (selectedLocale == null) {
        _showSnackBar(l10n.supportVoiceLocaleUnavailable);
        return;
      }

      await _speech.listen(
        onResult: _onSpeechResult,
        localeId: selectedLocale.localeId,
        listenFor: const Duration(minutes: 1),
        pauseFor: const Duration(seconds: 4),
      );
      if (mounted) setState(() => _isListening = _speech.isListening);
    } catch (_) {
      _showSnackBar(l10n.supportVoiceUnavailable);
    }
  }

  Future<void> _toggleWhisperVoiceInput() async {
    final l10n = AppLocalizations.of(context);
    if (_isListening) {
      final session = _whisperSession;
      if (session == null) return;
      setState(() => _isListening = false);
      try {
        await _voiceRecorder.stop();
        final transcript = await session.stop();
        if (mounted && transcript.trim().isNotEmpty) {
          setState(() => _messageController.text = transcript.trim());
        }
      } catch (_) {
        if (mounted) _showSnackBar(l10n.supportVoiceUnavailable);
      } finally {
        await _whisperPartials?.cancel();
        _whisperPartials = null;
        _whisperSession = null;
      }
      return;
    }

    if (_isPreparingVoice) return;
    setState(() => _isPreparingVoice = true);
    try {
      if (!await _voiceRecorder.hasPermission()) {
        _showSnackBar(l10n.supportVoiceUnavailable);
        return;
      }

      // The multilingual base model is downloaded once and cached locally.
      final modelPath = await _whisper.downloadModel(WhisperModel.base);
      final pcmStream = await _voiceRecorder.startStream(
        const RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: 16000,
          numChannels: 1,
        ),
      );
      final languageCode = context.read<LocaleController>().languageCode;
      final session = await _whisper.transcribeLive(
        modelPath: modelPath,
        pcm16Stream: pcmStream,
        lang: switch (languageCode) {
          'kn' => 'kn',
          'hi' => 'hi',
          _ => 'en',
        },
      );
      _whisperSession = session;
      _whisperPartials = session.partials.listen((transcript) {
        if (mounted && transcript.trim().isNotEmpty) {
          setState(() => _messageController.text = transcript.trim());
        }
      });
      if (mounted) setState(() => _isListening = true);
    } catch (_) {
      await _voiceRecorder.stop();
      if (mounted) _showSnackBar(l10n.supportVoiceUnavailable);
    } finally {
      if (mounted) setState(() => _isPreparingVoice = false);
    }
  }

  Future<void> _speakReply(String text) async {
    final l10n = AppLocalizations.of(context);
    if (_speakingMessage == text) {
      await _tts.stop();
      if (mounted) setState(() => _speakingMessage = null);
      return;
    }
    try {
      await _tts.stop();
      final languageCode = context.read<LocaleController>().languageCode;
      final voiceLocale = switch (languageCode) {
        'kn' => 'kn-IN',
        'hi' => 'hi-IN',
        _ => 'en-IN',
      };
      await _tts.setLanguage(voiceLocale);
      await _tts.speak(text);
      if (mounted) setState(() => _speakingMessage = text);
    } catch (_) {
      _showSnackBar(l10n.supportVoicePlaybackUnavailable);
    }
  }

  @override
  void dispose() {
    _idleTimer?.cancel();
    _speech.cancel();
    _whisperPartials?.cancel();
    _voiceRecorder.dispose();
    _tts.stop();
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadConversation() async {
    try {
      _conversationId = await _supportService.latestConversationId();
      if (_conversationId != null) {
        final allMessages = await _supportService.loadMessages(
          _conversationId!,
        );
        if (mounted) {
          setState(() {
            _messages.addAll(allMessages);
            _isLoadingConversation = false;
          });
          _scrollToBottom();
          _resetIdleTimer();
        }
      } else {
        if (mounted) {
          setState(() => _isLoadingConversation = false);
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoadingConversation = false);
        _showSnackBar(
          AppLocalizations.of(context).supportLoadFailure(
            e.toString().replaceFirst('Exception: ', ''),
          ),
        );
      }
    }
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty || _isSending) return;

    _idleTimer?.cancel();
    setState(() {
      _messages.add({
        'role': 'user',
        'content': text,
        'created_at': DateTime.now().toIso8601String(),
      });
      _showStarterPrompts = false;
      _showIdleActions = false;
      _isSending = true;
      _messageController.clear();
    });
    _scrollToBottom();

    try {
      final conversationId =
          _conversationId ?? await _supportService.createConversation();
      _conversationId = conversationId;
      if (!mounted) return;
      final result = await _supportService.sendMessage(
        text,
        conversationId,
        context.read<LocaleController>().languageCode,
      );
      _conversationId = result.conversationId;
      if (mounted) {
        setState(() {
          _messages.add({
            'role': 'assistant',
            'content': result.reply,
            'created_at': DateTime.now().toIso8601String(),
          });
          _isSending = false;
        });
        _scrollToBottom();
        _resetIdleTimer();
      }
    } on Exception catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        final errorMessage = e is SupportServiceError
            ? switch (e.code) {
                SupportErrorCode.limit => l10n.assistantLimit,
                SupportErrorCode.timeout => l10n.assistantTimeout,
                SupportErrorCode.signIn => l10n.assistantSignIn,
                SupportErrorCode.unavailable => l10n.assistantUnavailable,
              }
            : l10n.assistantUnavailable;
        setState(() {
          _messages.add({
            'role': 'assistant',
            'content': errorMessage,
            'created_at': DateTime.now().toIso8601String(),
          });
          _isSending = false;
        });
        _scrollToBottom();
        _showSnackBar(errorMessage);
        _resetIdleTimer();
      }
    }
  }

  void _resetIdleTimer() {
    _idleTimer?.cancel();
    if (_showIdleActions && mounted) {
      setState(() => _showIdleActions = false);
    }
    final hasMessages = _messages.any((message) => message['role'] == 'user');
    if (!mounted || _isSending || _conversationId == null || !hasMessages) {
      return;
    }
    _idleTimer = Timer(_idlePromptDelay, () {
      final hasMessages = _messages.any((message) => message['role'] == 'user');
      if (mounted && !_isSending && _conversationId != null && hasMessages) {
        setState(() => _showIdleActions = true);
      }
    });
  }

  Future<void> _startNewChat() async {
    if (_isSending || _isChangingConversation) return;
    _idleTimer?.cancel();
    setState(() {
      _isChangingConversation = true;
      _showIdleActions = false;
    });
    try {
      final newConversationId = await _supportService.startNewConversation(
        _conversationId,
      );
      if (!mounted) return;
      _messageController.clear();
      setState(() {
        _conversationId = newConversationId;
        _messages = [_welcomeEntry()];
        _showStarterPrompts = true;
        _isChangingConversation = false;
      });
      _scrollToBottom();
    } catch (e) {
      if (mounted) {
        setState(() => _isChangingConversation = false);
        _showSnackBar(
          AppLocalizations.of(context).supportStartFailure(
            e.toString().replaceFirst('Exception: ', ''),
          ),
        );
        _resetIdleTimer();
      }
    }
  }

  Future<void> _confirmEndChat() async {
    final l10n = AppLocalizations.of(context);
    final shouldEnd = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.supportEndDeletePrompt),
        content: Text(l10n.supportEndDeleteContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.supportEndChat),
          ),
        ],
      ),
    );
    if (shouldEnd != true || !mounted) return;

    _idleTimer?.cancel();
    setState(() {
      _isChangingConversation = true;
      _showIdleActions = false;
    });
    try {
      await _supportService.endChat(_conversationId);
      if (!mounted) return;
      _messageController.clear();
      setState(() {
        _conversationId = null;
        _messages = [_welcomeEntry()];
        _showStarterPrompts = true;
        _isChangingConversation = false;
      });
      _scrollToBottom();
    } catch (e) {
      if (mounted) {
        setState(() => _isChangingConversation = false);
        _showSnackBar(
          AppLocalizations.of(context).supportEndFailure(
            e.toString().replaceFirst('Exception: ', ''),
          ),
        );
        _resetIdleTimer();
      }
    }
  }

  Map<String, dynamic> _welcomeEntry() => {
    'role': 'assistant',
    'content': AppLocalizations.of(context).assistantWelcome,
    'created_at': DateTime.now().toIso8601String(),
  };

  void _sendStarterPrompt(String prompt) {
    _messageController.text = prompt;
    _sendMessage();
  }

  void _showSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.supportTitle),
        actions: [
          TextButton(onPressed: () {}, child: Text(l10n.supportContactTeam)),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  const CheckerBackground(),
                  ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                    itemCount:
                        _messages.length + (_showStarterPrompts ? 1 : 0) + 1,
                    itemBuilder: (context, index) {
                      if (_showStarterPrompts && index == _messages.length) {
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(48, 8, 8, 12),
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            children: <String>[
                                  l10n.supportPromptGeneral,
                                  l10n.supportPromptProduct,
                                  l10n.supportPromptShop,
                                ]
                                .map(
                                  (prompt) => ActionChip(
                                    label: Text(prompt),
                                    onPressed: _isSending
                                        ? null
                                        : () => _sendStarterPrompt(prompt),
                                  ),
                                )
                                .toList(),
                          ),
                        );
                      }
                      if (index >=
                          _messages.length + (_showStarterPrompts ? 1 : 0)) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 16, bottom: 8),
                          child: Center(
                            child: Text(
                              l10n.assistantFooter,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.secondary,
                              ),
                            ),
                          ),
                        );
                      }
                      final msg = _messages[index];
                      final isUser = msg['role'] == 'user';
                      final text = msg['content'] as String;
                      return ChatBubble(
                        text: text,
                        isUser: isUser,
                        onSpeak: isUser ? null : () => _speakReply(text),
                        speakTooltip: l10n.supportVoiceReply,
                        isSpeaking: _speakingMessage == text,
                      );
                    },
                  ),
                  if (_isLoadingConversation && _messages.length <= 1)
                    Positioned(
                      top: 16,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              colorScheme.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: colorScheme.outline, width: 1),
                ),
              ),
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 8,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (_showIdleActions) _buildIdleActions(colorScheme),
                  if (_isListening || _isPreparingVoice)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          Icon(Icons.mic, color: colorScheme.error, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _isPreparingVoice
                                  ? l10n.supportVoicePreparing
                                  : l10n.supportVoiceListening,
                            ),
                          ),
                        ],
                      ),
                    ),
                  Text(
                    '${_messageController.text.length}/500',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.secondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _messageController,
                          label: '',
                          hint: l10n.assistantAskHint,
                          prefixIcon: Icons.chat_bubble_outline_rounded,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _sendMessage(),
                          onChanged: (_) => _resetIdleTimer(),
                          keyboardType: TextInputType.text,
                          maxLength: 500,
                          maxLines: 3,
                          minLines: 1,
                          suffixIcon: _isSending
                              ? null
                              : IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () => _messageController.clear(),
                                ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      IconButton.filledTonal(
                        tooltip: _isListening
                            ? l10n.supportVoiceStop
                            : l10n.supportVoiceStart,
                        onPressed: _isSending || _isPreparingVoice
                            ? null
                            : _toggleVoiceInput,
                        icon: _isPreparingVoice
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Icon(
                                _isListening
                                    ? Icons.stop_rounded
                                    : Icons.mic_rounded,
                              ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 56,
                        height: 56,
                        child: IconButton.filled(
                          tooltip: l10n.supportSendMessage,
                          onPressed: _isSending ? null : _sendMessage,
                          icon: _isSending
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.send_rounded),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIdleActions(ColorScheme colorScheme) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context).supportIdleTitle,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              OutlinedButton.icon(
                onPressed: _isChangingConversation ? null : _resetIdleTimer,
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text(AppLocalizations.of(context).supportContinue),
              ),
              OutlinedButton.icon(
                onPressed: _isChangingConversation ? null : _startNewChat,
                icon: const Icon(Icons.add_comment_outlined),
                label: Text(AppLocalizations.of(context).supportNewChat),
              ),
              TextButton.icon(
                onPressed: _isChangingConversation ? null : _confirmEndChat,
                icon: const Icon(Icons.delete_outline_rounded),
                label: Text(AppLocalizations.of(context).supportEndChat),
              ),
            ],
          ),
          Text(
            AppLocalizations.of(context).supportIdleExpiry,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
