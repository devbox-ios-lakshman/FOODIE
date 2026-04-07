//
//  OtpVC.swift
//  FOODIE
//
//  Created by Apple on 05/03/26.
//

import UIKit

class OtpVC: UIViewController {

    @IBOutlet weak var otpView: UIView!
    @IBOutlet weak var firstView: UIView!
    @IBOutlet weak var firstTF: UITextField!
    @IBOutlet weak var secondView: UIView!
    @IBOutlet weak var secondTF: UITextField!
    @IBOutlet weak var thirdView: UIView!
    @IBOutlet weak var thirdTF: UITextField!
    @IBOutlet weak var fourthView: UIView!
    @IBOutlet weak var fourthTF: UITextField!
    @IBOutlet weak var submitBtn: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        // Set delegates and numeric keyboard
        [firstTF, secondTF, thirdTF, fourthTF].forEach {
            $0?.delegate = self
            $0?.keyboardType = .numberPad
            $0?.textAlignment = .center
        }
        
        otpView.layer.cornerRadius = 6
        otpView.layer.shadowColor = UIColor.black.cgColor
        otpView.layer.shadowOffset = CGSize(width: 0, height: 2)
        otpView.layer.shadowOpacity = 0.4
        otpView.layer.shadowRadius = 4
        otpView.layer.masksToBounds = false
        

        firstView.layer.cornerRadius = 6
        firstView.layer.shadowColor = UIColor.black.cgColor
        firstView.layer.shadowOffset = CGSize(width: 0, height: 2)
        firstView.layer.shadowOpacity = 0.4
        firstView.layer.shadowRadius = 4
        firstView.layer.masksToBounds = false
        
        firstView.layer.borderColor = hexStringToUIColor(hex: "EC2578").cgColor
        firstView.layer.borderWidth = 0.6
        
        secondView.layer.borderColor = hexStringToUIColor(hex: "EC2578").cgColor
        secondView.layer.borderWidth = 0.6
        
        thirdView.layer.borderColor = hexStringToUIColor(hex: "EC2578").cgColor
        thirdView.layer.borderWidth = 0.6
        
        fourthView.layer.borderColor = hexStringToUIColor(hex: "EC2578").cgColor
        fourthView.layer.borderWidth = 0.6
      
        
        secondView.layer.cornerRadius = 6
        secondView.layer.shadowColor = UIColor.black.cgColor
        secondView.layer.shadowOffset = CGSize(width: 0, height: 2)
        secondView.layer.shadowOpacity = 0.4
        secondView.layer.shadowRadius = 4
        secondView.layer.masksToBounds = false
        
        thirdView.layer.cornerRadius = 6
        thirdView.layer.shadowColor = UIColor.black.cgColor
        thirdView.layer.shadowOffset = CGSize(width: 0, height: 2)
        thirdView.layer.shadowOpacity = 0.4
        thirdView.layer.shadowRadius = 4
        thirdView.layer.masksToBounds = false
        
        fourthView.layer.cornerRadius = 6
        fourthView.layer.shadowColor = UIColor.black.cgColor
        fourthView.layer.shadowOffset = CGSize(width: 0, height: 2)
        fourthView.layer.shadowOpacity = 0.4
        fourthView.layer.shadowRadius = 4
        fourthView.layer.masksToBounds = false
        
        submitBtn.layer.cornerRadius = 8
        
    
    }
    
    @IBAction func submitBtn_Tapped(_ sender: Any) {
        
        let otp = "\(firstTF.text ?? "")\(secondTF.text ?? "")\(thirdTF.text ?? "")\(fourthTF.text ?? "")"
        
        if otp.count < 4 {
            showAlert(title: "FOODIE", message: "Please enter 4‑digit OTP")
            return
        }
        
        print("Entered OTP: \(otp)")
        // Call your API here with `otp'
        
        let obj = self.storyboard?.instantiateViewController(withIdentifier: "HomeVC") as! HomeVC
        self.navigationController?.pushViewController(obj, animated: true)
        
    }
    @IBAction func backBtn_Tapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
}
extension OtpVC: UITextFieldDelegate {
    func textField(_ textField: UITextField,
                   shouldChangeCharactersIn range: NSRange,
                   replacementString string: String) -> Bool {

        // Allow only digits
        let allowed = CharacterSet.decimalDigits
        if string.rangeOfCharacter(from: allowed.inverted) != nil && !string.isEmpty {
            return false
        }

        // Handle backspace (string is empty)
        if string.isEmpty {
            textField.text = ""
            switch textField {
            case secondTF: firstTF.becomeFirstResponder()
            case thirdTF:  secondTF.becomeFirstResponder()
            case fourthTF: thirdTF.becomeFirstResponder()
            default: break
            }
            return false
        }

        // Handle digit entry (only 1 digit per field)
        textField.text = string
        switch textField {
        case firstTF:  secondTF.becomeFirstResponder()
        case secondTF: thirdTF.becomeFirstResponder()
        case thirdTF:  fourthTF.becomeFirstResponder()
        case fourthTF: fourthTF.resignFirstResponder()
        default: break
        }
        return false
    }
}


