//
//  CreatingNewAccount.swift
//  First App
//
//  Created by abdallah mansour on 22/04/2026.
//

import UIKit

class CreatingNewAccount: UIViewController {
    //MARK: - outlets
    @IBOutlet weak var cityTF: UITextField!
    @IBOutlet weak var phoneTF: UITextField!
    private let citiesPickerView = UIPickerView()
    private var Cities: [String] = ["Mahalla","los Angeles","New York","London"]
    override func viewDidLoad() {
        super.viewDidLoad()
        citiesPickerView.delegate = self
        citiesPickerView.dataSource = self
        cityTF.inputView = citiesPickerView
    }
    //MARK: -  Button Actions
    @IBAction func changeLanguagePressed(_ sender: Any) {
    }
    @IBAction func checkBoxPressed(_ sender: UIButton) {
        sender.isSelected.toggle()
    }
    @IBAction func logInPressed(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    @IBAction func signUpPressed(_ sender: Any) {
        let checkNumberVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "CheckingNumber") as? CheckingNumber
        checkNumberVC?.phoneNumber = phoneTF.text
        navigationController?.pushViewController(checkNumberVC!, animated: true)
    }
}

extension CreatingNewAccount: UIPickerViewDelegate,UIPickerViewDataSource {
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        Cities.count
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        1
    }
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        Cities[row]
    }
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        cityTF.text = Cities[row]
        cityTF.endEditing(true)
    }
}

