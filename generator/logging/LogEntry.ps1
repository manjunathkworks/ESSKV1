Set-StrictMode -Version 3.0

class LogEntry {

    [datetime] $Timestamp
    [LogLevel] $Level
    [string] $Category
    [string] $Message
    [System.Exception] $Exception
    [guid] $CorrelationId

    LogEntry(
        [LogLevel] $level,
        [string] $category,
        [string] $message
    ) {

        $this.Timestamp     = [datetime]::UtcNow
        $this.Level         = $level
        $this.Category      = $category
        $this.Message       = $message
        $this.Exception     = $null
        $this.CorrelationId = [guid]::NewGuid()

    }

    LogEntry(
        [LogLevel] $level,
        [string] $category,
        [string] $message,
        [System.Exception] $exception
    ) {

        $this.Timestamp     = [datetime]::UtcNow
        $this.Level         = $level
        $this.Category      = $category
        $this.Message       = $message
        $this.Exception     = $exception
        $this.CorrelationId = [guid]::NewGuid()

    }

    [string] ToString() {

       $formattedTimestamp = $this.Timestamp.ToString("yyyy-MM-dd HH:mm:ss.fff")

           if ($null -ne $this.Exception) {

        return "[{0}] [{1}] [{2}] {3} ({4})" -f `
            $formattedTimestamp,
            $this.Level,
            $this.Category,
            $this.Message,
            $this.Exception.Message

    }

    return "[{0}] [{1}] [{2}] {3}" -f `
        $formattedTimestamp,
        $this.Level,
        $this.Category,
        $this.Message


    }

}