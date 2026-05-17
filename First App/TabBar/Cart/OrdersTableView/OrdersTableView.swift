//
//  OrdersTableView.swift
//  First App
//
//  Created by abdallah mansour on 12/05/2026.
//

import UIKit

class OrdersTableView: UITableViewCell {
    
    //MARK: - outlets
    @IBOutlet weak var itemPhoto: UIImageView!
    @IBOutlet weak var quantityLabel: UILabel!
    @IBOutlet weak var priceContainerView: UIView!
    @IBOutlet weak var quantityContainerView: UIView!
    
    //MARK: - proberties
    var numOfOders = 1
    
    override func awakeFromNib() {
        super.awakeFromNib()
        quantityLabel.text = "\(numOfOders)"
        configureUI()
    }
    
    private func configureUI(){
        itemPhoto.layer.cornerRadius = 8
        quantityContainerView.layer.borderWidth = 1
        quantityContainerView.layer.borderColor = UIColor.lightGray.cgColor
        priceContainerView.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMaxYCorner]
        priceContainerView.layer.cornerRadius = 8
    }
    
    @IBAction func plusTapped(_ sender: Any) {
        numOfOders += 1
        quantityLabel.text = "\(numOfOders)"
        
    }
    
    @IBAction func minusTapped(_ sender: Any) {
        if numOfOders > 1 {
            numOfOders -= 1
            quantityLabel.text = "\(numOfOders)"
        }
    }
}
