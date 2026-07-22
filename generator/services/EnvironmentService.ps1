

using namespace System.Runtime.InteropServices
using namespace System.Security.Principal
Set-StrictMode -Version 3.0
class EnvironmentService {

    EnvironmentService() {
    }

    [string] GetOperatingSystem() {
        return [RuntimeInformation]::OSDescription
    }

    [string] GetPowerShellVersion() {
        # return $PSVersion.ToString()
          return [System.Management.Automation.PSVersionInfo]::PSVersion.ToString()
    }

    [string] GetCurrentUser() {
        return [System.Environment]::UserName
    }

    [string] GetMachineName() {
        return [System.Environment]::MachineName
    }

    [string] GetCurrentDirectory() {
        return (Get-Location).Path
        
    }

    [string] GetFrameworkVersion() {
        return [System.Environment]::Version.ToString()
    }

    [string] GetProcessArchitecture() {
        return [RuntimeInformation]::ProcessArchitecture.ToString()
    }

    [bool] IsWindows() {
        return [RuntimeInformation]::IsOSPlatform(
            [OSPlatform]::Windows
        )
    }

    [bool] IsLinux() {
        return [RuntimeInformation]::IsOSPlatform(
            [OSPlatform]::Linux
        )
    }

    [bool] IsMacOS() {
        return [RuntimeInformation]::IsOSPlatform(
            [OSPlatform]::OSX
        )
    }

    [bool] IsAdministrator() {

        if (-not $this.IsWindows()) {
            return $false
        }

        $identity = [WindowsIdentity]::GetCurrent()

        $principal = [WindowsPrincipal]::new($identity)

        return $principal.IsInRole(
            [WindowsBuiltInRole]::Administrator
        )
    }

    [string] ToString() {

        return "EnvironmentService (OS=$($this.GetOperatingSystem()), PowerShell=$($this.GetPowerShellVersion()))"

    }

}