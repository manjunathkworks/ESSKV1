Set-StrictMode -Version 3.0

class TemplateValidator : ValidatorBase {

    TemplateValidator() : base() {
    }

    [OperationResult] Validate(
        [object] $template
    ) {

        $this.Reset()

        if ($null -eq $template) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "TEMPLATE001",
                    "Template cannot be null.",
                    "Template",
                    [ValidationSeverity]::Error
                )
            )

            return $this.GetResult()

        }

        #
        # Name
        #

        if ([string]::IsNullOrWhiteSpace($template.Name)) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "TEMPLATE002",
                    "Template name is required.",
                    "Name",
                    [ValidationSeverity]::Error
                )
            )

        }

        #
        # Source
        #

        if ([string]::IsNullOrWhiteSpace($template.Source)) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "TEMPLATE003",
                    "Template source is required.",
                    "Source",
                    [ValidationSeverity]::Error
                )
            )

        }
        elseif (-not [System.IO.File]::Exists($template.Source)) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "TEMPLATE005",
                    "Template source file does not exist.",
                    "Source",
                    [ValidationSeverity]::Error
                )
            )

        }

        #
        # Destination
        #

        if ([string]::IsNullOrWhiteSpace($template.Destination)) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "TEMPLATE004",
                    "Template destination is required.",
                    "Destination",
                    [ValidationSeverity]::Error
                )
            )

        }

        #
        # Placeholders
        #

        if ($null -eq $template.Placeholders) {

            $this.GetResult().AddValidationIssue(
                [ValidationIssue]::new(
                    "TEMPLATE007",
                    "No placeholders were defined.",
                    "Placeholders",
                    [ValidationSeverity]::Warning
                )
            )

        }
        else {

            $duplicates = $template.Placeholders |
                Group-Object |
                Where-Object Count -gt 1

            foreach ($placeholder in $duplicates) {

                $this.GetResult().AddValidationIssue(
                    [ValidationIssue]::new(
                        "TEMPLATE006",
                        "Duplicate placeholder '$($placeholder.Name)'.",
                        "Placeholders",
                        [ValidationSeverity]::Error
                    )
                )

            }

        }

        return $this.GetResult()

    }

}