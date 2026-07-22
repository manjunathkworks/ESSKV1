Set-StrictMode -Version 3.0

class PipelineException : EsskException {

    PipelineException([string] $message)
        : base($message) {
    }

    PipelineException(
        [string] $message,
        [System.Exception] $innerException)
        : base($message, $innerException) {
    }
}