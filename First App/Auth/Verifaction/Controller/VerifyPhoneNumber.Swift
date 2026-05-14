//
//  VerifyPhoneNumber.swift
//  First App
//
//  Created by abdallah mansour on 13/05/2026.
//

import UIKit
import OTPTextField

class VerifyPhoneNumber: UIViewController {
    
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
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    //MARK: -  Button Actions
    @IBAction func editingNumber(_ sender: Any) {
        let popUpVC = PopUpViewAuth(nibName: "PopUpViewAuth", bundle: nil)
        popUpVC.modalPresentationStyle = .overCurrentContext
        popUpVC.phoneNumberBack = { [weak self] number in
            self?.numberLabel.text = number
            self?.otpView.text = ""
        }
        present(popUpVC, animated: true)
    }
}

