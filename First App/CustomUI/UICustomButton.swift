//
//  UICustomButton.swift
//  First App
//
//  Created by abdallah mansour on 22/04/2026.
//

import UIKit

class UICustomButton: UIButton {
    override func awakeFromNib() {
        super.awakeFromNib()
        self.layer.cornerRadius = 10
    }
}
