Set-StrictMode -Version 3.0

class FileLogger {

    [string] $LogFile

    FileLogger(
        [string] $logFile
    ) {

        if ([string]::IsNullOrWhiteSpace($logFile)) {
            throw [System.ArgumentException]::new(
                "Log file path cannot be empty.",
                "logFile"
            )
        }

        # $this.LogFile = [System.IO.Path]::GetFullPath($logFile)
        [string]$resolvedPath = $logFile

        if (-not [System.IO.Path]::IsPathRooted($resolvedPath)) {

            $resolvedPath = Join-Path `
                -Path (Get-Location).Path `
                -ChildPath $resolvedPath

        }

        $this.LogFile = [System.IO.Path]::GetFullPath($resolvedPath)

        $directory = [System.IO.Path]::GetDirectoryName($this.LogFile)

        if (-not [System.IO.Directory]::Exists($directory)) {
            [System.IO.Directory]::CreateDirectory($directory) | Out-Null
        }

    }

    [void] Write(
        [LogEntry] $entry
    ) {

        if ($null -eq $entry) {
            return
        }

        [System.IO.File]::AppendAllText(
            $this.LogFile,
            $entry.ToString() + [Environment]::NewLine,
            [System.Text.Encoding]::UTF8
        )

    }

}