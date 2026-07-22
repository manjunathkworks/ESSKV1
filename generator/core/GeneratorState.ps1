Set-StrictMode -Version 3.0

enum GeneratorState {

    Initialized = 0

    Loading = 1

    Validating = 2

    Executing = 3

    Completed = 4

    Failed = 5
}