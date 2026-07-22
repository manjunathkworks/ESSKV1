using namespace System.Collections.Generic
Set-StrictMode -Version 3.0
class ServiceCollection {

    hidden [Dictionary[string, object]] $_services

    ServiceCollection() {
        $this._services = [Dictionary[string, object]]::new()
    }

    [void] Add(
        [string] $name,
        [object] $service
    ) {

        if ([string]::IsNullOrWhiteSpace($name)) {
            throw [ServiceException]::new(
                "Service name cannot be null or empty."
            )
        }

        if ($null -eq $service) {
            throw [ServiceException]::new(
                "Service instance cannot be null."
            )
        }

        if ($this._services.ContainsKey($name)) {
            throw [ServiceException]::new(
                "Service '$name' is already registered."
            )
        }

        $this._services.Add($name, $service)
    }

    [object] Get(
        [string] $name
    ) {

        if (-not $this._services.ContainsKey($name)) {
            throw [ServiceException]::new(
                "Service '$name' is not registered."
            )
        }

        return $this._services[$name]
    }

    [bool] Contains(
        [string] $name
    ) {
        return $this._services.ContainsKey($name)
    }

    [bool] Remove(
        [string] $name
    ) {
        return $this._services.Remove($name)
    }

    [void] Clear() {
        $this._services.Clear()
    }

    [int] get_Count() {
        return $this._services.Count
    }

    [Dictionary[string, object]] GetServices() {
        return $this._services
    }
}