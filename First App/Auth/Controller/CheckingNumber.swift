//
//  CheckingNumber.swift
//  First App
//
//  Created by abdallah mansour on 23/04/2026.
//

import UIKit
import OTPTextField

class CheckingNumber: UIViewController {
//MARK: - OutLets
    @IBOutlet weak var otpView: OTPTextField!
    @IBOutlet weak var numberLabel: UILabel!
    //MARK: - properties
     var phoneNumber : String?
    override func viewDidLoad() {
        super.viewDidLoad()
        DispatchQueue.main.async {
            self.numberLabel.text = self.phoneNumber
        }
    }
    //MARK: -  Button Actions
    @IBAction func editingNumber(_ sender: Any) {
        if let popUpVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(identifier: "PopUpViewAuth") as? PopUpViewAuth {
            popUpVC.phoneNumberBack = { [weak self] number in
                self?.numberLabel.text = number
                self?.otpView.text = "" 
            }
            present(popUpVC, animated: true)
        }
    }
}
