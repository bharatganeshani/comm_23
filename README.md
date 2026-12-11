# LocalBiz

LocalBiz is a Flutter app that connects customers with local shops. Customers can browse shops, view products and offers, and send enquiries. Vendors can manage their shop profile, products, offers, and view analytics.

## Requirements

- Flutter 3.50.2 (stable channel)
- Android device or emulator (API 21+)
- Supabase project
- Google Maps API key for Android

## Setup

1. Clone the repository
2. Run `flutter pub get`
3. Copy `lib/core/constants/supabase_config.example.dart` to `lib/core/constants/supabase_config.dart` and fill in your Supabase URL and anon key
4. Add your Google Maps API key to `android/app/src/main/AndroidManifest.xml`:
   ```xml
   <meta-data
       android:name="com.google.android.geo.API_KEY"
       android:value="YOUR_MAPS_KEY" />
   ```

## Run

```bash
flutter run
```

## Tests

```bash
flutter test
```

## Project Structure

```
lib/
├── app.dart                    # App entry widget with providers
├── main.dart                   # Initializes Supabase and runs App
├── core/
│   ├── constants/              # Supabase configuration
│   ├── services/               # Supabase client, storage, interactions
│   ├── theme/                  # App colors and theme
│   └── utils/                  # Validators and formatters
├── features/
│   ├── auth/                   # Login, register, password reset
│   ├── shops/                  # Shop list, detail, search
│   ├── products/               # Product list, form, detail
│   ├── offers/                 # Offer management
│   ├── enquiries/              # Customer and vendor enquiries
│   ├── vendor/                 # Vendor dashboard, shop management
│   ├── customer/               # Customer home, dashboard
│   ├── analytics/              # Analytics screens and services
│   └── chatbot/                # Chat interface
├── models/                     # Data models
└── shared/
    └── widgets/                # Reusable UI components
```