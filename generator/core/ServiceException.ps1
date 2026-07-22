Set-StrictMode -Version 3.0

class ServiceException : EsskException {

    ServiceException([string] $message)
        : base($message) {
    }

    ServiceException(
        [string] $message,
        [System.Exception] $innerException)
        : base($message, $innerException) {
    }
}