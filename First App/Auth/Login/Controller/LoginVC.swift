//
//  ViewController.swift
//  First App
//
//  Created by abdallah mansour on 21/04/2026.
//

import UIKit
class LoginVC: UIViewController {
    //MARK: - OutLets
    
    @IBOutlet weak var countryCodeViewContainerView: UIView!
    @IBOutlet weak var changeLangView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    //MARK: - Buttons Action
    @IBAction func loginTapped(_ sender: Any) {
        let tabBar = TabBarVC()
        navigationController?.setViewControllers([tabBar], animated: true)
        
    }
    
    @IBAction func creatingAccount(_ sender: Any) {
         let VC = CreatingNewAccount(nibName: "CreatingNewAccount", bundle: nil)
        navigationController?.pushViewController(VC, animated: true)
    }
    
    @IBAction func changeLangPressed(_ sender: Any) {
        
    }
    
    @IBAction func guest(_ sender: Any) {
         let CartVC = CartVC(nibName: "CartVC", bundle: nil)
        navigationController?.pushViewController(CartVC, animated: true)
    }
}


