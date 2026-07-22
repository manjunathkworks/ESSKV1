Set-StrictMode -Version 3.0

class OperationResult {

    [bool] $Success
    [string] $Message
    [System.Exception] $Exception

    hidden OperationResult(
        [bool] $success,
        [string] $message,
        [System.Exception] $exception
    ) {
        $this.Success = $success
        $this.Message = $message
        $this.Exception = $exception
    }

    static [OperationResult] Success() {
        return [OperationResult]::new($true, [string]::Empty, $null)
    }

    static [OperationResult] Success([string] $message) {
        return [OperationResult]::new($true, $message, $null)
    }

    static [OperationResult] Failure([string] $message) {
        return [OperationResult]::new($false, $message, $null)
    }

    static [OperationResult] Failure(
        [string] $message,
        [System.Exception] $exception
    ) {
        return [OperationResult]::new($false, $message, $exception)
    }

    [string] ToString() {

        if ($this.Success) {
            return "Success"
        }

        if ([string]::IsNullOrWhiteSpace($this.Message)) {
            return "Failure"
        }

        return "Failure : $($this.Message)"
    }
}