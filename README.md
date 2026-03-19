# Mac Stats Lite 🚀

[繁體中文](./README.md) | [English](./README_en.md)

一個極致輕量、高效能的 macOS 選單列系統監測工具。

## 🌟 特色

- **極低功耗**：在穩定運行時 CPU 佔用率接近 **0.0%**。
- **GPU 加速繪圖**：使用 Core Animation (CALayer) 進行圖標渲染，完全卸載 CPU 負擔。
- **動態圖標**：包含火山 (Volcano) CPU 監測與波浪 (Wave) 記憶體監測圖標。
- **多語言支持**：內建繁體中文與英文選單。
- **高度自定義**：可自由開關圖示、數值文字、或是顯示項目名稱。
- **單檔案架構**：整個專案由一個 Swift 檔案組成，易於審閱與編譯。

## 🛠 編譯與執行

您不需要安裝 Xcode 完整套裝，只需透過終端機執行：

```bash
swiftc -O StatsMenu.swift -o StatsMenu -framework SwiftUI -framework AppKit
./StatsMenu
```

## 🚀 開機自啟動 (Auto-start)

1. 編譯完畢後，將 `StatsMenu` 檔案移動到穩定的資料夾（例如 `/Applications` 或您的個人工具目錄）。
2. 開啟 **系統設定** > **一般** > **登入項目**。
3. 在「登入時開啟」清單中，按一下 **+** 號並選取您的 `StatsMenu` 執行檔。

## 📸 預覽 (Previews)

本專案支援多種顯示模式，您可以根據喜好在選單中自由切換：

| 顯示模式 | 預覽圖 |
| :--- | :--- |
| **圖示 + 數據文字 + 名稱** | ![Full Display](./assets/full_display.png) |
| **數據文字 + 名稱** | ![Text & Name](./assets/text_name_display.png) |
| **圖示 + 數據文字** | ![Icon & Text](./assets/icon_text_display.png) |
| **僅顯示數據文字** | ![Text Only](./assets/text_only_display.png) |
| **僅顯示圖示** | ![Icon Only](./assets/icon_only_display.png) |

## 📄 授權條款

本專案採用 [MIT License](./LICENSE) 授權。
