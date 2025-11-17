# money.bee

A beautiful cross-platform spending tracker app with automatic bank transaction tracking and manual entry options.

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

- **React Native** - Cross-platform mobile framework
- **Expo** - Development platform and tooling
- **Plaid API** - Bank account linking and transaction sync
- **Supabase** - Backend database and authentication
- **EAS** - Expo Application Services for builds and deployment

## Getting Started

### Prerequisites

- Node.js 18+
- npm or yarn
- Expo Go app (for testing on device)
- EAS CLI (installed globally)

### Installation

```bash
# Install dependencies
npm install

# Start the development server
npm start

# Run on iOS simulator
npm run ios

# Run on Android emulator
npm run android

# Run in web browser
npm run web
```

### EAS Build

This project is configured with EAS (Expo Application Services):

```bash
# Build for iOS
eas build --platform ios

# Build for Android
eas build --platform android

# Build for both platforms
eas build --platform all
```

## Project Structure

```
money.bee/
├── app/                    # App screens (Expo Router)
├── components/             # Reusable UI components
├── constants/              # App constants and configuration
├── hooks/                  # Custom React hooks
├── assets/                 # Images, fonts, and other assets
├── scripts/                # Utility scripts
├── app.json                # Expo configuration
└── eas.json                # EAS Build configuration
```

## Design System

### Colors
- Peachy Orange: `#F5B894`
- Cream Background: `#FAF7F2`
- Dark Text: `#2C2C2C`
- Light Text: `#8B8B8B`

### Fonts
- **System fonts** - Default React Native fonts
- **Custom fonts** - Can be added via expo-font

## Roadmap

### Phase 1: Setup (Current)
- [x] Expo project initialization
- [x] EAS configuration
- [ ] Core UI components
- [ ] Data models
- [ ] Mock data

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

Built with React Native and Expo
