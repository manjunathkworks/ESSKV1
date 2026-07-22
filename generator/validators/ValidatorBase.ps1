Set-StrictMode -Version 3.0

class ValidatorBase {

    hidden [OperationResult] $_result

    ValidatorBase() {
        $this.Reset()
    }

    [void] Reset() {
        $this._result = [OperationResult]::new()
    }

    [OperationResult] GetResult() {
        return $this._result
    }

    [bool] HasErrors() {
        return $this._result.HasErrors()
    }

    [bool] HasWarnings() {

        foreach ($issue in $this._result.ValidationIssues) {

            if ($issue.Severity -eq [ValidationSeverity]::Warning) {
                return $true
            }

        }

        return $false
    }

    [OperationResult] Validate(
        [object] $input
    ) {
        throw [NotImplementedException]::new(
            "Derived validator must implement Validate()."
        )
    }

}