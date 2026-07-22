Set-StrictMode -Version 3.0

class BootstrapException : EsskException {

    BootstrapException([string] $message)
        : base($message) {
    }

    BootstrapException(
        [string] $message,
        [System.Exception] $innerException)
        : base($message, $innerException) {
    }
}