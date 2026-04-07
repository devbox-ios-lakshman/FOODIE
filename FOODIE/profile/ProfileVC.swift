//
//  ProfileVC.swift
//  FOODIE
//
//  Created by Apple on 10/03/26.
//

import UIKit

class ProfileVC: UIViewController {

    @IBOutlet weak var editProfileView: UIView!
    @IBOutlet weak var profileVie: UIView!
    @IBOutlet weak var profileListNamesTv: UITableView!
    @IBOutlet weak var editBtn: UIButton!
    @IBOutlet weak var logOutBtn: UIButton!
    
    // MARK: - Separate Arrays
       let menuIcons: [String] = ["🛍️","❤️","📍","💳","💬"]
       let menuNames: [String] = ["My Orders","Favourites","My Addresses","Payment Methods","Help & Support"]

    
    override func viewDidLoad() {
        super.viewDidLoad()

        self.profileListNamesTv.delegate = self
        self.profileListNamesTv.dataSource = self
        self.profileListNamesTv.separatorStyle = .none
        
        self.profileListNamesTv.layer.cornerRadius = 12
        
        self.editBtn.layer.cornerRadius = 12
        self.editBtn.layer.borderWidth = 1
        self.editBtn.layer.borderColor = UIColor.white.cgColor
        self.logOutBtn.layer.cornerRadius = 12
        
        // For Email View
        editProfileView.layer.cornerRadius = 12
        editProfileView.layer.shadowColor = UIColor.black.cgColor
        editProfileView.layer.shadowOffset = CGSize(width: 0, height: 2)
        editProfileView.layer.shadowOpacity = 0.4
        editProfileView.layer.shadowRadius = 4
        editProfileView.layer.masksToBounds = false
        
        
        profileVie.layer.borderWidth = 1
        profileVie.layer.borderColor = UIColor.white.cgColor
        profileVie.layer.cornerRadius = 20
  
        //Register Cell
        profileListNamesTv.register(UINib(nibName: "ProfileCell", bundle: nil), forCellReuseIdentifier: "ProfileCell")

    }
    @IBAction func backBtn_Tapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func editProfileBtn_Tapped(_ sender: Any) {
    }
    
    @IBAction func logOutBtn_Tapped(_ sender: Any) {
    }
    // Helper — converts emoji string to UIImage
    func emojiToImage(_ emoji: String, size: CGFloat = 30) -> UIImage? {
        let label = UILabel(frame: CGRect(x: 0, y: 0, width: size, height: size))
        label.text = emoji
        label.font = .systemFont(ofSize: size * 0.8)
        label.textAlignment = .center
        UIGraphicsBeginImageContextWithOptions(label.bounds.size, false, 0)
        label.layer.render(in: UIGraphicsGetCurrentContext()!)
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return image
    }
    
}
extension ProfileVC : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return menuNames.count
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 75
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProfileCell",for: indexPath) as! ProfileCell
        
        let namesArray = self.menuNames[indexPath.row]
        let menuIcon = self.menuIcons[indexPath.row]
        
        cell.nameLbl.text = self.menuNames[indexPath.row]
        cell.imgView.image = emojiToImage(menuIcons[indexPath.row])  // ← converts emoji → UIImage
        cell.selectionStyle = .none
        
        return cell
        
    }
    
    
}
