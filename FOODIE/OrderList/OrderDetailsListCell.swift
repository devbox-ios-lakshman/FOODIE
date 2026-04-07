//
//  OrderDetailsListCell.swift
//  FOODIE
//
//  Created by Apple on 09/03/26.
//

import UIKit

class OrderDetailsListCell: UITableViewCell {

    @IBOutlet weak var diffLbl: UILabel!
    @IBOutlet weak var subView: UIView!
    @IBOutlet weak var itemImg: UIImageView!
    @IBOutlet weak var itemNameLbl: UILabel!
    @IBOutlet weak var itemCountLbl: UILabel!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var itemPriceLbl: UILabel!
    @IBOutlet weak var qtyView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        // For Email View
        mainView.layer.cornerRadius = 12
        subView.layer.cornerRadius = 12
        qtyView.layer.cornerRadius = 8
        mainView.layer.shadowColor = UIColor.black.cgColor
        mainView.layer.shadowOffset = CGSize(width: 0, height: 2)
        mainView.layer.shadowOpacity = 0.4
        mainView.layer.shadowRadius = 4
        mainView.layer.masksToBounds = false
        
    }
    
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
}
