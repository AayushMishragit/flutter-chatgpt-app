# Security Alerts Dashboard

A Flutter-based frontend application developed for the Bugsmirror Research Pvt. Ltd. Flutter Developer Intern assessment. The dashboard displays application security alerts, supports filtering and sorting, and allows users to resolve open alerts.

## How to Run

**Prerequisites:** Flutter SDK installed and a browser or emulator available.

```bash
# 1. Get project dependencies
flutter pub get

# 2. Check available devices
flutter devices

# 3. Run the application in Chrome
flutter run -d chrome

# 4. Run static analysis
flutter analyze
```

For an Android emulator or connected device:

```bash
flutter run
```

## Project Structure

```text
Frontend_Aayush_Mishra/
│
├── assets/
│   └── alerts.json
│
├── lib/
│   ├── main.dart
│   │
│   ├── models/
│   │   ├── app_model.dart
│   │   ├── alert_model.dart
│   │   └── alert_dataset.dart
│   │
│   ├── data/
│   │   └── alert_repository.dart
│   │
│   ├── providers/
│   │   └── alert_provider.dart
│   │
│   ├── screens/
│   │   ├── dashboard_screen.dart
│   │   ├── alerts_screen.dart
│   │   └── alert_detail_screen.dart
│   │
│   └── widgets/
│       ├── severity_chip.dart
│       ├── summary_card.dart
│       ├── app_alert_card.dart
│       ├── alert_table.dart
│       ├── alert_card.dart
│       ├── alert_filters.dart
│       ├── pagination_controls.dart
│       ├── loading_view.dart
│       └── error_view.dart
│
├── pubspec.yaml
└── README.md
```

### File Responsibilities

| Folder / File              | Responsibility                                                         |
| -------------------------- | ---------------------------------------------------------------------- |
| `assets/`                  | Stores the local JSON dataset.                                         |
| `alerts.json`              | Contains application and security alert records.                       |
| `main.dart`                | Application entry point, theme and Provider setup.                     |
| `models/`                  | Defines application and alert data models.                             |
| `app_model.dart`           | Represents an application and its platform.                            |
| `alert_model.dart`         | Represents an alert and normalizes its data.                           |
| `alert_dataset.dart`       | Parses the complete JSON dataset.                                      |
| `data/`                    | Contains the data access layer.                                        |
| `alert_repository.dart`    | Loads JSON data with a simulated delay and error option.               |
| `providers/`               | Manages shared application state.                                      |
| `alert_provider.dart`      | Stores alerts, calculates dashboard statistics and handles resolution. |
| `screens/`                 | Contains the three main application screens.                           |
| `dashboard_screen.dart`    | Displays alert statistics and applications.                            |
| `alerts_screen.dart`       | Displays, filters, sorts and paginates alerts.                         |
| `alert_detail_screen.dart` | Displays alert information and provides the resolve action.            |
| `widgets/`                 | Contains reusable UI components.                                       |
| `severity_chip.dart`       | Displays severity labels with visual indicators.                       |
| `summary_card.dart`        | Displays dashboard statistics.                                         |
| `app_alert_card.dart`      | Displays application information and open alert counts.                |
| `alert_table.dart`         | Displays alerts in a table layout.                                     |
| `alert_card.dart`          | Displays alerts in a compact card layout.                              |
| `alert_filters.dart`       | Provides application, severity and status filters.                     |
| `pagination_controls.dart` | Handles pagination navigation.                                         |
| `loading_view.dart`        | Displays the loading state.                                            |
| `error_view.dart`          | Displays errors and a retry action.                                    |
| `pubspec.yaml`             | Defines Flutter dependencies and asset configuration.                  |
| `README.md`                | Documents setup, structure and implementation details.                 |

## What Works and What Does Not

### Implemented Features

- Dashboard with total alerts, open alerts and high-severity open alerts.
- Application-wise open alert counts.
- Navigation from an application to its filtered alerts.
- Application, severity and status filters.
- Newest-first and severity-priority sorting.
- Pagination with five alerts per page.
- Alert detail screen with all relevant alert information.
- Resolve confirmation for open alerts.
- Immediate state updates after resolving an alert.
- Loading, error and retry states.
- JSON data normalization for severity, device model, OS version and timestamps.
- Separate application identities for the same application name on different platforms.
- Responsive layouts for different screen widths.

### Not Implemented

- Live backend API integration.
- Database persistence.
- Real-time alert synchronization.
- User authentication.

The application currently uses a local JSON dataset, as permitted by the assessment requirements.

## How AI Helped

### Tools I Used

- ChatGPT – project planning, understanding architecture, implementation guidance, debugging and documentation.

### Two Prompts I Used

**Prompt 1 – Understanding requirements and architecture**

> listen chat i am making a security alerts dashboard proejct in flutter its a complete ui frontend project here are the reuirements and rules assis me me understand i how it will work what willbe he good structure how to implenet i according o the rules and the contraints of it first tell e he flow hen requirements then structure of project and their functionalities

**Prompt 2 – Implementing the application file by file**

> no these code pieces i wan the files full code with all imports and all with one line decription

### One Thing AI Got Wrong and How I Fixed It

The generated code used the Provider package, but the package was not initially configured correctly in my Flutter project. This caused import errors and undefined `Consumer` references. I corrected the dependency/import configuration and verified that the application ran successfully.

### One Part I Changed Myself Without AI

I independently corrected the dependency and import setup in my project and resolved the minor issues that prevented the application from running.

## Questions

### 1. Where does your app keep the list of alerts, and how does the Dashboard find out that an alert was resolved?

The alert records are initially stored in `assets/alerts.json`. The `AlertRepository` loads and parses this JSON data into model objects. The `AlertProvider` maintains the shared alert list and exposes it to the screens through Provider.

When an alert is resolved, the `resolveAlert()` method updates its status in the provider's in-memory list and calls `notifyListeners()`. The Dashboard listens to the provider through `Consumer`, rebuilds when notified and displays the updated statistics.

### 2. What would you change to load alerts from a real API instead of the JSON file?

I would modify the repository layer to make HTTP GET requests to the backend API instead of loading the local JSON asset. The API response would be parsed using the existing models, and the Provider would continue managing the application state.

For resolving an alert, I would send an HTTP PATCH or PUT request to update its status on the backend. I would also handle API errors, authentication, network failures and loading states.

## Video

**Screen Recording:** (https://drive.google.com/drive/folders/184GB4dVGLaQCyLs2wSYnUBLR23-DEuhT?usp=sharing)
