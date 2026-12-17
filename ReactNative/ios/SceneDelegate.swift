//
//  SceneDelegate.swift
//  ContourAISDK
//
//  Created by UrbanFT on 12/15/26.
//



import UIKit
import React_RCTAppDelegate

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {

        guard let windowScene = scene as? UIWindowScene else {
            return
        }

        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else {
            return
        }

        // Create window for this scene
        let window = UIWindow(windowScene: windowScene)

        // Create React Native root view
      let rootView = appDelegate.rootViewFactory().view(
        withModuleName: "ContourAISDK",
            initialProperties: appDelegate.initialProps ?? [:],
            launchOptions: nil
        )

        let rootViewController = SampleRootViewController()
        rootViewController.view = rootView

        window.rootViewController = rootViewController

        self.window = window
        appDelegate.window = window

        window.makeKeyAndVisible()
    }
}

private final class SampleRootViewController: UIViewController {
    override var preferredStatusBarStyle: UIStatusBarStyle {
        .darkContent
    }
}
