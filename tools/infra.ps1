param(
    [Parameter(Mandatory)]
    [ValidateSet('up','down','nuke','ps')]
    [string]$Action,

    [string]$Profiles = 'core'
)

$compose = "deploy/compose/docker-compose.yml"

$profileArgs = $Profiles.Split(',') |
    ForEach-Object { '--profile', $_.Trim() }

switch ($Action) {
    'up'   { docker compose -f $compose @profileArgs up -d --wait }
    'down' { docker compose -f $compose --profile '*' down }
    'nuke' { docker compose -f $compose --profile '*' down -v }
    'ps'   { docker compose -f $compose --profile '*' ps }
}