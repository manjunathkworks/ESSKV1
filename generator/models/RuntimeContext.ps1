Set-StrictMode -Version 3.0

class RuntimeContext {

    [string] $WorkingDirectory

    [string] $OutputDirectory

    [string] $ProfileName

    [string] $TemplateName

    [RuntimeEnvironment] $Environment

    [GeneratorState] $GeneratorState

    [VersionInfo] $Version

    [datetime] $StartTime

    RuntimeContext() {

        $this.WorkingDirectory = ""

        $this.OutputDirectory = ""

        $this.ProfileName = ""

        $this.TemplateName = ""

        # Default environment.
        # EnvironmentService will determine the actual runtime environment
        # during the bootstrap phase.
        $this.Environment = [RuntimeEnvironment]::Development

        # Initial state of every generator execution.
        $this.GeneratorState = [GeneratorState]::Initialized

        # Framework version.
        $this.Version = [VersionInfo]::new(
            0,
            1,
            0
        )

        # Store timestamps in UTC.
        $this.StartTime = [datetime]::UtcNow
    }

    [TimeSpan] GetElapsedTime() {

        return [datetime]::UtcNow - $this.StartTime
    }

    [bool] HasOutputDirectory() {

        return -not [string]::IsNullOrWhiteSpace(
            $this.OutputDirectory
        )
    }

    [string] ToString() {

        return @"
Working Directory : $($this.WorkingDirectory)
Output Directory  : $($this.OutputDirectory)
Profile           : $($this.ProfileName)
Template          : $($this.TemplateName)
Environment       : $($this.Environment)
State             : $($this.GeneratorState)
Version           : $($this.Version)
Started           : $($this.StartTime.ToString("u"))
"@
    }
}