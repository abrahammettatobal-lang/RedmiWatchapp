import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    RegisterGeneratedPlugins(registry: flutterViewController)
    WatchChannels.register(flutterViewController.engine.binaryMessenger)
    self.title = "Zinarix Watch"
    self.minSize = NSSize(width: 420, height: 560)

    super.awakeFromNib()
  }
}
