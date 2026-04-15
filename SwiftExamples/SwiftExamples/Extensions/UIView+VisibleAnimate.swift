//
//  UIView+VisibleAnimate.swift
//  facettes
//
//  Created by Vitaliy on 17.07.2024.
//

import UIKit

extension UIView {
    func hideView(_ isHide: Bool, animate: Bool) {
        if !isHide {
            isHidden = false
        }
        UIView.animate(withDuration: animate ? 0.8 : 0) {
            self.alpha = isHide ? 0 : 1
        } completion: { _ in
            if isHide {
                self.isHidden = true
            }
        }
    }
    
    func hideViewAndRemove() {
        UIView.animate(withDuration: 0.8) {
            self.alpha = 0
        } completion: { _ in
            self.removeFromSuperview()
        }
    }
}
