param(
    [Parameter(Mandatory = $true)][string]$Version,
    [string]$Path
)

# Moves everything under "## Unreleased" into a new "## Version X (date)"
# section and leaves an empty "## Unreleased" heading at the top.

if (-not $Path) {
    $Path = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Path) '..\docs\changelog.md'
}

$text = [IO.File]::ReadAllText($Path)
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }

$opts = [Text.RegularExpressions.RegexOptions]::Multiline -bor [Text.RegularExpressions.RegexOptions]::Singleline
$m = [regex]::Match($text, '^## Unreleased[ \t]*\r?\n(?<body>.*?)(?=^## |\z)', $opts)

if (-not $m.Success) {
    Write-Error 'No "## Unreleased" heading in changelog.'
    exit 1
}

$body = $m.Groups['body'].Value.Trim("`r", "`n")
if (-not $body) {
    Write-Error '"## Unreleased" is empty, nothing to release.'
    exit 1
}

$date = Get-Date -Format 'yyyy-MM-dd'
$section = "## Unreleased$nl$nl## Version $Version ($date)$nl$nl$body$nl$nl"
$text = $text.Remove($m.Index, $m.Length).Insert($m.Index, $section)

[IO.File]::WriteAllText($Path, $text, (New-Object Text.UTF8Encoding $false))
Write-Host "Folded Unreleased into Version $Version ($date)"
