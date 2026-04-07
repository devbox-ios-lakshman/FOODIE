//
//  ItemsDetailsVC.swift
//  FOODIE
//
//  Created by Apple on 07/03/26.
//

import UIKit

class ItemsDetailsVC: UIViewController {
    
    @IBOutlet weak var itemImage: UIImageView!
    @IBOutlet weak var itemPriceLbl: UILabel!
    @IBOutlet weak var itemNameLbl: UILabel!
    @IBOutlet weak var cartBtn_Tapped: UIButton!
    @IBOutlet weak var descLbl: UILabel!
    @IBOutlet weak var ratingLbl: UILabel!
    @IBOutlet weak var imageView: UIView!
    @IBOutlet weak var favBtn: UIButton!
    @IBOutlet weak var ratingimgView: UIImageView!
    
    // Properties to receive data from HomeVC
       var itemImageName: String = ""
       var itemName: String = ""
       var itemPrice: String = ""
       var itemRating: String = ""
       var itemCategory: String = ""
      var itemdescription: String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()

        self.cartBtn_Tapped.layer.cornerRadius = 12
        self.imageView.layer.cornerRadius = 12
        self.favBtn.layer.cornerRadius = 12
        
        setupUI()
        setupStarRating()
        
    }
    
    func setupUI() {
        itemImage.image = UIImage(named: itemImageName)
        itemNameLbl.text = itemName
        itemPriceLbl.text = "₹\(itemPrice)"
        ratingLbl.text = "\(itemRating)/5"
        descLbl.text = itemdescription
    }
    
    // MARK: - Star Rating (fixed spacing)
    func setupStarRating() {
            // Clear old stars
            ratingimgView.subviews.forEach { $0.removeFromSuperview() }
            
            let rating    = Double(itemRating) ?? 0
            let starSize: CGFloat = 22   // star width & height
            let spacing:  CGFloat = 6    // gap between stars
            let totalW    = (starSize * 5) + (spacing * 4)  // total row width
            
            // Change startX to (ratingimgView.frame.width - totalW) / 2 for center
            let startX: CGFloat = 0
            let startY: CGFloat = (ratingimgView.frame.height - starSize) / 2
            
            for i in 1...5 {
                let x = startX + CGFloat(i - 1) * (starSize + spacing)
                
                let starView             = UIImageView()
                starView.frame           = CGRect(x: x, y: startY, width: starSize, height: starSize)
                starView.contentMode     = .scaleAspectFit
                
                let iDouble = Double(i)
                
                if iDouble <= rating {
                    // Full ★
                    starView.image     = UIImage(systemName: "star.fill")
                    starView.tintColor = UIColor(red: 1.0, green: 0.78, blue: 0.0, alpha: 1)
                    
                } else if iDouble - rating > 0 && iDouble - rating < 1 {
                    // Half ✭
                    starView.image     = UIImage(systemName: "star.leadinghalf.filled")
                    starView.tintColor = UIColor(red: 1.0, green: 0.78, blue: 0.0, alpha: 1)
                    
                } else {
                    // Empty ☆
                    starView.image     = UIImage(systemName: "star")
                    starView.tintColor = UIColor.systemGray3
                }
                
                ratingimgView.addSubview(starView)
            }
            
            // Make sure ratingimgView doesn't clip the stars
            ratingimgView.clipsToBounds = false
            ratingimgView.isUserInteractionEnabled = false
        }
    @IBAction func backBtn_Tapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
        
    }
    @IBAction func favouriteBtn_Tapped(_ sender: Any) {
        showAlert(title: "FOODIE", message: "item Added to favourites")
        
    }
    
    @IBAction func addToCartBtn_Tapped(_ sender: Any) {
        
        let item = OrderItem(
               name: itemName,
               price: itemPrice,
               image: itemImageName,
               quantity: 1, rating: "")
        
        let obj = self.storyboard?.instantiateViewController(withIdentifier: "MyOrderItemListVC") as! MyOrderItemListVC
        obj.selectedItems = [item]
//        self.navigationController?.pushViewController(obj, animated: true)
        FoodieRippleLoader.shared.showAndNavigate(from: self, to: obj)
        
        
    }
    
}
