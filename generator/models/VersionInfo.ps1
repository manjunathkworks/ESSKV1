Set-StrictMode -Version 3.0

class VersionInfo {

    [int] $Major

    [int] $Minor

    [int] $Patch

    [string] $PreRelease

    VersionInfo(
        [int] $major,
        [int] $minor,
        [int] $patch
    ) {
        $this.Major = $major
        $this.Minor = $minor
        $this.Patch = $patch
        $this.PreRelease = ""
    }

    VersionInfo(
        [int] $major,
        [int] $minor,
        [int] $patch,
        [string] $preRelease
    ) {
        $this.Major = $major
        $this.Minor = $minor
        $this.Patch = $patch
        $this.PreRelease = $preRelease
    }

    [bool] IsPreRelease() {
        return -not [string]::IsNullOrWhiteSpace($this.PreRelease)
    }

    [Version] ToVersion() {
        return [Version]::new(
            $this.Major,
            $this.Minor,
            $this.Patch
        )
    }

    [string] ToString() {

        if ($this.IsPreRelease()) {
            return "{0}.{1}.{2}-{3}" -f `
                $this.Major,
                $this.Minor,
                $this.Patch,
                $this.PreRelease
        }

        return "{0}.{1}.{2}" -f `
            $this.Major,
            $this.Minor,
            $this.Patch
    }
}