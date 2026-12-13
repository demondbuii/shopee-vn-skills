#requires -Version 7.0
[CmdletBinding(DefaultParameterSetName='Text')]
param(
    [Parameter(Mandatory, ParameterSetName='Text')][AllowEmptyString()][string]$Text,
    [Parameter(Mandatory, ParameterSetName='File')][string]$InputFile,
    [ValidateRange(0, 2147483647)][int]$MaxChars
)
$ErrorActionPreference = 'Stop'
if ($PSCmdlet.ParameterSetName -eq 'File') {
    $Text = [IO.File]::ReadAllText((Resolve-Path -LiteralPath $InputFile).Path, [Text.Encoding]::UTF8)
}
$normalized = $Text.Normalize([Text.NormalizationForm]::FormC)
# Count Unicode code points, not UTF-16 code units; preserve spaces/newlines.
$pointCount = 0
foreach ($rune in $normalized.EnumerateRunes()) { $pointCount++ }
$hasLimit = $PSBoundParameters.ContainsKey('MaxChars')
$result = [ordered]@{
    normalization = 'NFC'
    code_points = $pointCount
    utf16_units = $normalized.Length
    max_chars = $(if ($hasLimit) { $MaxChars } else { $null })
    within_limit = $(if ($hasLimit) { $pointCount -le $MaxChars } else { $null })
}
$result | ConvertTo-Json -Compress
if ($hasLimit -and $pointCount -gt $MaxChars) { exit 2 }
