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

## 🛠 安裝與使用

### 方法一：直接下載預編譯版本（最推薦，適合一般使用者）
如果您不熟悉程式碼或不想自己編譯，可以直接下載我們已經打包好的版本：

1. 前往本專案的 **GitHub Releases** 頁面下載最新版的 `Mac_Stats_Lite.zip`。
2. 下載後雙擊解壓縮，會得到 `Mac Stats Lite.app` 應用程式。
3. 將 `Mac Stats Lite.app` 移動到您的 **應用程式 (Applications)** 資料夾下。
4. 雙擊執行即可！
   * 💡 *首次執行提示：因為此 App 為個人獨立編譯，若系統彈出「無法打開，因為無法驗證開發者」的安全性提示，請在 Finder 中，於 `Mac Stats Lite.app` 上**按住 Control 鍵點選滑鼠**，選擇「打開」，在彈出的對話框中再次點選「打開」即可。*

---

### 方法二：自行編譯並打包為 App（適合開發者）
為了防止開啟終端機（cmd）視窗並確保開機啟動穩定性，您也可以手動編譯並封裝成 `.app` 軟體包：

1. **編譯並打包**：
   在終端機中執行以下指令建立 App 結構與設定：
   ```bash
   # 編譯執行檔
   swiftc -O StatsMenu.swift -o StatsMenu -framework SwiftUI -framework AppKit

   # 建立 App 目錄結構並複製執行檔
   mkdir -p "Mac Stats Lite.app/Contents/MacOS"
   cp StatsMenu "Mac Stats Lite.app/Contents/MacOS/Mac Stats Lite"

   # 建立 Info.plist 設定檔
   cat << 'EOF' > "Mac Stats Lite.app/Contents/Info.plist"
   <?xml version="1.0" encoding="UTF-8"?>
   <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
   <plist version="1.0">
   <dict>
       <key>CFBundleExecutable</key>
       <string>Mac Stats Lite</string>
       <key>CFBundleIdentifier</key>
       <string>com.reggie.macstatslite</string>
       <key>CFBundleName</key>
       <string>Mac Stats Lite</string>
       <key>CFBundlePackageType</key>
       <string>APPL</string>
       <key>CFBundleShortVersionString</key>
       <string>1.0</string>
       <key>LSMinimumSystemVersion</key>
       <string>11.0</string>
       <key>LSUIElement</key>
       <true/>
   </dict>
   </plist>
   EOF
   ```

2. **安裝與啟動**：
   將打包好的 `Mac Stats Lite.app` 移動到 `/Applications` 目錄：
   ```bash
   mv "Mac Stats Lite.app" /Applications/
   ```
   * 第一次啟動時，若受 macOS 系統安全性限制而無法開啟，請在終端機執行此指令清除隔離標籤：
     ```bash
     xattr -cr "/Applications/Mac Stats Lite.app"
     ```

---

### 方法三：直接執行二進制檔（僅適合調試）
如果您只是想快速測試，可以直接編譯並執行，但這會自動開啟終端機視窗：
```bash
swiftc -O StatsMenu.swift -o StatsMenu -framework SwiftUI -framework AppKit
./StatsMenu
```

## 🚀 開機自啟動 (Auto-start)

1. 請先確保您已將 `Mac Stats Lite.app` 移動到應用程式目錄 `/Applications`。
2. 開啟 **系統設定** > **一般** > **登入項目**。
3. 在「在登入時打開」清單中，如果存有舊的 `StatsMenu` 或二進制執行檔，請將其選取並按 **-** 號移除。
4. 按一下 **+** 號，選擇 `/Applications/Mac Stats Lite.app`。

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
