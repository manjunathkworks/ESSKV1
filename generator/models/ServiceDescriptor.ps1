Set-StrictMode -Version 3.0

class ServiceDescriptor {

    [string] $Name

    [string] $ServiceType

    [ServiceLifetime] $Lifetime

    [string] $Description

    [bool] $IsEnabled

    ServiceDescriptor(
        [string] $name,
        [string] $serviceType,
        [ServiceLifetime] $lifetime
    ) {
        $this.Name = $name
        $this.ServiceType = $serviceType
        $this.Lifetime = $lifetime
        $this.Description = ""
        $this.IsEnabled = $true
    }

    [void] Disable() {
        $this.IsEnabled = $false
    }

    [void] Enable() {
        $this.IsEnabled = $true
    }

    [string] ToString() {
        return "[{0}] {1} ({2}) Enabled={3}" -f `
            $this.Lifetime,
            $this.Name,
            $this.ServiceType,
            $this.IsEnabled
    }
}