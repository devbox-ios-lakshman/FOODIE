//
//  NotificationsVC.swift
//  FOODIE
//
//  Created by Apple on 11/03/26.
//

import UIKit

class NotificationsVC: UIViewController {
    
    @IBOutlet weak var notificationsTV: UITableView!
    
    var itemsNamesArray = ["Your order has been taken by the driver", "Topup for $100 was successfull", "Your order has been cancelled"]
                           
    var nameArray = ["Recently", "10:30 AM", "22 July 2026"]
    
    var ImagesArray = ["Success Icon", "Top Up Icon", "Cancel Icon"]
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
     
        self.notificationsTV.delegate = self
        self.notificationsTV.dataSource = self
        self.notificationsTV.separatorStyle = .none
        
        notificationsTV.register(UINib(nibName: "NotificationsListCell", bundle: nil), forCellReuseIdentifier: "NotificationsListCell")
        
    }

    @IBAction func backBtn_Tapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
        
    }
}
extension NotificationsVC : UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return itemsNamesArray.count
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "NotificationsListCell",for: indexPath) as! NotificationsListCell
        
        let subnameArray = self.nameArray[indexPath.row]
        let titleNameArray = self.itemsNamesArray[indexPath.row]
        let imageArray = self.ImagesArray[indexPath.row]
        
        cell.nameLbl.text = titleNameArray
        cell.subNameLbl.text = subnameArray
        cell.itemImage.image = UIImage(named: imageArray)
        cell.selectionStyle = .none
        
        return cell
    }
    
    
}
