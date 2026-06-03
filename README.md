# 線上會議 Claude 懶人包

讓 Claude 輔助你在 **Google Meet、Microsoft Teams、Zoom** 三大平台開會。

## 功能總覽

| 平台 | 即時截圖 | 歷史會議查詢 | 排程管理 |
|------|---------|------------|--------|
| Google Meet | ✅（Chrome MCP） | ✅（tl;dv） | ❌ |
| Microsoft Teams | ✅（Chrome MCP） | ✅（tl;dv） | ✅（Teams MCP） |
| Zoom | ✅（Chrome MCP） | ✅（tl;dv） | ✅（Zoom MCP） |

## 快速安裝

```powershell
# 方法一：互動式設定（推薦）
.\scripts\setup-keys.ps1

# 方法二：直接帶參數
.\scripts\install.ps1 `
  -TldvApiKey "你的金鑰" `
  -ZoomClientId "..." `
  -ZoomClientSecret "..." `
  -ZoomAccountId "..."
```

安裝後**重新啟動 Claude Desktop**。

## 取得 API 金鑰

### tl;dv（最推薦，三平台通吃）
1. 前往 https://app.tldv.io 註冊帳號
2. 升級至 **Business** 方案
3. 前往 Settings → API → 複製 API Key
4. 在設定工具中填入 `TLDV_API_KEY`

### Zoom
1. 前往 https://marketplace.zoom.us
2. 建立 **Server-to-Server OAuth** App
3. 複製 Client ID、Client Secret、Account ID

### Microsoft Teams
1. 前往 https://portal.azure.com
2. Azure Active Directory → App registrations → New registration
3. 授予以下權限（Application 類型）：
   - `Team.ReadBasic.All`
   - `OnlineMeetings.ReadWrite`
   - `ChannelMessage.Read.All`
4. 複製 Client ID、Client Secret、Tenant ID

## 不需要 API 也能用

**Chrome MCP 截圖功能立即可用**，無需任何 API 金鑰。
只要在瀏覽器開啟會議，告訴 Claude「幫我截取目前的會議畫面」即可。

## 目錄結構

```
meeting-pack/
├── README.md
├── scripts/
│   ├── install.ps1       # 主安裝腳本
│   └── setup-keys.ps1    # 互動式金鑰設定
├── config/
│   └── claude_mcp_meeting.json  # MCP 設定範本
└── skills/
    └── online-meeting.md        # Claude Skill 定義
```

## 安裝 Skill 到 Claude Code

將 `skills/online-meeting.md` 複製到你的 Claude Code skills 目錄：

```powershell
Copy-Item ".\skills\online-meeting.md" "$env:USERPROFILE\.claude\skills\"
```
