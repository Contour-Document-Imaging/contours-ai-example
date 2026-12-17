//
//  AppDelegate.swift
//  ContourAISDK
//
//  Created by UrbanFT on 12/15/26.
//



import UIKit
import React
import React_RCTAppDelegate
import ReactAppDependencyProvider
import ContoursAI_SDK

@main
class AppDelegate: RCTAppDelegate {
  
  override func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
    
    self.automaticallyLoadReactNativeWindow = false
    self.moduleName = "ContourAISDK"
    self.dependencyProvider = RCTAppDependencyProvider()
    self.initialProps = [:]
    
    return super.application(
      application,
      didFinishLaunchingWithOptions: launchOptions
    )
  }
  
  // Configure UIScene lifecycle
  override func application(_ application: UIApplication,configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
    
    let configuration = UISceneConfiguration(
      name: "Default Configuration",
      sessionRole: connectingSceneSession.role
    )
    configuration.delegateClass = SceneDelegate.self
    return configuration
  }
  
  // Orientation support
  override func application(
    _ application: UIApplication,
    supportedInterfaceOrientationsFor window: UIWindow?
  ) -> UIInterfaceOrientationMask {
    
    return ContoursAIFramework.shared.isLandscape
    ? .landscapeRight
    : .portrait
  }
  
  override func sourceURL(for bridge: RCTBridge) -> URL? {
    return bundleURL()
  }
  
  override func bundleURL() -> URL? {
#if DEBUG
    return RCTBundleURLProvider.sharedSettings()
      .jsBundleURL(forBundleRoot: "index")
#else
    return Bundle.main.url(
      forResource: "main",
      withExtension: "jsbundle"
    )
#endif
  }
}
