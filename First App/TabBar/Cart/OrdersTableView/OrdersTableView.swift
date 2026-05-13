//
//  OrdersTableView.swift
//  First App
//
//  Created by abdallah mansour on 12/05/2026.
//

import UIKit

class OrdersTableView: UITableViewCell {
    //MARK: - outlets
    @IBOutlet weak var quantityLabel: UILabel!
    
    
    //MARK: - proberties
    var numOfOders = 1
    
    override func awakeFromNib() {
        super.awakeFromNib()
        quantityLabel.text = "\(numOfOders)"
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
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
