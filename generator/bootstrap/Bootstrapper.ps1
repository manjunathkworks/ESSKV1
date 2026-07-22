Set-StrictMode -Version 3.0

class Bootstrapper {

    hidden [RuntimeContext] $_runtimeContext
    hidden [ServiceCollection] $_serviceCollection
    hidden [ServiceProvider] $_serviceProvider

    Bootstrapper() {
    }

    [RuntimeContext] Initialize() {

        #
        # Validate PowerShell version
        #
        if ([System.Management.Automation.PSVersionInfo]::PSVersion.Major -lt 7) {
            throw [BootstrapException]::new(
                "ESSK requires PowerShell 7 or later."
            )
        }
        #
        # Create runtime context
        #
        $context = [RuntimeContext]::new()

        $context.WorkingDirectory = (Get-Location).Path
        $context.OutputDirectory = ""
        $context.ProfileName = ""
        $context.TemplateName = ""

        $context.Environment = [RuntimeEnvironment]::Development
        $context.GeneratorState = [GeneratorState]::Initializing
        $context.Version = [VersionInfo]::new(1, 0, 0)

        #
        # Create services
        #
        $services = [ServiceCollection]::new()

        $runtimeService = [RuntimeService]::new($context)
        $environmentService = [EnvironmentService]::new()

        $services.Add(
            "RuntimeService",
            $runtimeService
        )

        $services.Add(
            "EnvironmentService",
            $environmentService
        )

        $provider = [ServiceProvider]::new(
            $services
        )

        #
        # Save state
        #
        $this._runtimeContext = $context
        $this._serviceCollection = $services
        $this._serviceProvider = $provider

        return $context

    }

    [RuntimeContext] GetRuntimeContext() {
        return $this._runtimeContext
    }

    [ServiceProvider] GetServiceProvider() {
        return $this._serviceProvider
    }

}