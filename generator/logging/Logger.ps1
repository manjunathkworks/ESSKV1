Set-StrictMode -Version 3.0

class Logger {

    [LogLevel] $MinimumLevel

    hidden [System.Collections.Generic.List[object]] $Sinks

    Logger() {

        $this.MinimumLevel = [LogLevel]::Information
        $this.Sinks = [System.Collections.Generic.List[object]]::new()

    }

    [void] AddSink([object] $sink) {

        if ($null -eq $sink) {
            throw [System.ArgumentNullException]::new("sink")
        }

        $this.Sinks.Add($sink)

    }

    [void] RemoveSink([object] $sink) {

        if ($null -ne $sink) {
            $this.Sinks.Remove($sink) | Out-Null
        }

    }

    [void] ClearSinks() {

        $this.Sinks.Clear()

    }

    [void] Log(
        [LogLevel] $level,
        [string] $category,
        [string] $message
    ) {

        if ($level -lt $this.MinimumLevel) {
            return
        }

        $entry = [LogEntry]::new(
            $level,
            $category,
            $message
        )

        foreach ($sink in $this.Sinks) {

            $sink.Write($entry)

        }

    }

    [void] Trace(
        [string] $category,
        [string] $message
    ) {

        $this.Log([LogLevel]::Trace, $category, $message)

    }

    [void] Debug(
        [string] $category,
        [string] $message
    ) {

        $this.Log([LogLevel]::Debug, $category, $message)

    }

    [void] Information(
        [string] $category,
        [string] $message
    ) {

        $this.Log([LogLevel]::Information, $category, $message)

    }

    [void] Warning(
        [string] $category,
        [string] $message
    ) {

        $this.Log([LogLevel]::Warning, $category, $message)

    }

    [void] Error(
        [string] $category,
        [string] $message
    ) {

        $this.Log([LogLevel]::Error, $category, $message)

    }

    [void] Critical(
        [string] $category,
        [string] $message
    ) {

        $this.Log([LogLevel]::Critical, $category, $message)

    }

}