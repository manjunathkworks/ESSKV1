Set-StrictMode -Version 3.0

class RuntimeService {

    hidden [RuntimeContext] $_context

    RuntimeService(
        [RuntimeContext] $context
    ) {

        if ($null -eq $context) {
            throw [ServiceException]::new(
                "RuntimeContext cannot be null."
            )
        }

        $this._context = $context
    }

    [RuntimeContext] GetContext() {
        return $this._context
    }

    [string] GetWorkingDirectory() {
        return $this._context.WorkingDirectory
    }

    [string] GetOutputDirectory() {
        return $this._context.OutputDirectory
    }

    [string] GetProfileName() {
        return $this._context.ProfileName
    }

    [string] GetTemplateName() {
        return $this._context.TemplateName
    }

    [RuntimeEnvironment] GetEnvironment() {
        return $this._context.Environment
    }

    [GeneratorState] GetGeneratorState() {
        return $this._context.GeneratorState
    }

    [VersionInfo] GetVersion() {
        return $this._context.Version
    }

    [datetime] GetStartTime() {
        return $this._context.StartTime
    }

    [timespan] GetElapsedTime() {
        return $this._context.GetElapsedTime()
    }

    [string] ToString() {

        return "RuntimeService (Profile=$($this.GetProfileName()), Template=$($this.GetTemplateName()))"

    }

}