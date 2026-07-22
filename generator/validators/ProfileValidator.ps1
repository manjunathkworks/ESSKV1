Set-StrictMode -Version 3.0

class ProfileValidator : ValidatorBase {

    ProfileValidator() : base() {
    }

    [OperationResult] Validate(
        [object] $profile
    ) {

        $this.Reset()

        if ($null -eq $profile) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "PROFILE001",
                    "Profile cannot be null.",
                    "Profile",
                    [ValidationSeverity]::Error
                )
            )

            return $this.GetResult()

        }

        if ([string]::IsNullOrWhiteSpace($profile.Name)) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "PROFILE002",
                    "Profile name is required.",
                    "Name",
                    [ValidationSeverity]::Error
                )
            )

        }

        if ([string]::IsNullOrWhiteSpace($profile.Manifest)) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "PROFILE003",
                    "Manifest is required.",
                    "Manifest",
                    [ValidationSeverity]::Error
                )
            )

        }

        if ([string]::IsNullOrWhiteSpace($profile.Template)) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "PROFILE004",
                    "Template is required.",
                    "Template",
                    [ValidationSeverity]::Error
                )
            )

        }

        if ([string]::IsNullOrWhiteSpace($profile.OutputDirectory)) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "PROFILE005",
                    "Output directory is required.",
                    "OutputDirectory",
                    [ValidationSeverity]::Error
                )
            )

        }
        elseif (-not [System.IO.Path]::IsPathRooted($profile.OutputDirectory)) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "PROFILE006",
                    "Output directory must be an absolute path.",
                    "OutputDirectory",
                    [ValidationSeverity]::Warning
                )
            )

        }

        return $this.GetResult()

    }

}