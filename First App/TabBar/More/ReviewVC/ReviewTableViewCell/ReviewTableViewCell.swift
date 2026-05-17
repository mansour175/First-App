//
//  ReViewTableViewCell.swift
//  First App
//
//  Created by abdallah mansour on 15/05/2026.
//

import UIKit

class ReviewTableViewCell: UITableViewCell {
    @IBOutlet weak var profileName: UILabel!
    @IBOutlet weak var profilePhoto: UIImageView!
    
    @IBOutlet weak var star1: UIImageView!
    @IBOutlet weak var star2: UIImageView!
    @IBOutlet weak var star3: UIImageView!
    @IBOutlet weak var star4: UIImageView!
    @IBOutlet weak var star5: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        profilePhoto.layer.cornerRadius = profilePhoto.frame.height / 2
        profilePhoto.layer.masksToBounds = true
    }
}
