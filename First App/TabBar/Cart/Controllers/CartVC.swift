//
//  CartVC.swift
//  First App
//
//  Created by abdallah mansour on 11/05/2026.
//

import UIKit
class CartVC: UIViewController {
    
    //MARK: - outlets
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var normalOrder: UIButton!
    @IBOutlet weak var scheduledOrder: UIButton!
    @IBOutlet weak var delivery: UIButton!
    @IBOutlet weak var pickUp: UIButton!
    @IBOutlet weak var pickupBranch: UITextField!
    @IBOutlet weak var PickupStackView: UIStackView!
    //MARK: - properties
    private let picker = UIPickerView()
    private var branches = ["Cairo","Alex","Mahallah","Los Angeles"]
    override func viewDidLoad() {
        super.viewDidLoad()
        
        pickupBranch.inputView = picker
        picker.delegate = self
        picker.dataSource = self
        
        normalOrder.isSelected = true
        scheduledOrder.isSelected = false
        pickUp.isSelected = true
        delivery.isSelected = false
        
        //MARK: -  tableView
        tableViewConfigration()
    }
    
    private func tableViewConfigration(){
        tableView.allowsSelection = false
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: "OrdersTableView", bundle: nil), forCellReuseIdentifier: "OrdersTableView")
    }
    
    //MARK: - ActionButtons
    @IBAction func normalOrderTapped(_ sender: UIButton) {
        sender.isSelected.toggle()
        scheduledOrder.isSelected = false
    }
    
    @IBAction func scheduledOrderTapped(_ sender: UIButton) {
        sender.isSelected.toggle()
        normalOrder.isSelected = false
    }
    
    @IBAction func pickUpTapped(_ sender: UIButton) {
        pickUp.isSelected = true
        delivery.isSelected = false
    }
    
    @IBAction func deliveryTapped(_ sender: UIButton) {
        pickUp.isSelected = false
        delivery.isSelected = true
    }
}

//MARK: - tableView
extension CartVC: UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        4
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "OrdersTableView", for: indexPath) as? OrdersTableView else{return UITableViewCell()}
        return cell
    }
}

extension CartVC: UIPickerViewDelegate,UIPickerViewDataSource{
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        branches.count
    }
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return branches[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        pickupBranch.text = branches[row]
        pickupBranch.resignFirstResponder()
    }
}
