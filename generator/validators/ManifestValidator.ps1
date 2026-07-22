Set-StrictMode -Version 3.0

class ManifestValidator : ValidatorBase {

    ManifestValidator() : base() {
    }

    [OperationResult] Validate(
        [object] $manifest
    ) {

        $this.Reset()

        if ($null -eq $manifest) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "MANIFEST001",
                    "Manifest cannot be null.",
                    "Manifest",
                    [ValidationSeverity]::Error
                )
            )

            return $this.GetResult()

        }

        #
        # Name
        #

        if ([string]::IsNullOrWhiteSpace($manifest.Name)) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "MANIFEST002",
                    "Manifest name is required.",
                    "Name",
                    [ValidationSeverity]::Error
                )
            )

        }

        #
        # Version
        #

        if ([string]::IsNullOrWhiteSpace($manifest.Version)) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "MANIFEST003",
                    "Manifest version is required.",
                    "Version",
                    [ValidationSeverity]::Error
                )
            )

        }

        #
        # Folders
        #

        if ($null -eq $manifest.Folders) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "MANIFEST004",
                    "Folders collection is required.",
                    "Folders",
                    [ValidationSeverity]::Error
                )
            )

        }
        else {

            $duplicates = $manifest.Folders |
                Group-Object |
                Where-Object Count -gt 1

            foreach ($folder in $duplicates) {

                $this.GetResult().AddValidationIssue(
                    [ValidationIssue]::new(
                        "MANIFEST005",
                        "Duplicate folder '$($folder.Name)'.",
                        "Folders",
                        [ValidationSeverity]::Error
                    )
                )

            }

        }

        #
        # Files
        #

        if ($null -eq $manifest.Files) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "MANIFEST006",
                    "Files collection is required.",
                    "Files",
                    [ValidationSeverity]::Error
                )
            )

        }
        else {

            $duplicates = $manifest.Files |
                Group-Object |
                Where-Object Count -gt 1

            foreach ($file in $duplicates) {

                $this.GetResult().AddValidationIssue(
                    [ValidationIssue]::new(
                        "MANIFEST007",
                        "Duplicate file '$($file.Name)'.",
                        "Files",
                        [ValidationSeverity]::Error
                    )
                )

            }

        }

        return $this.GetResult()

    }

}