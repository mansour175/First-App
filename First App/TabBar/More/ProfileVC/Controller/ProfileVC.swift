//
//  ProfileVC.swift
//  First App
//
//  Created by abdallah mansour on 14/05/2026.
//

import UIKit
import CountryPickerView

class ProfileVC: UIViewController {
    @IBOutlet weak var countrycodeContainerView: CountryPickerView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.isNavigationBarHidden = true
    }

    @IBAction func backTapped(_ sender: UIButton) {
        navigationController?.popViewController(animated: true)
    }
    

}
