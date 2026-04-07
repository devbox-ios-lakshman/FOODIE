//
//  SplashScreenTwoVC.swift
//  FOODIE
//
//  Created by Apple on 05/03/26.
//

import UIKit

class SplashScreenTwoVC: UIViewController {
    @IBOutlet weak var nextBtn: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        self.nextBtn.layer.cornerRadius = 8
    }
    
    @IBAction func nextBtn_Tapped(_ sender: Any) {
        let obj = self.storyboard?.instantiateViewController(withIdentifier: "LoginVC") as! LoginVC
        self.navigationController?.pushViewController(obj, animated: true)
        
        
    }
    
}
