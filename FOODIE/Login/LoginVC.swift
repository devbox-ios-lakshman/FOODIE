//
//  LoginVC.swift
//  FOODIE
//
//  Created by Apple on 05/03/26.
//

import UIKit

class LoginVC: UIViewController, UITextFieldDelegate {

    @IBOutlet weak var loginView: UIView!
    @IBOutlet weak var mobileNunView: UIView!
    @IBOutlet weak var mobileNumTF: UITextField!
    @IBOutlet weak var submitBtn: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // For Email View
        loginView.layer.cornerRadius = 6
        loginView.layer.shadowColor = UIColor.black.cgColor
        loginView.layer.shadowOffset = CGSize(width: 0, height: 2)
        loginView.layer.shadowOpacity = 0.4
        loginView.layer.shadowRadius = 4
        loginView.layer.masksToBounds = false
        
        mobileNunView.layer.cornerRadius = 8
        mobileNunView.layer.shadowColor = UIColor.black.cgColor
        mobileNunView.layer.shadowOffset = CGSize(width: 0, height: 2)
        mobileNunView.layer.shadowOpacity = 0.4
        
        mobileNumTF.delegate = self
        
        submitBtn.layer.cornerRadius = 8
        
    }
    
    @IBAction func submitBtn_Tapped(_ sender: Any) {
        guard let mobile = mobileNumTF.text, !mobile.isEmpty else {
            showAlert(title: "FOODIE", message: "Please enter mobile number")
            return 
        }
        
        if mobile.count != 10 {
            showAlert(title: "FOODIE", message: "Please enter valid 10 digit mobile number")
            return // Add this return statement
        }
        
        // First digit must be 6,7,8,9
        if let first = mobile.first, !["6","7","8","9"].contains(String(first)) {
            showAlert(title: "Partner App", message: "Please enter valid mobile number")
            return // Add this return statement
        }
        
        let obj = self.storyboard?.instantiateViewController(withIdentifier: "RegisterVC") as! RegisterVC
        self.navigationController?.pushViewController(obj, animated: true)
    }

    
    @IBAction func registerBtn_Tapped(_ sender: Any) {
        let obj = self.storyboard?.instantiateViewController(withIdentifier: "RegisterVC") as! RegisterVC
        self.navigationController?.pushViewController(obj, animated: true)
        
        
    }
}

extension LoginVC {
    
    func textField(_ textField: UITextField,
                   shouldChangeCharactersIn range: NSRange,
                   replacementString string: String) -> Bool {
        
        if textField == mobileNumTF {
            
            // Allow only numbers
            let allowedCharacters = CharacterSet.decimalDigits
            let characterSet = CharacterSet(charactersIn: string)
            
            if !allowedCharacters.isSuperset(of: characterSet) {
                return false
            }
            
            let currentText = textField.text ?? ""
            guard let stringRange = Range(range, in: currentText) else { return false }
            let updatedText = currentText.replacingCharacters(in: stringRange, with: string)
            
            // Max 10 digits
            if updatedText.count > 10 {
                return false
            }
            
            return true
        }
        
        return true
    }
}
