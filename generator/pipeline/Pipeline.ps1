Set-StrictMode -Version 3.0

class Pipeline {

    hidden [System.Collections.Generic.List[PipelineStage]] $Stages

    Pipeline() {

        $this.Stages = [System.Collections.Generic.List[PipelineStage]]::new()

    }

    [void] AddStage(
        [PipelineStage] $stage
    ) {

        if ($null -eq $stage) {
            throw [System.ArgumentNullException]::new("stage")
        }

        $this.Stages.Add($stage)

    }

    [bool] RemoveStage(
        [PipelineStage] $stage
    ) {

        if ($null -eq $stage) {
            return $false
        }

        return $this.Stages.Remove($stage)

    }

    [void] ClearStages() {

        $this.Stages.Clear()

    }

    [PipelineStage[]] GetStages() {

        return $this.Stages.ToArray()

    }

    [int] GetStageCount() {

        return $this.Stages.Count

    }

    [void] Execute(
        [PipelineContext] $context
    ) {

        if ($null -eq $context) {
            throw [System.ArgumentNullException]::new("context")
        }

        foreach ($stage in $this.Stages) {

            if ($context.IsCancellationRequested()) {
                break
            }

            $stage.Execute($context)

        }

    }

}