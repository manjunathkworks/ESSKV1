Set-StrictMode -Version 3.0

class PathUtility {

    static [string] Combine(
        [string[]] $paths
    ) {

        if ($null -eq $paths -or $paths.Count -eq 0) {
            throw [ValidationException]::new(
                "At least one path segment must be provided."
            )
        }

        return [System.IO.Path]::Combine($paths)
    }

    static [string] GetFullPath(
        [string] $path
    ) {

        if ([string]::IsNullOrWhiteSpace($path)) {
            throw [ValidationException]::new(
                "Path cannot be null or empty."
            )
        }

        return [System.IO.Path]::GetFullPath($path)
    }

    static [bool] FileExists(
        [string] $path
    ) {
        return [System.IO.File]::Exists($path)
    }

    static [bool] DirectoryExists(
        [string] $path
    ) {
        return [System.IO.Directory]::Exists($path)
    }

    static [string] GetFileName(
        [string] $path
    ) {
        return [System.IO.Path]::GetFileName($path)
    }

    static [string] GetDirectoryName(
        [string] $path
    ) {
        return [System.IO.Path]::GetDirectoryName($path)
    }

    static [string] GetExtension(
        [string] $path
    ) {
        return [System.IO.Path]::GetExtension($path)
    }

    static [string] GetFileNameWithoutExtension(
        [string] $path
    ) {
        return [System.IO.Path]::GetFileNameWithoutExtension($path)
    }

    static [void] EnsureDirectory(
        [string] $path
    ) {

        if ([string]::IsNullOrWhiteSpace($path)) {
            throw [ValidationException]::new(
                "Directory path cannot be null or empty."
            )
        }

        if (-not [System.IO.Directory]::Exists($path)) {
            [System.IO.Directory]::CreateDirectory($path) | Out-Null
        }
    }

    static [string] ToString() {
        return "PathUtility"
    }

}