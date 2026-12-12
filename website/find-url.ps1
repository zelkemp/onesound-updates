param([string]$list, [string]$out)
$text = Get-Content -Raw -Encoding UTF8 $list
$url = $null
foreach ($line in ($text -split "`n")) {
  if ($line -match '^\W*onesound\s' -and $line -match '([a-z0-9-]+\.pages\.dev)') { $url = 'https://' + $Matches[1]; break }
}
Write-Host ''
if ($url) {
  Set-Content -Encoding UTF8 -Path $out -Value $url
  Write-Host '==============================================' -ForegroundColor Magenta
  Write-Host '  ГОТОВО! Адрес сайта:' -ForegroundColor Green
  Write-Host ''
  Write-Host ('  ' + $url) -ForegroundColor Yellow
  Write-Host ''
  Write-Host '  Адрес сохранён в файл site-url.txt рядом с deploy.bat' -ForegroundColor Gray
  Write-Host '==============================================' -ForegroundColor Magenta
  Start-Process $url
} else {
  Write-Host 'Сайт загружен, но адрес не удалось определить автоматически.' -ForegroundColor Yellow
  Write-Host 'Откройте dash.cloudflare.com -> Workers & Pages -> onesound: адрес вида *.pages.dev вверху.'
  Write-Host $text
}
Write-Host ''
Write-Host 'Новый сайт может открываться 1-2 минуты. Окно можно закрыть.'
