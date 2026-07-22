Set-StrictMode -Version 3.0

$ErrorActionPreference = 'Stop'

#region Module Root

$script:ModuleRoot = Split-Path -Parent $PSCommandPath

#endregion

#region Internal Loader

# function Import-InternalScript {
#     [CmdletBinding()]
#     param(
#         [Parameter(Mandatory)]
#         [string]
#         $RelativePath
#     )

#     $filePath = Join-Path -Path $script:ModuleRoot -ChildPath $RelativePath

#     if (-not (Test-Path -LiteralPath $filePath)) {
#         throw "Required module file not found: $RelativePath"
#     }

#     . $filePath
# }
function Import-InternalScript {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$RelativePath
    )

    $filePath = Join-Path -Path $script:ModuleRoot -ChildPath $RelativePath

    # Write-Host "Loading: $RelativePath"

    if (-not (Test-Path -LiteralPath $filePath)) {
        throw "Required module file not found: $RelativePath"
    }

    . $filePath

    # Write-Host "Loaded : $RelativePath"
}


#endregion

#region Load Order
#==============================================================================
# Core
#==============================================================================

Import-InternalScript 'generator/core/RuntimeConstants.ps1'
Import-InternalScript 'generator/core/ExitCode.ps1'
Import-InternalScript 'generator/core/ExecutionStatus.ps1'
Import-InternalScript 'generator/core/RuntimeEnvironment.ps1'
Import-InternalScript 'generator/core/ValidationSeverity.ps1'
Import-InternalScript 'generator/core/GeneratorState.ps1'
Import-InternalScript 'generator/core/EsskException.ps1'
Import-InternalScript 'generator/core/ConfigurationException.ps1'
Import-InternalScript 'generator/core/ValidationException.ps1'
Import-InternalScript 'generator/core/RuntimeException.ps1'
Import-InternalScript 'generator/core/BootstrapException.ps1'
Import-InternalScript 'generator/core/ManifestException.ps1'
Import-InternalScript 'generator/core/ProfileException.ps1'
Import-InternalScript 'generator/core/TemplateException.ps1'
Import-InternalScript 'generator/core/PipelineException.ps1'
Import-InternalScript 'generator/core/GeneratorException.ps1'
Import-InternalScript 'generator/core/ServiceException.ps1'
Import-InternalScript 'generator/core/ServiceLifetime.ps1'

#==============================================================================
# Models
#==============================================================================
Import-InternalScript 'generator/models/ErrorInfo.ps1'
Import-InternalScript 'generator/models/ValidationIssue.ps1'
Import-InternalScript 'generator/models/OperationResult.ps1'
Import-InternalScript 'generator/models/VersionInfo.ps1'
Import-InternalScript 'generator/models/RuntimeContext.ps1'
Import-InternalScript 'generator/models/ServiceDescriptor.ps1'

#==============================================================================
# Services
#==============================================================================
Import-InternalScript 'generator/services/ServiceCollection.ps1'
Import-InternalScript 'generator/services/ServiceProvider.ps1'
Import-InternalScript 'generator/services/RuntimeService.ps1'
Import-InternalScript 'generator/services/EnvironmentService.ps1'

#==============================================================================
# Utilities
#==============================================================================
Import-InternalScript 'generator/utils/StringUtility.ps1'
Import-InternalScript 'generator/utils/PathUtility.ps1'
Import-InternalScript 'generator/utils/FileUtility.ps1'
Import-InternalScript 'generator/utils/JsonUtility.ps1'
Import-InternalScript 'generator/utils/ReflectionUtility.ps1'


#==============================================================================
# Bootstrap
#==============================================================================

Import-InternalScript 'generator/bootstrap/Bootstrapper.ps1'

#==============================================================================
# Validators
#==============================================================================

Import-InternalScript 'generator/validators/ValidatorBase.ps1'
Import-InternalScript 'generator/validators/ManifestValidator.ps1'
Import-InternalScript 'generator/validators/ProfileValidator.ps1'
Import-InternalScript 'generator/validators/TemplateValidator.ps1'


#==============================================================================
# Logging
#==============================================================================

Import-InternalScript 'generator/logging/LogLevel.ps1'
Import-InternalScript 'generator/logging/LogEntry.ps1'
Import-InternalScript 'generator/logging/Logger.ps1'
Import-InternalScript 'generator/logging/ConsoleLogger.ps1'
Import-InternalScript 'generator/logging/FileLogger.ps1'


#==============================================================================
# Pipeline
#==============================================================================

Import-InternalScript 'generator/pipeline/PipelineContext.ps1'
Import-InternalScript 'generator/pipeline/PipelineStage.ps1'
Import-InternalScript 'generator/pipeline/Pipeline.ps1'
Import-InternalScript 'generator/pipeline/PipelineExecutor.ps1'



#endregion


# Phase 1
# Core runtime files will be loaded here as they are implemented.
#
# Example:
# Import-InternalScript 'generator/core/RuntimeConstants.ps1'

#endregion

#region Public Exports

Export-ModuleMember `
    -Function @() `
    -Alias @()

#endregion