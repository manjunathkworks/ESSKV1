Set-StrictMode -Version 3.0

class ConsoleLogger {

    ConsoleLogger() {
    }

    [void] Write(
        [LogEntry] $entry
    ) {

        $color = switch ($entry.Level) {

            ([LogLevel]::Trace)       { "DarkGray" }
            ([LogLevel]::Debug)       { "Gray" }
            ([LogLevel]::Information) { "White" }
            ([LogLevel]::Warning)     { "Yellow" }
            ([LogLevel]::Error)       { "Red" }
            ([LogLevel]::Critical)    { "Magenta" }

            default { "White" }

        }

        Write-Host $entry.ToString() -ForegroundColor $color

    }

}