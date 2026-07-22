Set-StrictMode -Version 3.0

class PipelineExecutor {

    PipelineExecutor() {
    }

    [OperationResult] Execute(
        [Pipeline] $pipeline,
        [PipelineContext] $context
    ) {

        if ($null -eq $pipeline) {
            throw [System.ArgumentNullException]::new("pipeline")
        }

        if ($null -eq $context) {
            throw [System.ArgumentNullException]::new("context")
        }

        try {

            if ($null -ne $context.Logger) {

                $context.Logger.Information(
                    "Pipeline",
                    "Pipeline execution started."
                )

            }

            $stopwatch = [System.Diagnostics.Stopwatch]::StartNew()

            $pipeline.Execute($context)

            $stopwatch.Stop()

            if ($null -ne $context.Logger) {

                $context.Logger.Information(
                    "Pipeline",
                    "Pipeline execution completed in $($stopwatch.ElapsedMilliseconds) ms."
                )

            }

        }
        catch {

            if ($null -ne $context.Logger) {

                $context.Logger.Critical(
                    "Pipeline",
                    $_.Exception.Message
                )

            }

            $context.Result.AddError(
                $_.Exception.Message
            )

        }

        return $context.Result

    }

}