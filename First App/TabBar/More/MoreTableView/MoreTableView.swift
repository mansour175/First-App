//
//  MoreTableView.swift
//  First App
//
//  Created by abdallah mansour on 14/05/2026.
//

import UIKit

class MoreTableView: UITableViewCell {
    @IBOutlet weak var cellPhoto: UIImageView!
    @IBOutlet weak var cellTitleLabel: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        cellPhoto.layer.borderWidth = 1
        cellPhoto.layer.borderColor = UIColor.accent.cgColor
        
    }
    
}
