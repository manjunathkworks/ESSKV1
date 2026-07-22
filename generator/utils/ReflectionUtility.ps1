

using namespace System
Set-StrictMode -Version 3.0
class ReflectionUtility {

    static [Type] GetType(
        [string] $typeName
    ) {

        if ([string]::IsNullOrWhiteSpace($typeName)) {
            throw [ValidationException]::new(
                "Type name cannot be null or empty."
            )
        }

        $type = [Type]::GetType(
            $typeName,
            $false
        )

        if ($null -eq $type) {
            throw [ValidationException]::new(
                "Type '$typeName' was not found."
            )
        }

        return $type
    }

    static [bool] TypeExists(
        [string] $typeName
    ) {

        return $null -ne [Type]::GetType(
            $typeName,
            $false
        )

    }

    static [System.Reflection.PropertyInfo[]] GetProperties(
        [Type] $type
    ) {

        if ($null -eq $type) {
            throw [ValidationException]::new(
                "Type cannot be null."
            )
        }

        return $type.GetProperties()

    }

    static [System.Reflection.MethodInfo[]] GetMethods(
        [Type] $type
    ) {

        if ($null -eq $type) {
            throw [ValidationException]::new(
                "Type cannot be null."
            )
        }

        return $type.GetMethods()

    }

    static [System.Reflection.ConstructorInfo[]] GetConstructors(
        [Type] $type
    ) {

        if ($null -eq $type) {
            throw [ValidationException]::new(
                "Type cannot be null."
            )
        }

        return $type.GetConstructors()

    }

    static [bool] HasProperty(
        [Type] $type,
        [string] $propertyName
    ) {

        return $null -ne $type.GetProperty(
            $propertyName
        )

    }

    static [bool] HasMethod(
        [Type] $type,
        [string] $methodName
    ) {

        return $null -ne $type.GetMethod(
            $methodName
        )

    }

    static [object] CreateInstance(
        [Type] $type
    ) {

        if ($null -eq $type) {
            throw [ValidationException]::new(
                "Type cannot be null."
            )
        }

        return [Activator]::CreateInstance(
            $type
        )

    }

    static [string] ToString() {

        return "ReflectionUtility"

    }

}