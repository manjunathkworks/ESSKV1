Set-StrictMode -Version 3.0

class RuntimeException : EsskException {

    RuntimeException([string] $message)
        : base($message) {
    }

    RuntimeException(
        [string] $message,
        [System.Exception] $innerException)
        : base($message, $innerException) {
    }
}