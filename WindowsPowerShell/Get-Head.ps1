function Get-Head {
    [CmdletBinding(DefaultParameterSetName = "Path")]
    param(
        [Parameter(Mandatory = $true, Position = 0, ParameterSetName = "Path")]
        [string]$Path,

        [Parameter(ValueFromPipeline = $true, ParameterSetName = "Pipeline")]
        [object]$InputObject,

        [Parameter(Position = 1)]
        [Alias("n")]
        [int]$Lines = 10
    )

    begin {
        # Check if the function is being called after a pipeline operator '|'
        $isPiped = $MyInvocation.ExpectingInput
        
        if ($isPiped) {
            # We use a script block or counter inside the process block for pipeline efficiency
            $script:counter = 0
        } else {
            # Direct file read using Get-Content
            Get-Content -Path $Path -Head $Lines
        }
    }

    process {
        # This block executes for every object passed through the pipeline
        if ($isPiped -and $script:counter -lt $Lines) {
            $InputObject
            $script:counter++
            
            # Optimization: Stop upstream pipeline once we hit our limit
            if ($script:counter -eq $Lines) {
                $System_Management_Automation_CommandProcessor = $null
                throw [System.Management.Automation.PipelineStoppedException]::new()
            }
        }
    }

    end {
        # Clean up global/script scope variable
        if (Test-Path variable:script:counter) { Remove-Variable counter -Scope script }
    }
}

