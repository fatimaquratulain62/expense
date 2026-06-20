# Expense Tracker

A polished Flutter budget tracker with persistent storage, monthly spending overview, category breakdowns, quick expense entry, and editable budget goals.

## Status

Production-ready prototype with data persistence.

## What It Does

* Shows a monthly budget summary with spent, remaining, and used percentage values
* Lets you add expenses from a bottom sheet
* Lets you update the monthly budget goal
* Breaks spending down by category
* Supports swipe-to-delete for transactions
* **Persists data locally** using Hive database - expenses and budget survive app restarts


## Tech Stack

| Technology | Purpose |
| --- | --- |
| Flutter ^3.8.1 | Cross-platform UI framework |
| Material 3 | Modern app design system |
| Hive ^2.2.3 | Local data persistence |
| ChangeNotifier | State management & reactive updates |

## Architecture

Clean, layered architecture for maintainability:

```
lib/
├── main.dart                 # App entry point & theme setup
├── models/                   
│   └── expense.dart          # ExpenseItem & ExpenseCategory data types
├── controllers/              
│   └── budget_controller.dart # Business logic & state management
├── services/                 
│   └── persistence_service.dart # Hive database operations
├── screens/                  
│   ├── budget_home_screen.dart   # Main dashboard screen
│   ├── add_expense_sheet.dart    # Expense entry modal
│   └── budget_settings_sheet.dart # Budget settings modal
└── widgets/                  # Reusable UI components
    ├── overview_card.dart         # Main budget card
    ├── category_progress_tile.dart
    ├── transaction_tile.dart
    ├── quick_action_card.dart
    ├── section_header.dart
    ├── metric_block.dart
    ├── empty_states.dart
    └── ...
```

### Layer Responsibilities

- **Models** - Data type definitions (immutable)
- **Controllers** - Business logic, state mutations, Hive integration
- **Services** - Data persistence layer abstraction
- **Screens** - Page layouts and navigation
- **Widgets** - Reusable, independently testable UI components

## Data Persistence

Expenses and budget settings are automatically saved to the device using Hive:
- Expenses are keyed by `{title}-{date}`
- Budget is stored with a default fallback to $2500
- Data persists across app sessions
- Corrupted entries are gracefully skipped

## Getting Started

```bash
# Install dependencies
flutter pub get

# Run on device/emulator
flutter run

# Run tests
flutter test
```

## Future Improvements

- Recurring expenses and recurring transactions
- Search, filtering, and date range selection
- Advanced charts and spending trends
- Budget alerts and notifications
- Transaction categories with custom icons
- Export transactions to CSV/PDF
- Multiple budget profiles

---

## Author

**Your Name**

GitHub: https://github.com/quratulain-fatimaa


---

## License

This project is licensed under the MIT License.

