//
//  ViewController.swift
//  First App
//
//  Created by abdallah mansour on 21/04/2026.
//

import UIKit
class loginVC: UIViewController {
    //MARK: - OutLets
    @IBOutlet weak var countryFlag: UIImageView!
    @IBOutlet weak var changeLangView: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    //MARK: - Buttons Action
    @IBAction func creatingAccount(_ sender: Any) {
        if let CreatingAccountVc = storyboard?.instantiateViewController(identifier: "CreatingNewAccount") as? CreatingNewAccount {
            navigationController?.pushViewController(CreatingAccountVc, animated: true)
        }
    }
    @IBAction func changeLangPressed(_ sender: Any) {
    }
    @IBAction func countryCode(_ sender: UIButton) {
        
    }
    @IBAction func goToMyCart(_ sender: Any) {
         let CartVC = MyCartViewController(nibName: "MyCartViewController", bundle: nil)
        navigationController?.pushViewController(CartVC, animated: true)
    }
}

