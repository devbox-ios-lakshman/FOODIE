//
//  Alert.swift
//  FOODIE
//
//  Created by Apple on 05/03/26.
//

import UIKit

extension UIViewController {
    
    // MARK: - Basic Alert (With Optional Completion)
    func showAlert(title: String,
                   message: String,
                   completion: (() -> Void)? = nil) {
        showCustomAlert(title: title,
                        message: message,
                        completion: completion)
    }
    
    // MARK: - Alert with Two Buttons
    func showAlertWithTwoButtons(title: String,
                                 message: String,
                                 okButtonTitle: String = "OK",
                                 cancelButtonTitle: String = "Cancel",
                                 okCompletion: (() -> Void)? = nil,
                                 cancelCompletion: (() -> Void)? = nil) {
        
        let alert = UIAlertController(title: nil,
                                      message: nil,
                                      preferredStyle: .alert)
        
        alert.setValue(centeredTitle(title), forKey: "attributedTitle")
        alert.setValue(centeredMessage(message), forKey: "attributedMessage")
        
        let okAction = UIAlertAction(title: okButtonTitle,
                                     style: .default) { _ in
            okCompletion?()
        }
        
        let cancelAction = UIAlertAction(title: cancelButtonTitle,
                                         style: .cancel) { _ in
            cancelCompletion?()
        }
        
        alert.addAction(okAction)
        alert.addAction(cancelAction)
        
        // Make OK text blue and cancel default
           alert.view.tintColor = UIColor.systemBlue
        
        presentCustomAlert(alert)
    }
    
    // MARK: - Error Alert
    func showErrorAlert(message: String) {
        showAlert(title: "Error",
                  message: message)
    }
    
    // MARK: - Success Alert
    func showSuccessAlert(message: String,
                          completion: (() -> Void)? = nil) {
        showAlert(title: "Success",
                  message: message,
                  completion: completion)
    }
    
    // MARK: - Loading Alert
    func showLoadingAlert(message: String = "Loading...") -> UIAlertController {
        
        let alert = UIAlertController(title: nil,
                                      message: nil,
                                      preferredStyle: .alert)
        
        alert.setValue(centeredMessage(message),
                       forKey: "attributedMessage")
        
        let indicator = UIActivityIndicatorView(style: .medium)
        indicator.translatesAutoresizingMaskIntoConstraints = false
        indicator.startAnimating()
        
        alert.view.addSubview(indicator)
        
        NSLayoutConstraint.activate([
            indicator.centerXAnchor.constraint(equalTo: alert.view.centerXAnchor),
            indicator.bottomAnchor.constraint(equalTo: alert.view.bottomAnchor, constant: -20)
        ])
        
        DispatchQueue.main.async {
            self.present(alert, animated: true)
        }
        
        return alert
    }
    
    // MARK: - Hide Loading Alert
    func hideLoadingAlert(_ alert: UIAlertController) {
        DispatchQueue.main.async {
            alert.dismiss(animated: true)
        }
    }
    
    // MARK: - Validation Alert
    func showValidationAlert(for field: String) {
        showAlert(title: "Required",
                  message: "Please enter \(field)")
    }
    
    // MARK: - Core Alert Method
    private func showCustomAlert(title: String,
                                 message: String,
                                 completion: (() -> Void)? = nil) {
        
        let alert = UIAlertController(title: nil,
                                      message: nil,
                                      preferredStyle: .alert)
        
        alert.setValue(centeredTitle(title),
                       forKey: "attributedTitle")
        alert.setValue(centeredMessage(message),
                       forKey: "attributedMessage")
        
        let okAction = UIAlertAction(title: "OK",
                                     style: .default) { _ in
            completion?()
            
        }
        
        alert.addAction(okAction)
        
        // Set tint color BEFORE presenting (this will make OK text blue)
           alert.view.tintColor = UIColor.systemBlue

        
        presentCustomAlert(alert)
    }
    
    // MARK: - Centered Title Helper
    private func centeredTitle(_ text: String) -> NSAttributedString {
        
        let paragraph = NSMutableParagraphStyle()
        paragraph.alignment = .center
        paragraph.lineBreakMode = .byWordWrapping
        
        return NSAttributedString(
            string: text,
            attributes: [
                .font: UIFont.boldSystemFont(ofSize: 20),
                .foregroundColor: UIColor.black,
                .paragraphStyle: paragraph
            ]
        )
    }
    
    // MARK: - Centered Message Helper
    private func centeredMessage(_ text: String) -> NSAttributedString {
        
        let paragraph = NSMutableParagraphStyle()
        paragraph.alignment = .center
        
        return NSAttributedString(
            string: text,
            attributes: [
                .font: UIFont.systemFont(ofSize: 14),
                .foregroundColor: UIColor.darkGray,
                .paragraphStyle: paragraph
            ]
        )
    }
    
    // MARK: - Presentation Styling
    private func presentCustomAlert(_ alert: UIAlertController) {
        
        DispatchQueue.main.async {
            self.present(alert, animated: true) {
                
                if let bgView = alert.view.subviews.first?
                    .subviews.first?
                    .subviews.first {
                    
                    bgView.layer.cornerRadius = 14
                    bgView.clipsToBounds = true
                }
            }
        }
    }
}

