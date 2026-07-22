Set-StrictMode -Version 3.0

class PipelineContext {

    [RuntimeContext] $RuntimeContext

    [ServiceProvider] $ServiceProvider

    [Logger] $Logger

    [object] $Manifest

    [object] $Profile

    [object] $Template

    [string] $OutputDirectory

    [OperationResult] $Result

    [bool] $IsCancelled

    PipelineContext() {

        $this.RuntimeContext = $null
        $this.ServiceProvider = $null
        $this.Logger = $null

        $this.Manifest = $null
        $this.Profile = $null
        $this.Template = $null

        $this.OutputDirectory = ""

        $this.Result = [OperationResult]::new()

        $this.IsCancelled = $false

    }

    [void] Cancel() {

        $this.IsCancelled = $true

    }

    [bool] IsCancellationRequested() {

        return $this.IsCancelled

    }

}