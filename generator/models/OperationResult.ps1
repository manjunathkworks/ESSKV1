

using namespace System.Collections.Generic
Set-StrictMode -Version 3.0
class OperationResult {

    [bool] $Succeeded

    [string] $Message

    [List[ErrorInfo]] $Errors

    [List[ValidationIssue]] $ValidationIssues

    [datetime] $Timestamp

    OperationResult() {
        $this.Succeeded = $true
        $this.Message = ""
        $this.Errors = [List[ErrorInfo]]::new()
        $this.ValidationIssues = [List[ValidationIssue]]::new()
        $this.Timestamp = [datetime]::UtcNow
    }

    OperationResult(
        [bool] $succeeded,
        [string] $message
    ) {
        $this.Succeeded = $succeeded
        $this.Message = $message
        $this.Errors = [List[ErrorInfo]]::new()
        $this.ValidationIssues = [List[ValidationIssue]]::new()
        $this.Timestamp = [datetime]::UtcNow
    }

    [void] AddError(
        [ErrorInfo] $error
    ) {
        if ($null -ne $error) {
            $this.Errors.Add($error)
            $this.Succeeded = $false
        }
    }

    [void] AddValidationIssue(
        [ValidationIssue] $issue
    ) {
        if ($null -ne $issue) {
            $this.ValidationIssues.Add($issue)

            if ($issue.IsError()) {
                $this.Succeeded = $false
            }
        }
    }

    [bool] HasErrors() {
        return $this.Errors.Count -gt 0
    }

    [bool] HasValidationIssues() {
        return $this.ValidationIssues.Count -gt 0
    }

    [string] ToString() {
        return "[{0:u}] Success={1}, Errors={2}, ValidationIssues={3}, Message='{4}'" -f `
            $this.Timestamp,
            $this.Succeeded,
            $this.Errors.Count,
            $this.ValidationIssues.Count,
            $this.Message
    }
}