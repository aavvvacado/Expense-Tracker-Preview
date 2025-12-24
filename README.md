# Expense Tracker Preview

A Flutter application to track expenses, built with **Clean Architecture** and **BLoC** state management.

## 🚀 Features

- **Transaction List**: View all transactions with clear visual indicators (Red for expense, Green for income).
- **Search**: Real-time filtering by transaction title.
- **Add Transaction**: specific modal to add new transactions.
- **Theme Support**: Toggle between Dark and Light mode.
- **Pull-to-Refresh**: Refresh the transaction list to reload data.

## 🛠 Architecture

This project follows **Clean Architecture** principles to ensure separation of concerns and maintainability.

### Layers:
1.  **Domain**: Contains `Entities` (Transaction), `Repositories` (interfaces), and Business Logic. Independent of Flutter.
2.  **Data**: Contains `Models` (JSON parsing), `DataSources` (local JSON loading), and `Repositories` (implementation).
3.  **Presentation**: Contains `BLoC` (State Management), `Widgets`, and `Pages`.

### State Management:
- **flutter_bloc**: Used for managing the state of the transaction list (Loading, Loaded, Error) and Search logic.
- **Cubit**: Used for simple Theme toggling.

### Dependency Injection:
- **get_it**: Used for decoupling implementation from interfaces.

## 📦 Steps to Run

1.  **Clone the repository** (or unzip).
2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Run the app**:
    ```bash
    flutter run
    ```
4.  **Run tests**:
    ```bash
    flutter test
    ```

## 📝 Design Decisions

- **Data Loading**: Simulated a 1.5s network delay using `Future.delayed` to mimic real-world API behavior.
- **Search**: Implemented in-memory filtering within the Bloc for immediate feedback.
- **Theming**: Used `ThemeMode` with `Cubit` to allow instant toggling without app restart.
- **Validation**: Basic form validation prevents empty or invalid inputs.

## 🧪 Testing

Includes:
- **Unit Tests**: For `TransactionBloc` to verify Loading and Loaded states.
- **Widget Tests**: For `TransactionItem` to verify UI rendering.
