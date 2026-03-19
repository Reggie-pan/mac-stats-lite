import SwiftUI
import AppKit
import MachO

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem!
    var hostingView: NSHostingView<StatusLabelView>!
    let engine = PerformanceEngine()
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.accessory)
        
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        
        if let button = statusItem.button {
            let contentView = StatusLabelView(engine: engine)
            hostingView = NSHostingView(rootView: contentView)
            
            hostingView.translatesAutoresizingMaskIntoConstraints = false
            hostingView.setAccessibilityElement(false)
            button.addSubview(hostingView)
            
            NSLayoutConstraint.activate([
                hostingView.leadingAnchor.constraint(equalTo: button.leadingAnchor),
                hostingView.trailingAnchor.constraint(equalTo: button.trailingAnchor),
                hostingView.topAnchor.constraint(equalTo: button.topAnchor),
                hostingView.bottomAnchor.constraint(equalTo: button.bottomAnchor)
            ])
            
            button.target = self
            button.action = #selector(handleAction)
            button.sendAction(on: [.leftMouseUp, .rightMouseUp])
        }
    }
    
    @objc func handleAction() {
        let menu = NSMenu()
        
        menu.addItem(NSMenuItem(title: engine.l("display_items"), action: nil, keyEquivalent: ""))
        let cItem = NSMenuItem(title: "  " + engine.l("show_cpu"), action: #selector(toggleC), keyEquivalent: "")
        cItem.state = engine.showCPU ? .on : .off
        menu.addItem(cItem)
        
        let mItem = NSMenuItem(title: "  " + engine.l("show_mem"), action: #selector(toggleM), keyEquivalent: "")
        mItem.state = engine.showMem ? .on : .off
        menu.addItem(mItem)
        
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: engine.l("display_mode"), action: nil, keyEquivalent: ""))
        let iItem = NSMenuItem(title: "  " + engine.l("show_icon"), action: #selector(toggleIcon), keyEquivalent: "")
        iItem.state = engine.showIcon ? .on : .off
        menu.addItem(iItem)
        
        let tItem = NSMenuItem(title: "  " + engine.l("show_text"), action: #selector(toggleText), keyEquivalent: "")
        tItem.state = engine.showText ? .on : .off
        menu.addItem(tItem)
        
        let nItem = NSMenuItem(title: "  " + engine.l("show_name"), action: #selector(toggleName), keyEquivalent: "")
        nItem.state = engine.showName ? .on : .off
        menu.addItem(nItem)
        
        menu.addItem(NSMenuItem.separator())
        
        // 語言切換選單
        let langMenuItem = NSMenuItem(title: engine.l("language"), action: nil, keyEquivalent: "")
        let langSubmenu = NSMenu()
        
        let zhItem = NSMenuItem(title: "繁體中文", action: #selector(setZh), keyEquivalent: "")
        zhItem.state = engine.lang == "zh" ? .on : .off
        langSubmenu.addItem(zhItem)
        
        let enItem = NSMenuItem(title: "English", action: #selector(setEn), keyEquivalent: "")
        enItem.state = engine.lang == "en" ? .on : .off
        langSubmenu.addItem(enItem)
        
        langMenuItem.submenu = langSubmenu
        menu.addItem(langMenuItem)
        
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: engine.l("quit"), action: #selector(quit), keyEquivalent: "q"))
        
        statusItem.menu = menu
        statusItem.button?.performClick(nil)
        statusItem.menu = nil
    }
    
    @objc func setZh() { engine.lang = "zh" }
    @objc func setEn() { engine.lang = "en" }
    
    @objc func toggleC() { engine.showCPU.toggle(); ensureVisible() }
    @objc func toggleM() { engine.showMem.toggle(); ensureVisible() }
    @objc func toggleIcon() { engine.showIcon.toggle(); ensureVisible() }
    @objc func toggleText() { engine.showText.toggle(); ensureVisible() }
    @objc func toggleName() { engine.showName.toggle(); ensureVisible() }
    
    private func ensureVisible() {
        if !engine.showCPU && !engine.showMem { engine.showCPU = true }
        if !engine.showIcon && !engine.showText { engine.showText = true }
    }
    
    @objc func quit() { NSApplication.shared.terminate(nil) }
}

struct StatusLabelView: View {
    @ObservedObject var engine: PerformanceEngine
    var body: some View {
        HStack(spacing: 4) {
            if engine.showCPU {
                if engine.showIcon {
                    VolcanoLayerView(load: engine.cpuLoad)
                        .frame(width: 17, height: 17)
                }
                if engine.showText {
                    Text("\(engine.showName ? "CPU " : "")\(Int(engine.cpuLoad * 100))%")
                        .font(.system(size: 11, weight: .bold, design: .monospaced))
                        .fixedSize()
                }
            }
            if engine.showCPU && engine.showMem && (engine.showIcon || engine.showText) {
                Rectangle().fill(Color.primary.opacity(0.15)).frame(width: 1, height: 12)
            }
            if engine.showMem {
                if engine.showIcon {
                    WaveLayerView(level: engine.memoryUsedPercent)
                        .frame(width: 17, height: 17)
                }
                if engine.showText {
                    Text("\(engine.showName ? "MEM " : "")\(Int(engine.memoryUsedPercent * 100))%")
                        .font(.system(size: 11, weight: .bold, design: .monospaced))
                        .fixedSize()
                }
            }
        }
        .padding(.horizontal, 6)
        .frame(height: 22)
        .accessibilityElement(children: .ignore)
    }
}

class PerformanceEngine: ObservableObject {
    var cpuLoad: Double = 0.0
    var memoryUsedPercent: Double = 0.0
    
    var showCPU: Bool { didSet { UserDefaults.standard.set(showCPU, forKey: "sc"); objectWillChange.send() } }
    var showMem: Bool { didSet { UserDefaults.standard.set(showMem, forKey: "sm"); objectWillChange.send() } }
    var showIcon: Bool { didSet { UserDefaults.standard.set(showIcon, forKey: "si"); objectWillChange.send() } }
    var showText: Bool { didSet { UserDefaults.standard.set(showText, forKey: "st"); objectWillChange.send() } }
    var showName: Bool { didSet { UserDefaults.standard.set(showName, forKey: "sn"); objectWillChange.send() } }
    var lang: String { didSet { UserDefaults.standard.set(lang, forKey: "ln"); objectWillChange.send() } }
    
    private var p: host_cpu_load_info?
    private var dataTimer: Timer?
    private let hostPort = mach_host_self()
    
    // 本地化字典
    private let dict: [String: [String: String]] = [
        "zh": [
            "display_items": "項目顯示：",
            "show_cpu": "顯示 CPU",
            "show_mem": "顯示記憶體",
            "display_mode": "顯示模式：",
            "show_icon": "顯示圖示",
            "show_text": "顯示數據文字",
            "show_name": "顯示名稱",
            "quit": "退出 StatsMenu",
            "language": "語言 (Language)"
        ],
        "en": [
            "display_items": "Display Items:",
            "show_cpu": "Show CPU",
            "show_mem": "Show Memory",
            "display_mode": "Display Mode:",
            "show_icon": "Show Icons",
            "show_text": "Show Text",
            "show_name": "Show Names",
            "quit": "Quit StatsMenu",
            "language": "Language"
        ]
    ]
    
    func l(_ key: String) -> String {
        return dict[lang]?[key] ?? key
    }
    
    init() {
        self.showCPU = UserDefaults.standard.object(forKey: "sc") == nil ? true : UserDefaults.standard.bool(forKey: "sc")
        self.showMem = UserDefaults.standard.object(forKey: "sm") == nil ? true : UserDefaults.standard.bool(forKey: "sm")
        self.showIcon = UserDefaults.standard.object(forKey: "si") == nil ? true : UserDefaults.standard.bool(forKey: "si")
        self.showText = UserDefaults.standard.object(forKey: "st") == nil ? true : UserDefaults.standard.bool(forKey: "st")
        self.showName = UserDefaults.standard.object(forKey: "sn") == nil ? false : UserDefaults.standard.bool(forKey: "sn")
        self.lang = UserDefaults.standard.string(forKey: "ln") ?? "zh" // 預設繁體中文
        
        if !showCPU && !showMem { showCPU = true }
        if !showIcon && !showText { showText = true }
        
        dataTimer = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: true) { [weak self] _ in
            self?.updateData()
        }
        updateData()
    }
    
    func updateData() {
        let c = getC(), m = getM()
        DispatchQueue.main.async {
            // 僅在數據有顯著變化 (大於 5%) 時才通知 UI 刷新，避免無效重繪
            if abs(self.cpuLoad - c) > 0.05 || abs(self.memoryUsedPercent - m) > 0.05 {
                self.cpuLoad = c
                self.memoryUsedPercent = m
                self.objectWillChange.send()
            }
        }
    }
    
    func getC() -> Double {
        var n = mach_msg_type_number_t(MemoryLayout<host_cpu_load_info>.size/MemoryLayout<integer_t>.size)
        var i = host_cpu_load_info()
        let r = withUnsafeMutablePointer(to: &i) {
            $0.withMemoryRebound(to: integer_t.self, capacity: Int(n)) { host_statistics(hostPort, HOST_CPU_LOAD_INFO, $0, &n) }
        }
        if r != KERN_SUCCESS { return 0 }
        if let p = p {
            let u = Double(i.cpu_ticks.0) - Double(p.cpu_ticks.0)
            let s = Double(i.cpu_ticks.1) - Double(p.cpu_ticks.1)
            let id = Double(i.cpu_ticks.2) - Double(p.cpu_ticks.2)
            let ni = Double(i.cpu_ticks.3) - Double(p.cpu_ticks.3)
            let t = u + s + id + ni
            self.p = i; return t > 0 ? (u + s + ni) / t : 0
        }
        p = i; return 0
    }
    
    func getM() -> Double {
        var n = mach_msg_type_number_t(MemoryLayout<vm_statistics64>.size/MemoryLayout<integer_t>.size)
        var s = vm_statistics64()
        let r = withUnsafeMutablePointer(to: &s) {
            $0.withMemoryRebound(to: integer_t.self, capacity: Int(n)) { host_statistics64(hostPort, HOST_VM_INFO64, $0, &n) }
        }
        if r != KERN_SUCCESS { return 0 }
        let ps = Double(vm_kernel_page_size)
        let u = (Double(s.active_count) + Double(s.wire_count) + Double(s.compressor_page_count)) * ps
        let t = u + (Double(s.free_count) + Double(s.inactive_count)) * ps
        return t > 0 ? u / t : 0
    }
}

// --------------------------------------------------------------------------------
// 基礎工具：座標翻轉視圖，使 CALayer 座標系與 SwiftUI/AppKit (由上而下) 同步
class FlippedView: NSView {
    override var isFlipped: Bool { true }
}

// --------------------------------------------------------------------------------
// 「強化版」基於 Core Animation 的火山圖標
struct VolcanoLayerView: NSViewRepresentable {
    let load: Double
    func makeNSView(context: Context) -> NSView {
        let view = FlippedView()
        view.wantsLayer = true
        let layer = CALayer()
        view.layer = layer
        
        let w = 17.0, h = 17.0
        
        // 火山主體
        let body = CAShapeLayer()
        let path = CGMutablePath()
        path.move(to: CGPoint(x: w*0.12, y: h*0.8))
        path.addLine(to: CGPoint(x: w*0.45, y: h*0.35))
        path.addLine(to: CGPoint(x: w*0.55, y: h*0.35))
        path.addLine(to: CGPoint(x: w*0.88, y: h*0.8))
        body.path = path
        body.strokeColor = NSColor.textColor.withAlphaComponent(0.6).cgColor
        body.fillColor = nil
        body.lineWidth = 1.2
        layer.addSublayer(body)
        
        // 噴發火球
        let fire = CALayer()
        fire.name = "fire"
        layer.addSublayer(fire)
        
        // 1Hz 跳動動畫 (離散快切，極致省電)
        let opacityAnim = CAKeyframeAnimation(keyPath: "opacity")
        opacityAnim.values = [0.9, 0.7]
        opacityAnim.keyTimes = [0.0, 0.5, 1.0]
        opacityAnim.calculationMode = .discrete
        opacityAnim.duration = 2.0
        opacityAnim.repeatCount = .infinity
        fire.add(opacityAnim, forKey: "blink")
        
        let jumpAnim = CAKeyframeAnimation(keyPath: "transform.translation.y")
        jumpAnim.values = [0, -2.5]
        jumpAnim.keyTimes = [0.0, 0.5, 1.0]
        jumpAnim.calculationMode = .discrete
        jumpAnim.duration = 2.0
        jumpAnim.repeatCount = .infinity
        fire.add(jumpAnim, forKey: "jump")
        
        return view
    }
    
    func updateNSView(_ nsView: NSView, context: Context) {
        guard let layer = nsView.layer, let fire = layer.sublayers?.first(where: { $0.name == "fire" }) else { return }
        let w = 17.0, h = 17.0
        let s = CGFloat(3.5 + load * 4.5) // 回復原始火球大小邏輯
        
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        
        fire.bounds = CGRect(x: 0, y: 0, width: s, height: s)
        fire.position = CGPoint(x: w*0.5, y: h*0.35 - s*0.2)
        fire.cornerRadius = s/2
        
        if load > 0.02 {
            let color = load > 0.8 ? NSColor.systemRed : (load > 0.4 ? NSColor.systemOrange : NSColor.systemYellow)
            fire.backgroundColor = color.cgColor
            fire.isHidden = false
        } else {
            fire.isHidden = true
        }
        
        CATransaction.commit()
    }
}

// 基礎版基於 Core Animation 的波浪圖標
struct WaveLayerView: NSViewRepresentable {
    let level: Double
    func makeNSView(context: Context) -> NSView {
        let view = FlippedView()
        view.wantsLayer = true
        let layer = CALayer()
        view.layer = layer
        
        let w = 17.0, h = 17.0
        
        // 外框
        let frameLayer = CAShapeLayer()
        let r = CGRect(x: w*0.2, y: h*0.25, width: w*0.6, height: h*0.55)
        frameLayer.path = CGPath(roundedRect: r, cornerWidth: 1.5, cornerHeight: 1.5, transform: nil)
        frameLayer.strokeColor = NSColor.textColor.withAlphaComponent(0.4).cgColor
        frameLayer.fillColor = nil
        frameLayer.lineWidth = 1.0
        layer.addSublayer(frameLayer)
        
        // 單層水位波浪
        let water = CAShapeLayer()
        water.name = "water"
        layer.addSublayer(water)
        
        return view
    }
    
    func updateNSView(_ nsView: NSView, context: Context) {
        guard let layer = nsView.layer, let water = layer.sublayers?.first(where: { $0.name == "water" }) as? CAShapeLayer else { return }
        let w = 17.0, h = 17.0
        
        let fh = (h * 0.55) * CGFloat(level)
        let color = level > 0.85 ? NSColor.systemRed : (level > 0.6 ? NSColor.systemOrange : (level > 0.3 ? NSColor.systemBlue : NSColor.systemCyan))
        
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        water.fillColor = color.withAlphaComponent(0.8).cgColor
        
        // 定義兩段離散路徑達成 1Hz 搖擺
        let p1 = createWavePath(w: w, h: h, fh: fh, offset: 1.2)
        let p2 = createWavePath(w: w, h: h, fh: fh, offset: -1.2)
        
        let anim = CAKeyframeAnimation(keyPath: "path")
        anim.values = [p1, p2, p1]
        anim.keyTimes = [0.0, 0.5, 1.0]
        anim.calculationMode = .discrete
        anim.duration = 2.0
        anim.repeatCount = .infinity
        water.add(anim, forKey: "wave")
        
        CATransaction.commit()
    }
    
    private func createWavePath(w: Double, h: Double, fh: CGFloat, offset: CGFloat) -> CGPath {
        let p = CGMutablePath()
        p.move(to: CGPoint(x: w*0.2, y: h*0.8))
        p.addLine(to: CGPoint(x: w*0.8, y: h*0.8))
        p.addLine(to: CGPoint(x: w*0.8, y: h*0.8 - fh))
        p.addCurve(to: CGPoint(x: w*0.2, y: h*0.8 - (fh + offset)), 
                   control1: CGPoint(x: w*0.6, y: h*0.8 - fh + (offset * 1.25)), 
                   control2: CGPoint(x: w*0.4, y: h*0.8 - fh - (offset * 1.25)))
        p.closeSubpath()
        return p
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.run()