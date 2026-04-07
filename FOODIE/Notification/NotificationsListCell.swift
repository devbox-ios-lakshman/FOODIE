//
//  NotificationsListCell.swift
//  FOODIE
//
//  Created by Apple on 11/03/26.
//

import UIKit

class NotificationsListCell: UITableViewCell {

    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var subNameLbl: UILabel!
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var itemImage: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
       
        
        // For Email View
        mainView.layer.cornerRadius = 10
        mainView.layer.shadowColor = UIColor.black.cgColor
        mainView.layer.shadowOffset = CGSize(width: 0, height: 2)
        mainView.layer.shadowOpacity = 0.4
        mainView.layer.shadowRadius = 3
        mainView.layer.masksToBounds = false
        
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
