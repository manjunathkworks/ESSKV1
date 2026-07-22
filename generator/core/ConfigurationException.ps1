Set-StrictMode -Version 3.0

class ConfigurationException : EsskException {

    ConfigurationException([string] $message)
        : base($message) {
    }

    ConfigurationException(
        [string] $message,
        [System.Exception] $innerException)
        : base($message, $innerException) {
    }
}