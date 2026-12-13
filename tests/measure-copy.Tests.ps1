$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Path $PSScriptRoot -Parent
foreach ($name in @('shopee-vn-product-title','shopee-vn-product-description')) {
    $script = Join-Path $repoRoot "skills/$name/scripts/Measure-Copy.ps1"
    $decomposed = "Ti$([char]0x00EA)$([char]0x0301)ng Vi$([char]0x00EA)$([char]0x0323)t"
    $result = & pwsh -NoProfile -File $script -Text $decomposed -MaxChars 10 | ConvertFrom-Json
    if ($LASTEXITCODE -ne 0 -or $result.code_points -ne 10 -or -not $result.within_limit) { throw 'NFC check failed' }
    $emoji = & pwsh -NoProfile -File $script -Text 'A😀' | ConvertFrom-Json
    if ($LASTEXITCODE -ne 0 -or $emoji.code_points -ne 2 -or $emoji.utf16_units -ne 3) { throw 'Unicode check failed' }
    $over = & pwsh -NoProfile -File $script -Text 'abc' -MaxChars 2 | ConvertFrom-Json
    if ($LASTEXITCODE -ne 2 -or $over.within_limit) { throw 'Limit check failed' }
    Write-Output "$($name): PASS"
}
exit 0
