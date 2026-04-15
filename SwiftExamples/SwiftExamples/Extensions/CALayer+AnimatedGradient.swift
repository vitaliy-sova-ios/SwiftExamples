//
//  CALayer+AnimatedGradient.swift
//  facettes
//
//  Created by Vitaliy on 17.07.2024.
//

import UIKit

extension CALayer {
    func addAnimatedGradient() {
        let gradient = CAGradientLayer()
        gradient.zPosition = 1000
        gradient.frame = self.bounds
        gradient.startPoint = CGPoint(x:0.0, y:0.5)
        gradient.endPoint = CGPoint(x:1.0, y:0.5)
        gradient.colors = [UIColor.white.withAlphaComponent(0.01).cgColor, UIColor.white.cgColor, UIColor.white.withAlphaComponent(0.01).cgColor]
        gradient.locations =  [-0.5, 0.5, 1.5]
        gradient.backgroundColor = UIColor.clear.cgColor
        
        let animation = CABasicAnimation(keyPath: "locations")
        animation.fromValue = [-0.1, 0.0, 0.1]
        animation.toValue = [1.0, 2.1, 2.2]
        animation.duration = 2.0
        animation.repeatCount = Float.infinity
        
        // add the animation to the gradient
        gradient.add(animation, forKey: nil)
        
        // add the gradient to the view
        addSublayer(gradient)
    }
}
