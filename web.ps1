function web {
    param (
    [Parameter(Position=0, Mandatory=$true)]
	[string]$Action = "info",

    [Parameter(Position=1)]
    [string]$PathOrName = ".",

    [Parameter(Position=2)]
    [string]$Name
    )

    switch ($Action.ToLower()) {
        "info" { 
            Write-Host "||INFO|| Do `"web new <path or name> [name] to create a new wesite!" -ForegroundColor Green
            Write-Host "||INFO|| Note: <> means a required field and [] means an optional field" -ForegroundColor Green
        }
        Default {
            Write-Host "||ERROR|| Do `"web info`" to get info"
        }
    }
}