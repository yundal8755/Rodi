//
//  AppLifecycleDelegate.swift
//  Rodi
//

import FirebaseAnalytics
import FirebaseCore

final class AppLifecycleDelegate: NSObject, UIApplicationDelegate {

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        
        // Logger
        RodiLogger.configure()
        
        // Font
        RodiFontRegistrar.registerFonts()
        
        // Firebase
        FirebaseApp.configure()
        FirebaseAnalyticsConfiguration.applyCollectionPolicy()
        
        // Clarity
        ClarityConfiguration.initializeIfEnabled()
        
        // Kakao
        KakaoConfiguration.initializeSDK()
        
        return true
    }

    func applicationWillTerminate(_ application: UIApplication) {
        guard #available(iOS 16.1, *) else { return }
        PracticeLiveActivityService.endAllBeforeProcessTermination()
    }
}
