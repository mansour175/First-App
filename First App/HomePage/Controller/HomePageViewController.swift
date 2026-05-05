//
//  HomePageTableView.swift
//  First App
//
//  Created by abdallah mansour on 04/05/2026.
//

import UIKit

class HomePageViewController: UIViewController {
    //MARK: - outlets
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var itemNamesCollectionView: UICollectionView!
    @IBOutlet weak var photoPageControl: UIPageControl!
    //MARK: - properties
    var arrayOfPhotoes = ["1","2","3"]
    var arrayOfItems = ["سمبوسه","صوص","بيتزا","فطائر","كرواسون","الاكثر مبيعا"]
    var selectedCategoryIndex = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        //MARK: - photoesCollectionView
        photoPageControl.numberOfPages = arrayOfPhotoes.count
        photoPageControl.pageIndicatorTintColor = .gray
        photoPageControl.currentPageIndicatorTintColor = .accent
        collectionView.isPagingEnabled = true
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(UINib(nibName: "PhotoCollectionView", bundle: nil), forCellWithReuseIdentifier: "PhotoCollectionView")
        //MARK: - CategoriesCollectionView
        itemNamesCollectionView.delegate = self
        itemNamesCollectionView.dataSource = self
        itemNamesCollectionView.showsHorizontalScrollIndicator = false
        itemNamesCollectionView.register(UINib(nibName: "CategoriesCollectionView", bundle: nil), forCellWithReuseIdentifier: "CategoriesCollectionView")
        
        //MARK: -  tableView
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UINib(nibName: "HomePageCell", bundle: nil), forCellReuseIdentifier: "HomePageCell")
        
    }
    
}
//MARK: - ItemsTableView
extension HomePageViewController: UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        10
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "HomePageCell", for: indexPath) as? HomePageCell else {return UITableViewCell()}
        return cell
    }
}

//MARK: - CollectionViews
extension HomePageViewController:
    UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        if scrollView == self.collectionView{
            let page = Int(scrollView.contentOffset.x / scrollView.frame.width)
            photoPageControl.currentPage = page
        }
    }
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        if collectionView == self.collectionView {
            return 0
        } else{
            return 10
        }
    }
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if collectionView == self.collectionView {
            return CGSize(
                width: self.collectionView.frame.width,
                height: self.collectionView.frame.height
            )
        }
        
        return CGSize(width: 70, height: 45)
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == self.collectionView {
            return arrayOfPhotoes.count
        }else{
            return arrayOfItems.count
        }
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == self.collectionView {
            guard let photoItem = collectionView.dequeueReusableCell(withReuseIdentifier: "PhotoCollectionView", for: indexPath) as? PhotoCollectionView else {return UICollectionViewCell()}
            return photoItem
        }else{
            guard let categoryItem = collectionView.dequeueReusableCell(withReuseIdentifier: "CategoriesCollectionView", for: indexPath) as? CategoriesCollectionView else {return UICollectionViewCell()}
            categoryItem.categoryName.text = arrayOfItems[indexPath.row]
            let isSelected = indexPath.row == selectedCategoryIndex
            categoryItem.categoryName.textColor = isSelected ? .accent: .gray
            categoryItem.underLineView.isHidden = !isSelected
            return categoryItem
        }
        
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == itemNamesCollectionView{
            selectedCategoryIndex = indexPath.row
            itemNamesCollectionView.reloadData()
        }
    }
}
