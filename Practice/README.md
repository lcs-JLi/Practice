# Power Evaluator

## Understanding MVVM

MVVM stands for **Model-View-ViewModel**. It is a design pattern that separates an app into three distinct layers:

### Model

The **Model** layer defines the data structures that represent the core information in an app. Models are simple types that hold data and may include computed properties or methods that operate on that data. Crucially, models know nothing about the user interface — they exist purely to represent and manipulate data.

### View Model

The **View Model** layer acts as the intermediary between the Model and the View. It holds the current state of the app, manages user input, performs validation, and exposes data in a form the View can easily display. The View Model contains the business logic — for example, deciding whether input is valid before creating a model instance. Views read from and write to the View Model, but the View Model itself has no knowledge of any specific view's layout or appearance.

### View

The **View** layer is responsible for presenting the user interface. Views observe the View Model for changes and automatically update when the underlying data changes. Views send user actions (like button taps or text input) back to the View Model, but contain no business logic themselves — they simply display what the View Model tells them to display.

## How This App Follows MVVM

### Model — `Power`

The `Power` struct in `Model/Power.swift` represents a single mathematical power expression. It stores a `base` and an `exponent`, and provides computed properties to evaluate the result and format the base and result for display. It conforms to `Identifiable` so it can be used in SwiftUI lists. The Model layer knows nothing about views or view models.

### View Model — `PowerViewModel`

The `PowerViewModel` class in `ViewModels/PowersListViewModel.swift` manages the app's state. It:

- Holds the raw text input from the user (`providedBase`, `providedExponent`).
- Validates that input and produces a `Power` instance when the input is valid, or sets a `recoverySuggestion` error message when it is not.
- Maintains a list of previously saved powers (`powersList`), which is publicly readable but can only be mutated through the `save(_:)` function.
- Uses the `@Observable` macro so that SwiftUI views automatically update when its properties change.

### Views — `ContentView` and `PowerItemView`

The views in the `Views/` folder handle only presentation:

- **`PowersListView`** (`PowersListView.swift`) creates a `PowerViewModel` as its source of truth using `@State`. It binds text fields to the view model's input properties, displays the evaluated power or an error message based on the view model's state, and calls `viewModel.save(_:)` when the user taps the Save button. It contains no validation or business logic.
- **`PowerItemView`** (`PowerItemView.swift`) is a reusable helper view that takes a `Power` model instance and a scale factor, then renders the base, exponent, and result in a formatted layout. It has no dependency on the view model at all — it simply displays the data it is given.

This separation means the Model can be tested independently of any UI, the View Model can be tested without rendering views, and the Views remain simple and focused solely on layout and presentation.
