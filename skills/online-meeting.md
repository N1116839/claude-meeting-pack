# online-meeting

Use this skill when the user is in or preparing for an online meeting on Google Meet, Microsoft Teams, or Zoom — or wants to review past meeting content.

---

## What this skill does

Activates the full meeting intelligence workflow:
1. **Browser control** via Claude in Chrome (real-time screen view, already installed)
2. **Meeting intelligence** via tl;dv MCP (transcripts, summaries, highlights across all 3 platforms)
3. **Zoom management** via Zoom MCP (schedule, record, list meetings)
4. **Teams management** via Teams MCP (messages, calendar, online meetings)

---

## Trigger phrases (繁體中文)

- 「幫我記錄會議」「開會記錄」「會議摘要」
- 「截取目前會議畫面」「幫我看螢幕」
- 「搜尋上次會議內容」「找上週的會議記錄」
- 「幫我安排 Zoom 會議」「建立 Teams 會議」
- 「這場會議說了什麼」「幫我整理會議重點」

---

## Workflow

### 即時會議輔助（Chrome MCP）
```
使用 mcp__Claude_in_Chrome__preview_screenshot 截取目前畫面
→ 分析畫面內容
→ 依使用者需求：記錄要點 / 回答問題 / 產出摘要
```

### 查詢歷史會議（tl;dv MCP）
```
list_meetings → 列出符合條件的會議
get_meeting(id) → 取得詳細資訊
get_transcript(id) → 取得逐字稿
get_highlights(id) → 取得 AI 重點摘要
```

### Zoom 管理
```
create_meeting → 建立新會議
list_meetings → 列出排程
get_recording → 取得錄影連結
```

### Teams 管理
```
create_online_meeting → 建立線上會議
list_channels → 列出頻道
send_message → 發送訊息
```

---

## 重要限制

| 功能 | 狀態 |
|------|------|
| 截圖看畫面（Chrome 會議） | ✅ 立即可用（Chrome MCP 已安裝） |
| 歷史會議逐字稿/摘要 | ✅ 需 tl;dv Business 帳號 |
| Zoom API 管理 | ✅ 需 Zoom Marketplace OAuth App |
| Teams API 管理 | ✅ 需 Azure AD App 授權 |
| 即時語音辨識 | ❌ 目前不支援 |
| 持續螢幕串流 | ❌ 目前不支援（需手動截圖） |

---

## 快速開始（未設定 API 時）

即使沒有任何 API 金鑰，**Chrome MCP 截圖功能立即可用**：

1. 開啟 Google Meet / Teams / Zoom 網頁版
2. 對 Claude 說：「幫我截取目前的會議畫面」
3. Claude 截圖後可即時分析、記錄、回答問題
