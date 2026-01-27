//
//  SceneDelegate.swift
//  amindi
//
//  Created by Saba Tabatadze on 27.12.25.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        // Xcode ავტომატურად ტვირთავს Main.storyboard-ს – არაფერი სპეციალური არ გჭირდება
        guard let _ = (scene as? UIWindowScene) else { return }
    }

    // დანარჩენი ფუნქციები (შეგიძლია დატოვო ან წაშალო – არ აქვს მნიშვნელობა)
    func sceneDidDisconnect(_ scene: UIScene) { }
    func sceneDidBecomeActive(_ scene: UIScene) { }
    func sceneWillResignActive(_ scene: UIScene) { }
    func sceneWillEnterForeground(_ scene: UIScene) { }
    func sceneDidEnterBackground(_ scene: UIScene) { }
}
