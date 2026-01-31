function web {
    param(
    [Parameter(Position=0, Mandatory=$true)]
	[string]$Action = "info",

    [Parameter(Position=1)]
    [string]$PathOrName = ".",

    [Parameter(Position=2)]
    [string]$Name
    )
}