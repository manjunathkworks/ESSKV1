Set-StrictMode -Version 3.0

class EsskException : System.Exception {

    [datetime] $Timestamp

    EsskException([string] $message)
        : base($message) {

        $this.Timestamp = Get-Date
    }

    EsskException([string] $message, [System.Exception] $innerException)
        : base($message, $innerException) {

        $this.Timestamp = Get-Date
    }

    [string] ToString() {

        return "[{0:u}] {1}: {2}" -f `
            $this.Timestamp,
            $this.GetType().Name,
            $this.Message
    }
}