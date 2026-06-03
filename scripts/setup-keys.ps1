# ============================================================
#  API 金鑰互動設定工具
#  執行後依提示輸入各平台金鑰，自動寫入 Claude Desktop 設定
# ============================================================

Write-Host "================================================" -ForegroundColor Cyan
Write-Host "  線上會議 MCP 金鑰設定工具" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan

Write-Host @"

請依序取得以下金鑰（可跳過不需要的平台）：

[tl;dv]  https://app.tldv.io/settings/api  →  Business/Enterprise 才有 API
[Zoom]   https://marketplace.zoom.us        →  建立 Server-to-Server OAuth App
[Teams]  https://portal.azure.com          →  Azure AD > App registrations

"@ -ForegroundColor Gray

# tl;dv
Write-Host "── tl;dv（三平台通用，建議優先設定）──" -ForegroundColor Yellow
$tldvKey = Read-Host "  TLDV_API_KEY（Enter 略過）"

# Zoom
Write-Host "`n── Zoom ──" -ForegroundColor Yellow
$zoomCid = Read-Host "  ZOOM_CLIENT_ID（Enter 略過）"
$zoomSec = Read-Host "  ZOOM_CLIENT_SECRET（Enter 略過）"
$zoomAcc = Read-Host "  ZOOM_ACCOUNT_ID（Enter 略過）"

# Teams
Write-Host "`n── Microsoft Teams ──" -ForegroundColor Yellow
$teamsCid = Read-Host "  TEAMS_CLIENT_ID（Enter 略過）"
$teamsSec = Read-Host "  TEAMS_CLIENT_SECRET（Enter 略過）"
$teamsTen = Read-Host "  TEAMS_TENANT_ID（Enter 略過）"

# 呼叫主安裝腳本
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
& "$scriptDir\install.ps1" `
    -TldvApiKey $tldvKey `
    -ZoomClientId $zoomCid `
    -ZoomClientSecret $zoomSec `
    -ZoomAccountId $zoomAcc `
    -TeamsClientId $teamsCid `
    -TeamsClientSecret $teamsSec `
    -TeamsTenantId $teamsTen

Write-Host "`n✅ 設定完成！請重新啟動 Claude Desktop。" -ForegroundColor Green
