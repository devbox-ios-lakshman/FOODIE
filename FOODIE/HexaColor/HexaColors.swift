//
//  HexaColors.swift
//  FOODIE
//
//  Created by Apple on 05/03/26.
//

import Foundation
import UIKit

func hexStringToUIColor (hex:String) -> UIColor {
    var cString:String = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
    
    if (cString.hasPrefix("#")) {
        cString.remove(at: cString.startIndex)
    }
    
    if ((cString.count) != 6) {
        return UIColor.gray
    }
    
    var rgbValue:UInt64 = 0
    Scanner(string: cString).scanHexInt64(&rgbValue)
    
    return UIColor(
        red: CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0,
        green: CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0,
        blue: CGFloat(rgbValue & 0x0000FF) / 255.0,
        alpha: CGFloat(1.0)
    )
}
import UIKit

extension UITextField {
    func setPlaceholderTextColor(_ hexString: String) {
        guard let placeholder = placeholder else { return }
        
        var colorString = hexString.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        
        if colorString.hasPrefix("#") {
            colorString.remove(at: colorString.startIndex)
        }
        
        var rgbValue: UInt64 = 0
        Scanner(string: colorString).scanHexInt64(&rgbValue)
        
        let red = CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0
        let green = CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0
        let blue = CGFloat(rgbValue & 0x0000FF) / 255.0
        
        let color = UIColor(red: red, green: green, blue: blue, alpha: 1.0)
        
        let attributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: color,
            // Add any other desired attributes, like font, size, etc.
        ]
        
        attributedPlaceholder = NSAttributedString(string: placeholder, attributes: attributes)
    }
}
import UIKit

extension UIView {
    func setDynamicCornerRadius(maxCornerRadius: CGFloat) {
        let screenWidth = UIScreen.main.bounds.width
        let cornerRadius = screenWidth / 20.0 // You can adjust this ratio based on your preference
        layer.cornerRadius = min(cornerRadius, maxCornerRadius)
        layer.masksToBounds = true
    }
}


extension UIImageView {
    func setDynamicIVCornerRadius(maxCornerRadius: CGFloat) {
        let screenWidth = UIScreen.main.bounds.width
        let cornerRadius = screenWidth / 20.0 // You can adjust this ratio based on your preference
        layer.cornerRadius = min(cornerRadius, maxCornerRadius)
        layer.masksToBounds = true
    }
}


extension UIButton {
    func setDynamicButtonCornerRadius(maxCornerRadius: CGFloat) {
        let screenWidth = UIScreen.main.bounds.width
        let cornerRadius = screenWidth / 20.0 // You can adjust this ratio based on your preference
        layer.cornerRadius = min(cornerRadius, maxCornerRadius)
        layer.masksToBounds = true
    }
}



extension UITextField {
    func applyCustomStyle() {
//        layer.cornerRadius = 10
//        layer.borderWidth = 1.0
//        layer.borderColor = hexStringToUIColor(hex: "CCCCCC").cgColor

        if let customFont = UIFont(name: "Poppins-Medium", size: 15) {
            font = customFont
        }

        textColor = hexStringToUIColor(hex: "707070")
        setPlaceholderTextColor("#707070")
    }
}



extension UIView {
    func applyCustomView() {
        layer.cornerRadius = 10
        layer.borderWidth = 1.0
        layer.borderColor = hexStringToUIColor(hex: "CCCCCC").cgColor
    }
    func applyCustomView1() {
        layer.cornerRadius = 10
        layer.borderWidth = 1.0
        layer.borderColor = hexStringToUIColor(hex: "A53860").cgColor
    }
    func applyView(color : String,radius : CGFloat) {
        layer.cornerRadius = radius
        layer.borderWidth = 1.0
        layer.borderColor = hexStringToUIColor(hex: color).cgColor
    }
}


class CustomLineSpacingLabel: UILabel {
    
    var lineSpacing: CGFloat = 7.0 // Adjust the line spacing as needed
    
    override func drawText(in rect: CGRect) {
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = lineSpacing
        
        let attributes: [NSAttributedString.Key: Any] = [
            NSAttributedString.Key.paragraphStyle: paragraphStyle
        ]
        
        if let attributedText = self.attributedText {
            let attributedString = NSMutableAttributedString(attributedString: attributedText)
            attributedString.addAttributes(attributes, range: NSMakeRange(0, attributedString.length))
            self.attributedText = attributedString
        }
        self.contentMode = .center
        super.drawText(in: rect)
    }
}
class CustomLineSpacingLabel1: UILabel {
    
    var lineSpacing: CGFloat = 7.0 // Adjust the line spacing as needed
    
    override func drawText(in rect: CGRect) {
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = lineSpacing

        let attributes: [NSAttributedString.Key: Any] = [
            NSAttributedString.Key.paragraphStyle: paragraphStyle
        ]

        if let attributedText = self.attributedText {
            let mutableAttributedString = NSMutableAttributedString(attributedString: attributedText)
            mutableAttributedString.addAttributes(attributes, range: NSMakeRange(0, mutableAttributedString.length))
            self.attributedText = mutableAttributedString
        }
        
        // Calculate the height of the text
        let textHeight = self.sizeThatFits(rect.size).height
        
        // Calculate the vertical offset to center the text
        let yOffset = (rect.size.height - textHeight) / 2
        
        // Adjust the text's frame to be vertically centered
        let centeredRect = CGRect(x: rect.origin.x, y: rect.origin.y + yOffset, width: rect.size.width, height: textHeight)
        self.contentMode = .center
        super.drawText(in: centeredRect)
    }
}


