

using namespace System.IO
using namespace System.Text
Set-StrictMode -Version 3.0
class JsonUtility {

   static [string] Serialize(
    [object] $object
) {
    return [JsonUtility]::Serialize($object, 10)
}

static [string] Serialize(
    [object] $object,
    [int] $depth
) {

    if ($null -eq $object) {
        throw [ValidationException]::new(
            "Object cannot be null."
        )
    }

    return $object |
        ConvertTo-Json `
            -Depth $depth `
            -Compress:$false
}

    static [object] Deserialize(
        [string] $json
    ) {

        if ([string]::IsNullOrWhiteSpace($json)) {
            throw [ValidationException]::new(
                "JSON cannot be null or empty."
            )
        }

        return $json | ConvertFrom-Json
    }

    static [bool] IsValidJson(
        [string] $json
    ) {

        if ([string]::IsNullOrWhiteSpace($json)) {
            return $false
        }

        try {

            $null = $json | ConvertFrom-Json

            return $true

        }
        catch {

            return $false

        }

    }

    static [void] WriteFile(
        [string] $path,
        [object] $object
    ) {

        $json = [JsonUtility]::Serialize($object)

        [FileUtility]::WriteAllText(
            $path,
            $json
        )

    }

    static [object] ReadFile(
        [string] $path
    ) {

        $json = [FileUtility]::ReadAllText(
            $path
        )

        return [JsonUtility]::Deserialize(
            $json
        )

    }

    static [string] Format(
        [string] $json
    ) {

        $object = [JsonUtility]::Deserialize(
            $json
        )

        return [JsonUtility]::Serialize(
            $object
        )

    }

}