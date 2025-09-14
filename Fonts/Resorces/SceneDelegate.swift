//
//  SceneDelegate.swift
//  Fonts
//
//  Created by Mikita on 7.01.25.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }

        window = UIWindow(windowScene: windowScene)

        let tabBarController = UITabBarController()

        // Создание контроллеров для вкладок
        let firstViewController = DraftsViewController()
        firstViewController.tabBarItem = UITabBarItem(title: "Tabbar.Drafts".localized(), image: UIImage(systemName: "house"), tag: 0)

        let secondViewController = ViewController()
        secondViewController.tabBarItem = UITabBarItem(title: "Tabbar.Main".localized(), image: UIImage(named: "bar"), tag: 1)

        let thirdViewController = InfoViewController()
        thirdViewController.tabBarItem = UITabBarItem(title: "Tabbar.Info".localized(), image: UIImage(systemName: "gear"), tag: 2)

        tabBarController.viewControllers = [firstViewController, secondViewController, thirdViewController]
        
        // Установка стартовой вкладки (средней)
        tabBarController.selectedIndex = 1

        window?.rootViewController = tabBarController
        window?.makeKeyAndVisible()

        // Принудительная установка темной темы
        window?.overrideUserInterfaceStyle = .dark
    }
}
