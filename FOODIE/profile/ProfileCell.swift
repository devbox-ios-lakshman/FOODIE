//
//  ProfileCell.swift
//  FOODIE
//
//  Created by Apple on 10/03/26.
//

import UIKit

class ProfileCell: UITableViewCell {
    
    
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var mainView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()

        mainView.layer.cornerRadius = 8
        mainView.layer.shadowColor = UIColor.black.cgColor
        mainView.layer.shadowOffset = CGSize(width: 0, height: 1.5)
        mainView.layer.shadowOpacity = 0.2
        mainView.layer.shadowRadius = 2
        mainView.layer.masksToBounds = false
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
