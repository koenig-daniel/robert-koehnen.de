# Session End — git commit + push
Write-Host ""
Write-Host "=== SESSION END ===" -ForegroundColor Cyan
Write-Host ""

# Guard: niemals Google Fonts CDN einschleppen (DSGVO — siehe CLAUDE.md + datenschutz.html)
$googleFontsHits = Get-ChildItem -Recurse -Include *.html,*.css -Exclude node_modules |
    Select-String -Pattern "fonts\.googleapis\.com|fonts\.gstatic\.com"
if ($googleFontsHits) {
    Write-Host "ABBRUCH: Google-Fonts-CDN-Referenz gefunden - commit/push gestoppt." -ForegroundColor Red
    $googleFontsHits | ForEach-Object { Write-Host "  $($_.Path):$($_.LineNumber)" -ForegroundColor Red }
    Write-Host "Fonts muessen lokal eingebunden sein (fonts.css + fonts/). Bitte beheben und Session-Ende erneut ausfuehren." -ForegroundColor Yellow
    exit 1
}

git add -A
$msg = "Session end " + (Get-Date -Format "yyyy-MM-dd HH:mm")
git diff --cached --quiet
if ($LASTEXITCODE -ne 0) {
    git commit -m $msg
    git push
    Write-Host "Gepusht." -ForegroundColor Green
} else {
    Write-Host "Nichts zu committen." -ForegroundColor Gray
}

Write-Host ""
Write-Host ">>> Claude: Memory fuer diese Session aktualisieren." -ForegroundColor Yellow
