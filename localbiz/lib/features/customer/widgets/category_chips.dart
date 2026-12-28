import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onSelected,
  });

  final List<String> categories;
  final String selectedCategory;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          final selected = category == selectedCategory;
          return ChoiceChip(
            label: Text(_displayCategory(category, l10n)),
            selected: selected,
            onSelected: (_) => onSelected(category),
            showCheckmark: false,
            backgroundColor: colorScheme.surface,
            selectedColor: colorScheme.primary,
            side: BorderSide(
              color: selected ? colorScheme.primary : colorScheme.outline,
              width: 1,
            ),
            labelStyle: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: selected ? colorScheme.onPrimary : colorScheme.onSurface,
              fontFamily: 'InstrumentSans',
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          );
        },
      ),
    );
  }
}

String _displayCategory(String category, AppLocalizations l10n) => switch (category) {
  'All' => l10n.categoryAll,
  'Stationery' => l10n.categoryStationery,
  'Clothing' => l10n.categoryClothing,
  'Footwear' => l10n.categoryFootwear,
  'Electronics' => l10n.categoryElectronics,
  'Grocery' => l10n.categoryGrocery,
  'Food' => l10n.categoryFood,
  'Pharmacy' => l10n.categoryPharmacy,
  'Salon' => l10n.categorySalon,
  'Other' => l10n.categoryOther,
  _ => category,
};
