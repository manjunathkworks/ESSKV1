Set-StrictMode -Version 3.0

class TemplateException : EsskException {

    TemplateException([string] $message)
        : base($message) {
    }

    TemplateException(
        [string] $message,
        [System.Exception] $innerException)
        : base($message, $innerException) {
    }
}