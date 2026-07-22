Set-StrictMode -Version 3.0

class ManifestException : EsskException {

    ManifestException([string] $message)
        : base($message) {
    }

    ManifestException(
        [string] $message,
        [System.Exception] $innerException)
        : base($message, $innerException) {
    }
}