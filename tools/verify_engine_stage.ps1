# Compatibility entry point for the pinned upstream helper, in a fresh process.
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Helper,
    [Parameter(Mandatory)][string]$Stage,
    [Parameter(Mandatory)][string]$Sets
)
$ErrorActionPreference = 'Stop'
. $Helper
Assert-EngineStage -Stage $Stage -SetNames ($Sets.Split('|'))
