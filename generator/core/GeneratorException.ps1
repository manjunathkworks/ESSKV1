Set-StrictMode -Version 3.0

class GeneratorException : EsskException {

    GeneratorException([string] $message)
        : base($message) {
    }

    GeneratorException(
        [string] $message,
        [System.Exception] $innerException)
        : base($message, $innerException) {
    }
}