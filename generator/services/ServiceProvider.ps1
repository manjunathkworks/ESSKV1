Set-StrictMode -Version 3.0

class ServiceProvider {

    hidden [ServiceCollection] $_services

    ServiceProvider(
        [ServiceCollection] $services
    ) {

        if ($null -eq $services) {
            throw [ArgumentNullException]::new("services")
        }

        $this._services = $services
    }

    [object] Get(
        [string] $name
    ) {
        return $this._services.Get($name)
    }

    [bool] Contains(
        [string] $name
    ) {
        return $this._services.Contains($name)
    }

    [System.Collections.Generic.Dictionary[string, object]] GetServices() {
        return $this._services.GetServices()
    }

    [int] get_Count() {
        return $this._services.get_Count()
    }

    [string] ToString() {
        return "ServiceProvider (Services=$($this.get_Count()))"
    }
}