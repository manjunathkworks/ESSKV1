Set-StrictMode -Version 3.0

class StringUtility {

    static [bool] IsNullOrEmpty(
        [string] $value
    ) {
        return [string]::IsNullOrEmpty($value)
    }

    static [bool] IsNullOrWhiteSpace(
        [string] $value
    ) {
        return [string]::IsNullOrWhiteSpace($value)
    }

    static [string] Trim(
        [string] $value
    ) {

        if ($null -eq $value) {
            return ""
        }

        return $value.Trim()
    }

    static [bool] EqualsIgnoreCase(
        [string] $left,
        [string] $right
    ) {

        return [string]::Equals(
            $left,
            $right,
            [System.StringComparison]::OrdinalIgnoreCase
        )
    }

    static [string] DefaultIfNullOrWhiteSpace(
        [string] $value,
        [string] $defaultValue
    ) {

        if ([string]::IsNullOrWhiteSpace($value)) {
            return $defaultValue
        }

        return $value
    }

    static [string] Join(
        [string] $separator,
        [string[]] $values
    ) {

        if ($null -eq $values) {
            return ""
        }

        return [string]::Join(
            $separator,
            $values
        )
    }

    static [string] ToUpperInvariant(
        [string] $value
    ) {

        if ($null -eq $value) {
            return ""
        }

        return $value.ToUpperInvariant()
    }

    static [string] ToLowerInvariant(
        [string] $value
    ) {

        if ($null -eq $value) {
            return ""
        }

        return $value.ToLowerInvariant()
    }

}