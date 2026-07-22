

using namespace System.IO
using namespace System.Text
Set-StrictMode -Version 3.0
class FileUtility {

    static [bool] Exists(
        [string] $path
    ) {

        if ([string]::IsNullOrWhiteSpace($path)) {
            throw [ValidationException]::new(
                "File path cannot be null or empty."
            )
        }

        return [File]::Exists($path)
    }

    static [string] ReadAllText(
        [string] $path
    ) {

        if (-not [File]::Exists($path)) {
            throw [FileNotFoundException]::new(
                "File not found.",
                $path
            )
        }

        return [File]::ReadAllText(
            $path,
            [Encoding]::UTF8
        )
    }

    static [void] WriteAllText(
        [string] $path,
        [string] $content
    ) {

        $directory = [Path]::GetDirectoryName($path)

        if (-not [string]::IsNullOrWhiteSpace($directory)) {
            [Directory]::CreateDirectory($directory) | Out-Null
        }

        [File]::WriteAllText(
            $path,
            $content,
            [Encoding]::UTF8
        )
    }

    static [void] AppendAllText(
        [string] $path,
        [string] $content
    ) {

        [File]::AppendAllText(
            $path,
            $content,
            [Encoding]::UTF8
        )
    }

    static [string[]] ReadAllLines(
        [string] $path
    ) {

        return [File]::ReadAllLines(
            $path,
            [Encoding]::UTF8
        )
    }

    static [void] WriteAllLines(
        [string] $path,
        [string[]] $lines
    ) {

        $directory = [Path]::GetDirectoryName($path)

        if (-not [string]::IsNullOrWhiteSpace($directory)) {
            [Directory]::CreateDirectory($directory) | Out-Null
        }

        [File]::WriteAllLines(
            $path,
            $lines,
            [Encoding]::UTF8
        )
    }

    static [void] Copy(
        [string] $source,
        [string] $destination,
        [bool] $overwrite
    ) {

        [File]::Copy(
            $source,
            $destination,
            $overwrite
        )
    }

    static [void] Move(
        [string] $source,
        [string] $destination
    ) {

        [File]::Move(
            $source,
            $destination
        )
    }

    static [void] Delete(
        [string] $path
    ) {

        if ([File]::Exists($path)) {
            [File]::Delete($path)
        }
    }

}