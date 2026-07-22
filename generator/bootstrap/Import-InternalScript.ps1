Set-StrictMode -Version 3.0

function Import-InternalScript {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$RelativePath
    )

    $scriptPath = Join-Path -Path $PSScriptRoot -ChildPath "..\$RelativePath"
    $scriptPath = (Resolve-Path $scriptPath).Path

    . $scriptPath
}