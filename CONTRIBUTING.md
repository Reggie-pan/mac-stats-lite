# Contributing to Mac Stats Lite

[繁體中文](./CONTRIBUTING.md) | [English](./CONTRIBUTING_en.md)

歡迎對本專案做出貢獻！以下是一些基本的參與指南：

## 🛠 參與方式

1.  **提交 Issue**：如果您發現 Bug 或有新功能建議，請先提交 Issue 進行討論。
2.  **Pull Requests**： 
    - 請確保您的代碼符合單一檔案 (`StatsMenu.swift`) 的原則，除非有重大架構優化。
    - 提交前請測試 CPU 佔用率，確保不會引入效能回退。
    - 本專案優先考慮「效能」與「極簡」。

## ✒️ 代碼風格

- 本專案採用 Swift 編寫。
- 請保持命名清晰，並對關鍵的 Mach 核心調用或 Core Animation 邏輯進行註解。
