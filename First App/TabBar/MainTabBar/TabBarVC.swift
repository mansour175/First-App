//
//  TabBarController.swift
//  First App
//
//  Created by abdallah mansour on 13/05/2026.
//

import UIKit

class TabBarVC: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        tabBar.tintColor = .accent
        tabBar.unselectedItemTintColor = .black
        setupTabs()

    }
    private func setupTabs(){
        let homeVC = HomeVC(nibName: "HomeVC", bundle: nil)
        homeVC.tabBarItem = UITabBarItem(title: "Home", image: UIImage(named: "HomePageIcon"),tag: 0)
        let CartVC = CartVC(nibName: "CartVC", bundle: nil)
        CartVC.tabBarItem = UITabBarItem(title: "Cart", image: UIImage(systemName: "bag.fill"), tag: 1)
        let moreVC = MoreVC(nibName: "MoreVC", bundle: nil)
        moreVC.tabBarItem = UITabBarItem(title: "More", image: UIImage(systemName: "ellipsis"), tag: 2)
        let myOrderVC = MyOrdersVC(nibName: "MyOrdersVC", bundle: nil)
        myOrderVC.tabBarItem = UITabBarItem(title: "My Oders", image: UIImage(systemName: "list.bullet.clipboard.fill"), tag: 3)
        
        viewControllers = [
            UINavigationController(rootViewController: homeVC),
            UINavigationController(rootViewController: CartVC),
            UINavigationController(rootViewController: moreVC),
            UINavigationController(rootViewController: myOrderVC)

        ]
    }
}
