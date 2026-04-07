//
//  FoodieRippleLoader.swift
//  FOODIE
//
//  Created by Apple on 10/03/26.
//

import UIKit

class FoodieRippleLoader {
    
    static let shared = FoodieRippleLoader()
    private init() {}
    
    private var iconTimer: Timer?
    private var iconIndex = 0
    private let foodIcons = ["🍕","🍔","🍩","🍦","🍫","🧁","🍟","🌮","🍰","🥗"]
    private let pink = UIColor(red: 235/255, green: 50/255, blue: 120/255, alpha: 1.0)

    // Card size constants
    private let cardW: CGFloat = 170
    private let cardH: CGFloat = 130

    func showAndNavigate(from vc: UIViewController, to destination: UIViewController) {

        // MARK: - Overlay (no background, no blur)
        let overlay = UIView(frame: UIScreen.main.bounds)
        overlay.backgroundColor = .clear
        overlay.alpha = 0
        UIApplication.shared.windows.first?.addSubview(overlay)

        let cx = overlay.bounds.midX
        let cy = overlay.bounds.midY

        // MARK: - White Card (170 x 130)
        let card = UIView()
        card.backgroundColor     = .white
        card.layer.cornerRadius  = 22
        card.layer.shadowColor   = pink.cgColor
        card.layer.shadowOpacity = 0.3
        card.layer.shadowRadius  = 24
        card.layer.shadowOffset  = CGSize(width: 0, height: 12)
        card.frame               = CGRect(x: cx - cardW/2, y: cy - cardH/2,
                                          width: cardW, height: cardH)
        card.alpha               = 0
        card.transform           = CGAffineTransform(scaleX: 0.1, y: 0.1)
        overlay.addSubview(card)

        // Card fade + pop in
        UIView.animate(withDuration: 0.35, delay: 0.0,
                       usingSpringWithDamping: 0.6,
                       initialSpringVelocity: 0.8) {
            card.transform = .identity
            card.alpha     = 1
        }

        // MARK: - Outer Spinning Arc
        let arcSize: CGFloat = 80
        let arcView = UIView(frame: CGRect(
            x: (cardW - arcSize) / 2,       //centered using cardW
            y: (cardH - arcSize) / 2 - 8,   //centered using cardH
            width: arcSize,
            height: arcSize
        ))
        arcView.backgroundColor = .clear
        card.addSubview(arcView)

        let outerArc = CAShapeLayer()
        outerArc.path        = UIBezierPath(ovalIn: CGRect(x: 2, y: 2,
                                            width: arcSize-4, height: arcSize-4)).cgPath
        outerArc.fillColor   = UIColor.clear.cgColor
        outerArc.strokeColor = pink.cgColor
        outerArc.lineWidth   = 3.5
        outerArc.lineCap     = .round
        outerArc.strokeStart = 0
        outerArc.strokeEnd   = 0.75
        arcView.layer.addSublayer(outerArc)

        let outerSpin = CABasicAnimation(keyPath: "transform.rotation")
        outerSpin.toValue              = CGFloat.pi * 2
        outerSpin.duration             = 0.8
        outerSpin.repeatCount          = .infinity
        outerSpin.isRemovedOnCompletion = false
        arcView.layer.add(outerSpin, forKey: "outerSpin")

        // MARK: - Inner Reverse Arc
        let innerSize: CGFloat = 54
        let innerArcView = UIView(frame: CGRect(
            x: (cardW - innerSize) / 2,      // centered using cardW
            y: (cardH - innerSize) / 2 - 8,  //centered using cardH
            width: innerSize,
            height: innerSize
        ))
        innerArcView.backgroundColor = .clear
        card.addSubview(innerArcView)

        let innerArc = CAShapeLayer()
        innerArc.path        = UIBezierPath(ovalIn: CGRect(x: 2, y: 2,
                                            width: innerSize-4, height: innerSize-4)).cgPath
        innerArc.fillColor   = UIColor.clear.cgColor
        innerArc.strokeColor = pink.withAlphaComponent(0.35).cgColor
        innerArc.lineWidth   = 2.5
        innerArc.lineCap     = .round
        innerArc.strokeStart = 0
        innerArc.strokeEnd   = 0.5
        innerArcView.layer.addSublayer(innerArc)

        let innerSpin = CABasicAnimation(keyPath: "transform.rotation")
        innerSpin.toValue              = -CGFloat.pi * 2
        innerSpin.duration             = 1.4
        innerSpin.repeatCount          = .infinity
        innerSpin.isRemovedOnCompletion = false
        innerArcView.layer.add(innerSpin, forKey: "innerSpin")

        // MARK: - Center Cycling Emoji
        let iconLbl           = UILabel()
        iconLbl.text          = foodIcons[0]
        iconLbl.font          = .systemFont(ofSize: 22)
        iconLbl.textAlignment = .center
        iconLbl.frame         = CGRect(x: 0, y: 0, width: cardW, height: cardH - 24)
        card.addSubview(iconLbl)

        UIView.animate(withDuration: 0.7, delay: 0,
                       options: [.repeat, .autoreverse, .curveEaseInOut]) {
            iconLbl.transform = CGAffineTransform(scaleX: 1.15, y: 1.15).rotated(by: 0.1)
        }

        // MARK: - Loading Label
        let loadingLbl           = UILabel()
        loadingLbl.text          = "Loading..."
        loadingLbl.font          = UIFont(name: "Helvetica-Bold", size: 11) ?? .boldSystemFont(ofSize: 11)
        loadingLbl.textColor     = pink
        loadingLbl.textAlignment = .center
        loadingLbl.frame         = CGRect(x: 0, y: cardH - 22, width: cardW, height: 18)
        card.addSubview(loadingLbl)

        UIView.animate(withDuration: 0.8, delay: 0, options: [.repeat, .autoreverse]) {
            loadingLbl.alpha = 0.3
        }

        // MARK: - Fade In Overlay
        UIView.animate(withDuration: 0.22) { overlay.alpha = 1 }

        // MARK: - Icon Cycling Timer
        iconIndex = 0
        iconTimer = Timer.scheduledTimer(withTimeInterval: 0.38, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            self.iconIndex = (self.iconIndex + 1) % self.foodIcons.count
            UIView.animate(withDuration: 0.1) {
                iconLbl.transform = CGAffineTransform(scaleX: 0.3, y: 0.3).rotated(by: -.pi / 6)
            } completion: { _ in
                iconLbl.text = self.foodIcons[self.iconIndex]
                UIView.animate(withDuration: 0.15, delay: 0,
                               usingSpringWithDamping: 0.5,
                               initialSpringVelocity: 0.8) {
                    iconLbl.transform = .identity
                }
            }
        }

        // MARK: - Navigate after 1.8s
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
            self.iconTimer?.invalidate()
            self.iconTimer = nil
            UIView.animate(withDuration: 0.2) { overlay.alpha = 0 } completion: { _ in
                overlay.removeFromSuperview()
                vc.navigationController?.pushViewController(destination, animated: true)
            }
        }
    }
}
