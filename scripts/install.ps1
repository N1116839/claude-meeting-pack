# ============================================================
#  線上會議 MCP 懶人包安裝腳本
#  支援平台：Google Meet / Microsoft Teams / Zoom
#  作者：N1116839  |  建立日期：2026-06-03
# ============================================================

param(
    [string]$TldvApiKey    = "",   # tl;dv API Key (Business/Enterprise 帳號)
    [string]$ZoomClientId  = "",   # Zoom OAuth App Client ID
    [string]$ZoomClientSecret = "", # Zoom OAuth App Client Secret
    [string]$ZoomAccountId = "",   # Zoom Account ID
    [string]$TeamsClientId = "",   # Azure AD App Client ID
    [string]$TeamsClientSecret = "",# Azure AD App Client Secret
    [string]$TeamsTenantId = ""    # Azure AD Tenant ID
)

Write-Host "================================================" -ForegroundColor Cyan
Write-Host "  線上會議 MCP 懶人包安裝程式" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan

# ── 1. 確認 Node.js ──────────────────────────────────────
Write-Host "`n[1/5] 確認 Node.js 版本..." -ForegroundColor Yellow
$nodeVersion = node --version 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ 找不到 Node.js，請先安裝：https://nodejs.org" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Node.js $nodeVersion" -ForegroundColor Green

# ── 2. 安裝 tl;dv MCP（三平台通用）───────────────────────
Write-Host "`n[2/5] 安裝 tl;dv MCP（Google Meet + Zoom + Teams）..." -ForegroundColor Yellow
npm install -g @tldv/mcp-server 2>&1 | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ tl;dv MCP 安裝完成" -ForegroundColor Green
} else {
    Write-Host "⚠️  tl;dv MCP 安裝失敗，將使用 npx 模式" -ForegroundColor Yellow
}

# ── 3. 安裝 Zoom MCP ─────────────────────────────────────
Write-Host "`n[3/5] 安裝 Zoom MCP..." -ForegroundColor Yellow
npm install -g @fastmcp-me/zoom-mcp-server 2>&1 | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Zoom MCP 安裝完成" -ForegroundColor Green
} else {
    Write-Host "⚠️  Zoom MCP 安裝失敗，將使用 npx 模式" -ForegroundColor Yellow
}

# ── 4. 安裝 Teams MCP ────────────────────────────────────
Write-Host "`n[4/5] 安裝 Teams MCP..." -ForegroundColor Yellow
npm install -g teams-mcp 2>&1 | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Teams MCP 安裝完成" -ForegroundColor Green
} else {
    Write-Host "⚠️  Teams MCP 安裝失敗，將使用 npx 模式" -ForegroundColor Yellow
}

# ── 5. 寫入 Claude Desktop 設定 ──────────────────────────
Write-Host "`n[5/5] 更新 Claude Desktop 設定..." -ForegroundColor Yellow

$configPath = "$env:APPDATA\Claude\claude_desktop_config.json"
$config = Get-Content $configPath | ConvertFrom-Json

# 建立 PSCustomObject 結構以新增 MCP Servers
$tldvKey    = if ($TldvApiKey)        { $TldvApiKey }        else { "YOUR_TLDV_API_KEY" }
$zoomCid    = if ($ZoomClientId)      { $ZoomClientId }      else { "YOUR_ZOOM_CLIENT_ID" }
$zoomSec    = if ($ZoomClientSecret)  { $ZoomClientSecret }  else { "YOUR_ZOOM_CLIENT_SECRET" }
$zoomAcc    = if ($ZoomAccountId)     { $ZoomAccountId }     else { "YOUR_ZOOM_ACCOUNT_ID" }
$teamsCid   = if ($TeamsClientId)     { $TeamsClientId }     else { "YOUR_TEAMS_CLIENT_ID" }
$teamsSec   = if ($TeamsClientSecret) { $TeamsClientSecret } else { "YOUR_TEAMS_CLIENT_SECRET" }
$teamsTen   = if ($TeamsTenantId)     { $TeamsTenantId }     else { "YOUR_TEAMS_TENANT_ID" }

# tl;dv
$config.mcpServers | Add-Member -NotePropertyName "tldv" -NotePropertyValue ([PSCustomObject]@{
    command = "npx"
    args    = @("-y", "tldv-mcp-server")
    env     = [PSCustomObject]@{ TLDV_API_KEY = $tldvKey }
}) -Force

# Zoom
$config.mcpServers | Add-Member -NotePropertyName "zoom" -NotePropertyValue ([PSCustomObject]@{
    command = "npx"
    args    = @("-y", "@fastmcp-me/zoom-mcp-server")
    env     = [PSCustomObject]@{
        ZOOM_CLIENT_ID     = $zoomCid
        ZOOM_CLIENT_SECRET = $zoomSec
        ZOOM_ACCOUNT_ID    = $zoomAcc
    }
}) -Force

# Teams
$config.mcpServers | Add-Member -NotePropertyName "teams" -NotePropertyValue ([PSCustomObject]@{
    command = "npx"
    args    = @("-y", "teams-mcp")
    env     = [PSCustomObject]@{
        CLIENT_ID     = $teamsCid
        CLIENT_SECRET = $teamsSec
        TENANT_ID     = $teamsTen
    }
}) -Force

$config | ConvertTo-Json -Depth 10 | Out-File $configPath -Encoding utf8
Write-Host "✅ Claude Desktop 設定已更新：$configPath" -ForegroundColor Green

Write-Host "`n================================================" -ForegroundColor Cyan
Write-Host "  安裝完成！請重新啟動 Claude Desktop" -ForegroundColor Green
Write-Host "  接著執行 setup-keys.ps1 填入 API 金鑰" -ForegroundColor Yellow
Write-Host "================================================" -ForegroundColor Cyan
