Set-StrictMode -Version 3.0

class ConsoleLogger {

    ConsoleLogger() {
    }

    [void] Write(
        [LogEntry] $entry
    ) {

        if ($null -eq $entry) {
            return
        }

        switch ($entry.Level) {

            ([LogLevel]::Trace) {

                Write-Verbose $entry.ToString()
                break

            }

            ([LogLevel]::Debug) {

                Write-Debug $entry.ToString()
                break

            }

            ([LogLevel]::Information) {

                Write-Host $entry.ToString()
                break

            }

            ([LogLevel]::Warning) {

                Write-Warning $entry.ToString()
                break

            }

            ([LogLevel]::Error) {

                Write-Error $entry.ToString()
                break

            }

            ([LogLevel]::Critical) {

                Write-Error $entry.ToString()
                break

            }

            default {

                Write-Host $entry.ToString()

            }

        }

    }

}