Set-StrictMode -Version 3.0

class ValidationException : EsskException {

    ValidationException([string] $message)
        : base($message) {
    }

    ValidationException(
        [string] $message,
        [System.Exception] $innerException)
        : base($message, $innerException) {
    }
}