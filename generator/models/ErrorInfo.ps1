class ErrorInfo {

    [string] $ErrorCode
    [string] $Message
    [System.Exception] $Exception
    [datetime] $Timestamp

    ErrorInfo(
        [string] $errorCode,
        [string] $message
    ) {
        $this.ErrorCode = $errorCode
        $this.Message = $message
        $this.Exception = $null
        $this.Timestamp = [datetime]::UtcNow
    }

    ErrorInfo(
        [string] $errorCode,
        [string] $message,
        [System.Exception] $exception
    ) {
        $this.ErrorCode = $errorCode
        $this.Message = $message
        $this.Exception = $exception
        $this.Timestamp = [datetime]::UtcNow
    }

    [bool] HasException() {
        return $null -ne $this.Exception
    }

    [string] ToString() {
        if ($this.HasException()) {
            return "[{0:u}] {1}: {2} ({3})" -f `
                $this.Timestamp,
                $this.ErrorCode,
                $this.Message,
                $this.Exception.GetType().Name
        }

        return "[{0:u}] {1}: {2}" -f `
            $this.Timestamp,
            $this.ErrorCode,
            $this.Message
    }
}