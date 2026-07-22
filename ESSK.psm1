Set-StrictMode -Version 3.0

$ErrorActionPreference = 'Stop'

#region Module Root

$script:ModuleRoot = Split-Path -Parent $PSCommandPath

#endregion

#region Internal Loader

function Import-InternalScript {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]
        $RelativePath
    )

    $filePath = Join-Path -Path $script:ModuleRoot -ChildPath $RelativePath

    if (-not (Test-Path -LiteralPath $filePath)) {
        throw "Required module file not found: $RelativePath"
    }

    . $filePath
}

#endregion

#region Load Order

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