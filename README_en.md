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

## 🛠 Build & Run

No full Xcode installation required. Just run the following in your terminal:

```bash
swiftc -O StatsMenu.swift -o StatsMenu -framework SwiftUI -framework AppKit
./StatsMenu
```

## 🚀 Auto-start on Boot

1. Move the compiled `StatsMenu` to a stable location (e.g., `/Applications`).
2. Open **System Settings** > **General** > **Login Items**.
3. Under **Open at Login**, click the **+** button and select your `StatsMenu` executable.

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
