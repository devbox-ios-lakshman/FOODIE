//
//  MenuVC.swift
//  FOODIE
//
//  Created by Apple on 07/03/26.
//

import UIKit

class MenuVC: UIViewController {
    
    
    @IBOutlet weak var menuCV: UICollectionView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var itemCountLbl: UILabel!
    @IBOutlet weak var lineLbl: UILabel!
    @IBOutlet weak var countView: UIView!
    @IBOutlet weak var nextBtn: UIButton!
    
    
    
    
    // Properties to receive data from HomeVC
       var menuTitle: String = ""
       var imagesArray: [String] = []
       var namesArray: [String] = []
       var pricesArray: [String] = []
       var ratingArray: [String] = []
       var categoryType: String = ""
    
    
     var selectedItems: [OrderItem] = []
    
    
    // Add this array to track item counts
       var itemCounts: [Int] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Initialize itemCounts array with zeros based on your data
         itemCounts = Array(repeating: 0, count: imagesArray.count)
        
        self.nextBtn.layer.cornerRadius = 12
        
        self.menuCV.delegate = self
        self.menuCV.dataSource = self
        
        self.countView.layer.cornerRadius = 10
        
        setupUI()
        //updateTotalCountLabel()

        menuCV.register(UINib(nibName: "poperItemsCVCell", bundle: nil),forCellWithReuseIdentifier: "poperItemsCVCell")
        
        if let layout = menuCV.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .vertical
            layout.minimumLineSpacing = 15
            layout.minimumInteritemSpacing = 10
            layout.sectionInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
            layout.estimatedItemSize = .zero   //Important
        }
    }
    
    @IBAction func nextBtn_Tappes(_ sender: Any) {
        
        
        // Create array of selected items (where quantity > 0)
                var selectedItems: [OrderItem] = []
        
        for i in 0..<itemCounts.count {
                   if itemCounts[i] > 0 {
                       let item = OrderItem(
                           name: namesArray[i],
                           price: pricesArray[i],
                           image: imagesArray[i],
                           quantity: itemCounts[i],
                           rating: ratingArray[i]
                       )
                       selectedItems.append(item)
                   }
               }
        
        let obj = self.storyboard?.instantiateViewController(withIdentifier: "MyOrderItemListVC") as! MyOrderItemListVC
        obj.selectedItems = selectedItems // Pass the data
//        self.navigationController?.pushViewController(obj, animated: true)
        
        FoodieRippleLoader.shared.showAndNavigate(from: self, to: obj)
        
    }
    func setupUI() {
           titleLbl.text = menuTitle
       }
    
    // Update the total count label at the top
//       func updateTotalCountLabel() {
//           let totalCount = itemCounts.reduce(0, +)
//           itemCountLbl.text = "\(totalCount)"
//       }
    
    @IBAction func backBtn_Tapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
}
extension MenuVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return imagesArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "poperItemsCVCell",
            for: indexPath
        ) as! poperItemsCVCell
        
        let imageName = imagesArray[indexPath.row]
        let itemName = namesArray[indexPath.row]
        let itemPrice = pricesArray[indexPath.row]
        
        cell.itemImg.image = UIImage(named: imageName)
        cell.itemNameLbl.text = itemName
        cell.itemAddingView.isHidden = false
        cell.itemPriceLbl.isHidden = true
        
        // Set the initial count for this item
        cell.itemCountLbl.text = "\(itemCounts[indexPath.row])"
        
        
        // Assign tags
          cell.plusBtn.tag = indexPath.row
          cell.minusBtn.tag = indexPath.row
        
        // Remove existing targets to avoid multiple calls
               cell.plusBtn.removeTarget(nil, action: nil, for: .allEvents)
               cell.minusBtn.removeTarget(nil, action: nil, for: .allEvents)

        // Add Targets
        cell.plusBtn.addTarget(self, action: #selector(plusBtnTapped(_:)), for: .touchUpInside)
        
        cell.minusBtn.addTarget(self, action: #selector(minusBtnTapped(_:)), for: .touchUpInside)
        
        //rating
        if indexPath.row < ratingArray.count {
            let rating = ratingArray[indexPath.row]
            cell.ratingLbl.text = "\(rating)"
        } else {
            cell.ratingLbl.text = "4" // Default rating
        }
        
        return cell
        
    }
    
    @objc func plusBtnTapped(_ sender: UIButton) {
        let index = sender.tag
        
        // Increment count for this item
              itemCounts[index] += 1
        
        
        if let cell = menuCV.cellForItem(at: IndexPath(row: index, section: 0)) as? poperItemsCVCell {
               cell.itemCountLbl.text = "\(itemCounts[index])"
           }
              
              // Update the total count label at the top
              //updateTotalCountLabel()
    }
    
    @objc func minusBtnTapped(_ sender: UIButton) {
        let index = sender.tag
        
        // Decrement count but don't go below 0
              if itemCounts[index] > 0 {
                  itemCounts[index] -= 1
              }
        
        
        // Update the cell's label directly
            if let cell = menuCV.cellForItem(at: IndexPath(row: index, section: 0)) as? poperItemsCVCell {
                cell.itemCountLbl.text = "\(itemCounts[index])"
            }
              // Update the total count label at the top
              //updateTotalCountLabel()
    }
    

    func collectionView(_ collectionView: UICollectionView,
                           layout collectionViewLayout: UICollectionViewLayout,
                           sizeForItemAt indexPath: IndexPath) -> CGSize {
           
           // Calculate width for exactly 2 items per row
           let leftInset: CGFloat = 16
           let rightInset: CGFloat = 16
           let minimumInteritemSpacing: CGFloat = 10
           
           let totalSpacing = leftInset + rightInset + minimumInteritemSpacing
           let availableWidth = collectionView.frame.width - totalSpacing
           let widthPerItem = availableWidth / 2
           
           return CGSize(width: widthPerItem, height: 225) // Fixed height
       }
    }
    
