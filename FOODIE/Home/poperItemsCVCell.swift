//
//  poperItemsCVCell.swift
//  FOODIE
//
//  Created by Apple on 06/03/26.
//

import UIKit

class poperItemsCVCell: UICollectionViewCell {

    @IBOutlet weak var itemNameLbl: UILabel!
    @IBOutlet weak var itemPriceLbl: UILabel!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var itemImg: UIImageView!
    @IBOutlet weak var ratingLbl: UILabel!
    @IBOutlet weak var itemAddingView: UIView!
    @IBOutlet weak var minusBtn: UIButton!
    @IBOutlet weak var plusBtn: UIButton!
    @IBOutlet weak var itemCountLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        mainView.layer.borderWidth = 0.5
        mainView.layer.cornerRadius = 10
        mainView.layer.borderColor = UIColor.lightGray.cgColor
        itemNameLbl.font = UIFont.boldSystemFont(ofSize: 16)
        itemPriceLbl.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        
        itemAddingView.layer.cornerRadius = 8
        itemAddingView.layer.shadowColor = UIColor.black.cgColor
        itemAddingView.layer.shadowOffset = CGSize(width: 0, height: 2)
        itemAddingView.layer.shadowOpacity = 0.4
        itemAddingView.layer.shadowRadius = 4
        itemAddingView.layer.masksToBounds = false
        
        
        
    }

}
