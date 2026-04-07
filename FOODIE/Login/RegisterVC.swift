//
//  RegisterVC.swift
//  FOODIE
//
//  Created by Apple on 05/03/26.
//

import UIKit

class RegisterVC: UIViewController, UITextFieldDelegate {
    
    @IBOutlet weak var registerView: UIView!
    @IBOutlet weak var mobileNunView: UIView!
    @IBOutlet weak var mobileNumTF: UITextField!
    @IBOutlet weak var nameView: UIView!
    @IBOutlet weak var NameTF: UITextField!
    @IBOutlet weak var emailView: UIView!
    @IBOutlet weak var emailTF: UITextField!
    @IBOutlet weak var submitBtn: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        registerView.layer.cornerRadius = 6
        registerView.layer.shadowColor = UIColor.black.cgColor
        registerView.layer.shadowOffset = CGSize(width: 0, height: 2)
        registerView.layer.shadowOpacity = 0.4
        registerView.layer.shadowRadius = 4
        registerView.layer.masksToBounds = false
        
        
        mobileNunView.layer.cornerRadius = 8
        mobileNunView.layer.shadowColor = UIColor.black.cgColor
        mobileNunView.layer.shadowOffset = CGSize(width: 0, height: 2)
        mobileNunView.layer.shadowOpacity = 0.4
        
        mobileNumTF.delegate = self
        
        nameView.layer.cornerRadius = 8
        nameView.layer.shadowColor = UIColor.black.cgColor
        nameView.layer.shadowOffset = CGSize(width: 0, height: 2)
        nameView.layer.shadowOpacity = 0.4
        
        
        
        emailView.layer.cornerRadius = 8
        emailView.layer.shadowColor = UIColor.black.cgColor
        emailView.layer.shadowOffset = CGSize(width: 0, height: 2)
        emailView.layer.shadowOpacity = 0.4
        
        
        submitBtn.layer.cornerRadius = 8
        
        
    }
    
    @IBAction func submitBtn_Tapped(_ sender: Any) {
        
        guard let mobile = mobileNumTF.text, !mobile.isEmpty else {
            showAlert(title: "FOODIE", message: "Please enter mobile number")
            return
        }
        
        if mobile.count != 10 {
            showAlert(title: "FOODIE", message: "Please enter valid 10 digit mobile number")
        }
        
        // First digit must be 6,7,8,9
            if let first = mobile.first, !["6","7","8","9"].contains(String(first)) {
                showAlert(title: "Partner App", message: "Please enter valid mobile number")
                return
            }
        
        guard let name = NameTF.text, !name.isEmpty else {
            showAlert(title: "FOODIE", message: "Please enter name")
            return
        }
        
        guard let email = emailTF.text, !email.isEmpty else {
            showAlert(title: "FOODIE", message: "Please enter email")
            return
        }
        
        if !isValidEmail(email) {
            showAlert(title: "FOODIE", message: "Please enter a valid email address")
            return
        }
        
        let obj = self.storyboard?.instantiateViewController(withIdentifier: "OtpVC") as! OtpVC
        self.navigationController?.pushViewController(obj, animated: true)
    
    }
    
    func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailPred.evaluate(with: email)
    }

    @IBAction func signUpBtn_Tapped(_ sender: Any) {
        let obj = self.storyboard?.instantiateViewController(withIdentifier: "LoginVC") as! LoginVC
        self.navigationController?.pushViewController(obj, animated: true)
        
    }
}
extension RegisterVC {
    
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


