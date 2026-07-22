Set-StrictMode -Version 3.0

class ProfileException : EsskException {

    ProfileException([string] $message)
        : base($message) {
    }

    ProfileException(
        [string] $message,
        [System.Exception] $innerException)
        : base($message, $innerException) {
    }
}