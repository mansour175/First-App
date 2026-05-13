//
//  PopUpViewAuth.swift
//  First App
//
//  Created by abdallah mansour on 21/04/2026.
//

import UIKit

class PopUpViewAuth: UIViewController {
    //MARK: - OutLets
    @IBOutlet weak var phoneTF: UITextField!
    //MARK: - Properties
    var phoneNumberBack : ((_ num: String) ->())?
    var x: (() -> ())?
    override func viewDidLoad() {
        super.viewDidLoad()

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
