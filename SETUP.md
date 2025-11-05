# money.bee - Setup Instructions

Welcome to money.bee, your iOS spending tracker app!

## Project Structure

```
MoneyBee/
├── App/                    # App entry point
│   └── MoneyBeeApp.swift
├── Views/                  # Main views
│   ├── HomeView.swift
│   └── AddTransactionView.swift
├── Components/             # Reusable UI components
│   ├── WeekSpendingCard.swift
│   ├── TransactionListView.swift
│   ├── MonthlyCalendarView.swift
│   └── BottomNavigationView.swift
├── Models/                 # Data models
│   ├── Transaction.swift
│   └── Budget.swift
├── ViewModels/             # Business logic
│   └── HomeViewModel.swift
├── Services/               # API integrations
│   ├── PlaidService.swift
│   └── SupabaseService.swift
├── Utils/                  # Utilities
│   └── Theme.swift
├── Resources/              # Assets and fonts
│   ├── Fonts/
│   └── Assets.xcassets/
└── Info.plist             # App configuration
```

## Setting Up in Xcode

### Step 1: Create New Xcode Project

1. Open Xcode
2. Select "File" > "New" > "Project"
3. Choose "iOS" > "App"
4. Configure your project:
   - Product Name: `MoneyBee`
   - Team: Select your team
   - Organization Identifier: `com.yourname.moneybee` (or your preference)
   - Interface: **SwiftUI**
   - Language: **Swift**
   - Storage: None (we'll use Supabase)
5. Save the project to a temporary location

### Step 2: Replace Project Contents

1. After creating the project, close Xcode
2. Navigate to the newly created project folder
3. Delete the `MoneyBee` folder inside (the one with Swift files)
4. Copy the `MoneyBee` folder from this repository into the Xcode project folder
5. Open the `.xcodeproj` file again

### Step 3: Add Files to Xcode

1. In Xcode, right-click on the `MoneyBee` folder in the Project Navigator
2. Select "Add Files to MoneyBee"
3. Navigate to the `MoneyBee` folder you just copied
4. Select all the folders (App, Views, Components, Models, ViewModels, Services, Utils, Resources)
5. Make sure "Copy items if needed" is **unchecked** (they're already there)
6. Make sure "Create groups" is selected
7. Click "Add"

### Step 4: Configure Fonts

1. Download Concert One font:
   - Go to [Google Fonts - Concert One](https://fonts.google.com/specimen/Concert+One)
   - Download the font family
   - Extract the ZIP file

2. Add font to Xcode:
   - Drag `ConcertOne-Regular.ttf` into `MoneyBee/Resources/Fonts/` in Xcode
   - Make sure "Copy items if needed" is **checked**
   - Make sure the target is **checked**

3. Verify in Info.plist:
   - Open `Info.plist`
   - Verify the `UIAppFonts` array contains `ConcertOne-Regular.ttf`

### Step 5: Configure App Settings

1. Select the project in Project Navigator
2. Under "Targets" > "MoneyBee" > "General":
   - Set **Minimum Deployments** to iOS 16.0 or higher
   - Set **Supported Destinations** to iPhone only
   - Configure **Bundle Identifier** (e.g., `com.yourname.moneybee`)

3. Under "Signing & Capabilities":
   - Select your team
   - Enable "Automatically manage signing"

### Step 6: Build and Run

1. Select an iPhone simulator (iPhone 14 or newer recommended)
2. Press `Cmd + B` to build
3. Press `Cmd + R` to run

You should see the money.bee app with:
- Peachy orange design (#F5B894) on cream background (#FAF7F2)
- "money.bee" header in Cochin font
- "this week" spending card
- Transaction list
- Monthly calendar
- Bottom navigation

## Design System

The app uses a comprehensive design system defined in `Utils/Theme.swift`:

### Colors
- **Peachy Orange**: `#F5B894` - Primary brand color
- **Cream Background**: `#FAF7F2` - App background
- **Dark Text**: `#2C2C2C` - Primary text
- **Light Text**: `#8B8B8B` - Secondary text

### Typography
- **Cochin**: Numbers and amounts
- **Concert One**: Headers and titles
- **System Rounded**: Body text

### Spacing & Layout
Consistent spacing scale: xs (4), sm (8), md (16), lg (24), xl (32), xxl (48)

## Features Currently Implemented

### ✅ Core UI
- Home screen with spending summary
- Weekly budget tracking
- Transaction list (expandable)
- Monthly calendar with spending indicators
- Manual transaction entry
- Bottom navigation

### ✅ Data Models
- Transaction model with categories
- Budget model (weekly/monthly)
- Spending summary calculations

### 🔄 Coming Next

1. **Plaid Integration** (Service placeholder ready)
   - Link bank accounts
   - Automatic transaction sync
   - Account balance tracking

2. **Supabase Backend** (Service placeholder ready)
   - User authentication
   - Cloud data storage
   - Real-time sync across devices

3. **iOS Widget**
   - Weekly spending widget for home screen
   - Live activity support

4. **Advanced Features**
   - Category-based budgets
   - Spending insights and trends
   - Export to CSV
   - Push notifications for overspending

## Next Steps

### 1. Set Up Plaid Account
1. Sign up at [Plaid Dashboard](https://dashboard.plaid.com)
2. Get your Client ID and Secret
3. Add them to `Services/PlaidService.swift`
4. Install Plaid Link SDK via SPM:
   - `https://github.com/plaid/plaid-link-ios`

### 2. Set Up Supabase Project
1. Create account at [Supabase](https://supabase.com)
2. Create a new project
3. Get your project URL and anon key
4. Add them to `Services/SupabaseService.swift`
5. Install Supabase Swift SDK via SPM:
   - `https://github.com/supabase/supabase-swift`

### 3. Database Schema (Supabase)

Create these tables in your Supabase project:

**transactions**
```sql
CREATE TABLE transactions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES auth.users NOT NULL,
  amount DECIMAL(10, 2) NOT NULL,
  merchant TEXT NOT NULL,
  category TEXT NOT NULL,
  date TIMESTAMP NOT NULL,
  notes TEXT,
  is_manual BOOLEAN DEFAULT true,
  plaid_transaction_id TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);
```

**budgets**
```sql
CREATE TABLE budgets (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES auth.users NOT NULL,
  amount DECIMAL(10, 2) NOT NULL,
  period TEXT NOT NULL,
  start_date TIMESTAMP NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);
```

## Troubleshooting

### Font Not Showing
- Verify the font file is added to the project
- Check Info.plist has the correct font name
- Make sure the font file is included in the target

### Build Errors
- Clean build folder: `Cmd + Shift + K`
- Reset package dependencies if using SPM
- Check minimum deployment target is iOS 16.0+

### Simulator Issues
- Reset simulator: Device > Erase All Content and Settings
- Try a different simulator model

## Support

For issues or questions:
1. Check the code comments in each file
2. Review the SwiftUI documentation
3. Check Plaid and Supabase documentation

## License

This project is open source. Feel free to modify and use as needed!

---

Built with SwiftUI, designed with love 🧡
