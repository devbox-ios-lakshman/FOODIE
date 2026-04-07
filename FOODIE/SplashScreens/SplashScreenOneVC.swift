//
//  SplashScreenOneVC.swift
//  FOODIE
//
//  Created by Apple on 05/03/26.
//

import UIKit

class SplashScreenOneVC: UIViewController {
    
    @IBOutlet weak var nextBtn: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.nextBtn.layer.cornerRadius = 8

    }
    
    @IBAction func nextBtn_Tapped(_ sender: Any) {
        let obj = self.storyboard?.instantiateViewController(withIdentifier: "SplashScreenTwoVC") as! SplashScreenTwoVC
        self.navigationController?.pushViewController(obj, animated: true)
    }
    
}
