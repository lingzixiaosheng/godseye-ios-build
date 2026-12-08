import UIKit
import Capacitor

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        // UIKit lifecycle: the Capacitor bridge must be the window's root view
        // controller. A custom (empty) UISceneDelegate prevents SwiftUI from
        // installing the WindowGroup, which shows a blank screen on launch.
        let bridge = CAPBridgeViewController()
        let win = UIWindow(frame: UIScreen.main.bounds)
        win.rootViewController = bridge
        win.makeKeyAndVisible()
        window = win
        return true
    }

    func application(
        _ application: UIApplication,
        supportedInterfaceOrientationsFor window: UIWindow?
    ) -> UIInterfaceOrientationMask {
        ApplicationDelegateProxy.shared.application(application, supportedInterfaceOrientationsFor: window)
    }
}
