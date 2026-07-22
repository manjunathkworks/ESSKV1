Set-StrictMode -Version 3.0

enum ExitCode {

    Success = 0

    GeneralFailure = 1

    ValidationFailed = 2

    ConfigurationError = 3

    InternalError = 99
}