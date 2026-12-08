# Live demo: edit ad.json, then run  .\tailor.ps1          -> Studio reloads with the change
#                                     .\tailor.ps1 -Render  -> also renders renders\tv-<name>.mp4 and plays it
param([switch]$Render)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$ad = Get-Content ad.json -Raw | ConvertFrom-Json
$row = [ordered]@{
  name          = $ad.name
  brand         = $ad.brand
  barTitle      = $ad.barTitle
  featuredLabel = $ad.featuredLabel
  accent        = $ad.accent
  products      = ($ad.products | ConvertTo-Json -Compress -AsArray)
}
@{ rows = @($row) } | ConvertTo-Json -Depth 5 | Set-Content regions.json -Encoding utf8

# Studio previews the variable defaults in index.html, so copy the same values there.
$html = Get-Content index.html -Raw
$m = [regex]::Match($html, "data-composition-variables='([^']*)'")
if (-not $m.Success) { throw "data-composition-variables not found in index.html" }
$vars = [System.Net.WebUtility]::HtmlDecode($m.Groups[1].Value) | ConvertFrom-Json
foreach ($v in $vars) { if ($row.Contains($v.id)) { $v.default = $row[$v.id] } }
$attr = ($vars | ConvertTo-Json -Compress -Depth 5 -AsArray).Replace('&','&amp;').Replace("'",'&#39;')
$html = $html.Substring(0, $m.Groups[1].Index) + $attr + $html.Substring($m.Groups[1].Index + $m.Groups[1].Length)
[IO.File]::WriteAllText("$PWD\index.html", $html)
Write-Host "Updated -> the Studio preview reloads"

if ($Render) {
  $env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User')
  npx -y hyperframes@0.10.21 render --batch regions.json --output "renders/tv-{name}.mp4" --strict-variables
  $out = "renders\tv-$($ad.name).mp4"
  if (Test-Path $out) { Invoke-Item $out }
}
