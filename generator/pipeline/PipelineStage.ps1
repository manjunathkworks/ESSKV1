Set-StrictMode -Version 3.0

class PipelineStage {

    [string] $Name

    PipelineStage(
        [string] $name
    ) {

        if ([string]::IsNullOrWhiteSpace($name)) {
            throw [System.ArgumentException]::new(
                "Stage name cannot be empty.",
                "name"
            )
        }

        $this.Name = $name

    }

    [void] Execute(
        [PipelineContext] $context
    ) {

        throw [System.NotImplementedException]::new(
            "Pipeline stages must implement Execute()."
        )

    }

    [string] ToString() {

        return $this.Name

    }

}