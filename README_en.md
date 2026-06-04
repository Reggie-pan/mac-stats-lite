# Mac Stats Lite

[繁體中文](./README.md) | [English](./README_en.md)

An ultra-lightweight, high-performance macOS menu bar system monitor.

## 🌟 Features

- **Extreme Low Footprint**: CPU usage stays near **0.0%** during stable operation.
- **GPU Accelerated Rendering**: Powered by Core Animation (CALayer) to offload rendering from the CPU.
- **Dynamic Icons**: Features Volcano (CPU) and Wave (Memory) monitoring icons.
- **Multi-language Support**: Built-in support for Traditional Chinese and English.
- **Highly Customizable**: Toggle icons, text, or item names as you prefer.
- **Single File Architecture**: The entire project is contained in one Swift file for easy auditing and compilation.

## 🛠 Installation & Usage

### Method 1: Download Pre-compiled Version (Recommended, for general users)
If you are not familiar with coding or do not want to compile it yourself, you can download our pre-packaged release directly:

1. Go to the **GitHub Releases** page of this project and download the latest `Mac_Stats_Lite.zip`.
2. Unzip the downloaded file to get `Mac Stats Lite.app`.
3. Move `Mac Stats Lite.app` to your **Applications** folder.
4. Double-click to run!
   * 💡 *First Launch Tip: Since this App is compiled independently, if macOS displays a security warning saying "cannot be opened because the developer cannot be verified", hold the **Control** key and click `Mac Stats Lite.app`, select **Open**, and then click **Open** again in the confirmation dialog.*

---

### Method 2: Compile & Package Manually (For Developers)
To prevent the terminal (cmd) window from popping up and ensure stable auto-start on boot, you can compile and package the app manually:

1. **Build and Package**:
   Run the following commands in your terminal to compile and structure the App:
   ```bash
   # Compile the executable
   swiftc -O StatsMenu.swift -o StatsMenu -framework SwiftUI -framework AppKit

   # Create App directory structure and copy the executable
   mkdir -p "Mac Stats Lite.app/Contents/MacOS"
   cp StatsMenu "Mac Stats Lite.app/Contents/MacOS/Mac Stats Lite"

   # Create Info.plist configuration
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

2. **Install & Run**:
   Move the packaged `Mac Stats Lite.app` to the `/Applications` directory:
   ```bash
   mv "Mac Stats Lite.app" /Applications/
   ```
   * If you encounter security warnings on the first launch, clear the quarantine attribute with this command in terminal:
     ```bash
     xattr -cr "/Applications/Mac Stats Lite.app"
     ```

---

### Method 3: Direct Binary Execution (For Debugging Only)
If you just want a quick test, compile and run directly (note that this will automatically launch a terminal window):
```bash
swiftc -O StatsMenu.swift -o StatsMenu -framework SwiftUI -framework AppKit
./StatsMenu
```

## 🚀 Auto-start on Boot

1. Make sure you have moved `Mac Stats Lite.app` to the `/Applications` directory.
2. Open **System Settings** > **General** > **Login Items**.
3. Under **Open at Login**, check if any old `StatsMenu` or binary executable exists. If so, select it and click the **-** button to remove it.
4. Click the **+** button and select `/Applications/Mac Stats Lite.app`.

## 📸 Previews

Mac Stats Lite supports various display modes that can be toggled via the menu:

| Display Mode | Preview |
| :--- | :--- |
| **Icon + Text + Name** | ![Full Display](./assets/full_display.png) |
| **Text + Name** | ![Text & Name](./assets/text_name_display.png) |
| **Icon + Text** | ![Icon & Text](./assets/icon_text_display.png) |
| **Text Only** | ![Text Only](./assets/text_only_display.png) |
| **Icon Only** | ![Icon Only](./assets/icon_only_display.png) |

## 📄 License

This project is licensed under the [MIT License](./LICENSE).
