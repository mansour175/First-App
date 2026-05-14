//
//  PopUpViewAuth.swift
//  First App
//
//  Created by abdallah mansour on 21/04/2026.
//

import UIKit

class PopUpViewAuth: UIViewController {
    //MARK: - OutLets
    @IBOutlet weak var countryCodeContainerView: UIView!
    @IBOutlet weak var phoneTF: UITextField!
    
    //MARK: - Properties
    var phoneNumberBack : ((_ num: String) ->())?
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
//MARK: - Button Action
    @IBAction func cancelEditing(_ sender: Any) {
        dismiss(animated: true)
    }
    
    @IBAction func editingNumberPressed(_ sender: Any){
        guard let number = phoneTF.text else{return}
        phoneNumberBack?(number)
        dismiss(animated: true)
    }
    
}
