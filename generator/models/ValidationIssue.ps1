Set-StrictMode -Version 3.0

class ValidationIssue {

    [string] $Code

    [string] $Message

    [string] $Target

    [ValidationSeverity] $Severity

    [datetime] $Timestamp

    ValidationIssue(
        [string] $code,
        [string] $message,
        [string] $target,
        [ValidationSeverity] $severity
    ) {
        $this.Code = $code
        $this.Message = $message
        $this.Target = $target
        $this.Severity = $severity
        $this.Timestamp = [datetime]::UtcNow
    }

    [bool] IsError() {
        return $this.Severity -eq [ValidationSeverity]::Error
    }

    [bool] IsWarning() {
        return $this.Severity -eq [ValidationSeverity]::Warning
    }

    [bool] IsInformation() {
        return $this.Severity -eq [ValidationSeverity]::Information
    }

    [string] ToString() {

        return "[{0:u}] [{1}] {2} ({3})" -f `
            $this.Timestamp,
            $this.Severity,
            $this.Message,
            $this.Target
    }
}