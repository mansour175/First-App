//
//  MoreViewController.swift
//  First App
//
//  Created by abdallah mansour on 13/05/2026.
//

import UIKit

class MoreVC: UIViewController {
    
    //MARK: - Outlets
    
    @IBOutlet weak var profilePic: UIImageView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var privacyLabel: UILabel!
    @IBOutlet weak var termsLabel: UILabel!
    
    //MARK: - properties
    let titles = ["Person Profile","Faveorites","Orders reviews","Wallet","Setting","Contact us","Logout"]
    let images = ["ProfileSymbol","FavSymbol","ReviewsSymbol","Wallet","Setting","Contact Us","Logout"]
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        addActionToLabels()
    
        tableView.dataSource = self
        tableView.delegate = self
        tableView.separatorStyle = .none
        tableView.allowsSelection = true
        tableView.register(UINib(nibName: "MoreTableView", bundle: nil), forCellReuseIdentifier: "MoreTableView")
    }
    private func addActionToLabels(){
        privacyLabel.isUserInteractionEnabled = true
        termsLabel.isUserInteractionEnabled = true
        let termsTap = UIGestureRecognizer(target: self, action: #selector(termsVC))
        let privacyTap = UIGestureRecognizer(target: self, action: #selector(privacyVC))
        privacyLabel.addGestureRecognizer(privacyTap)
        termsLabel.addGestureRecognizer(termsTap)
    }
    
    @objc func termsVC(){
        termsLabel.textColor = .black
    }
    
    @objc func privacyVC(){
        privacyLabel.textColor = .black
    }
}



extension MoreVC: UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        titles.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "MoreTableView", for: indexPath) as? MoreTableView else{return UITableViewCell()}
        cell.cellTitleLabel.text = titles[indexPath.row]
        cell.cellPhoto.image = UIImage(named: images[indexPath.row])
        if cell.cellPhoto.image == UIImage(named: "Logout") {
            cell.cellPhoto.layer.borderColor = UIColor.red.cgColor
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        switch indexPath.row {
        case 0:
            let profileVC = ProfileVC(nibName: "ProfileVC", bundle: nil)
            profileVC.hidesBottomBarWhenPushed = true
            navigationController?.pushViewController(profileVC, animated: true)
            
        case 1:
            let favVC = FavVC(nibName: "FavVC", bundle: nil)
            favVC.hidesBottomBarWhenPushed = true
            navigationController?.pushViewController(favVC, animated: true)
            
        case 2:
            let reviewVC = ReviewVC(nibName: "ReviewVC", bundle: nil)
            reviewVC.hidesBottomBarWhenPushed = true
            navigationController?.pushViewController(reviewVC, animated: true)
            
        case 3:
            let walletVC = WalletVC(nibName: "WalletVC", bundle: nil)
            walletVC.hidesBottomBarWhenPushed = true
            navigationController?.pushViewController(walletVC, animated: true)
            
        case 4:
            let settingVC = SettingVC(nibName: "SettingVC", bundle: nil)
            settingVC.hidesBottomBarWhenPushed = true
            navigationController?.pushViewController(settingVC, animated: true)
            
        case 5:
            let contactUsVC = ContactUsVC(nibName: "ContactUsVC", bundle: nil)
            contactUsVC.hidesBottomBarWhenPushed = true
            navigationController?.pushViewController(contactUsVC, animated: true)
            
        case 6:
            let logoutVC = LogoutVC(nibName: "LogoutVC", bundle: nil)
            logoutVC.hidesBottomBarWhenPushed = true
            navigationController?.pushViewController(logoutVC, animated: true)
            
        default:
            break
        }
    }
    
}
