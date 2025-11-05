# money.bee

A beautiful iOS spending tracker app with automatic bank transaction tracking and manual entry options.

## Features

- **Automatic Transaction Tracking** via Plaid API
- **Manual Transaction Entry** for cash and other payments
- **Weekly Spending Widget** for iOS home screen
- **Beautiful Design** with peachy orange (#F5B894) and cream (#FAF7F2) theme
- **Monthly Calendar** with spending indicators
- **Budget Tracking** with visual progress bars
- **Cloud Sync** via Supabase backend

## Screenshots

*Coming soon - build and run to see the app in action!*

## Tech Stack

- **SwiftUI** - Modern iOS UI framework
- **Plaid API** - Bank account linking and transaction sync
- **Supabase** - Backend database and authentication
- **Custom Fonts** - Cochin for numbers, Concert One for headers

## Getting Started

See [SETUP.md](SETUP.md) for detailed setup instructions.

### Quick Start

1. Open Xcode and create a new iOS App project named "MoneyBee"
2. Replace the generated files with the files from this repository
3. Download and add the Concert One font
4. Build and run on iOS Simulator

### Requirements

- Xcode 15.0+
- iOS 16.0+
- Swift 5.9+
- Plaid account (for automatic tracking)
- Supabase account (for backend)

## Project Structure

```
MoneyBee/
├── App/                    # App entry point
├── Views/                  # Main screens
├── Components/             # Reusable UI components
├── Models/                 # Data models
├── ViewModels/             # Business logic
├── Services/               # API integrations
├── Utils/                  # Theme and helpers
└── Resources/              # Fonts and assets
```

## Design System

### Colors
- Peachy Orange: `#F5B894`
- Cream Background: `#FAF7F2`
- Dark Text: `#2C2C2C`
- Light Text: `#8B8B8B`

### Fonts
- **Cochin** - Numbers and amounts
- **Concert One** - Headers
- **SF Pro Rounded** - Body text

## Roadmap

### Phase 1: Setup (Current)
- [x] Project structure
- [x] Core UI components
- [x] Data models
- [x] Mock data
- [ ] Xcode project file

### Phase 2: Backend Integration
- [ ] Supabase authentication
- [ ] Database schema
- [ ] Cloud data sync
- [ ] User profiles

### Phase 3: Plaid Integration
- [ ] Link bank accounts
- [ ] Automatic transaction sync
- [ ] Account balance tracking
- [ ] Transaction categorization

### Phase 4: Widget
- [ ] iOS home screen widget
- [ ] Weekly spending summary
- [ ] Live activities

### Phase 5: Advanced Features
- [ ] Category-based budgets
- [ ] Spending insights
- [ ] Notifications
- [ ] Export data

## Contributing

This is a personal project, but feel free to fork and customize for your own use!

## License

MIT License - See LICENSE file for details

---

Made with SwiftUI
