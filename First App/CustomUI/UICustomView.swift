//
//  UICustomView.swift
//  First App
//
//  Created by abdallah mansour on 22/04/2026.
//

import UIKit

class UICustomView: UIView {
    override func layoutSubviews() {
        super.layoutSubviews()
        self.layer.cornerRadius = 10
        self.layer.borderWidth = 0.5
        self.layer.borderColor = UIColor.lightGray.cgColor
        self.backgroundColor = .clear
    }

}
