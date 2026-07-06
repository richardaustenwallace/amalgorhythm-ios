import HotwireNative
import UIKit

#if DEBUG
// Simulator shares the Mac's localhost — run `docker compose up` in the
// main amalgorhythm repo and develop against your local server.
let rootURL = URL(string: "http://localhost:3000")!
#else
let rootURL = URL(string: "https://amalgorhythm.studio")!
#endif

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    private let navigator = Navigator(configuration: .init(
        name: "main",
        startLocation: rootURL
    ))

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        window?.rootViewController = navigator.rootViewController
        navigator.start()
    }
}
