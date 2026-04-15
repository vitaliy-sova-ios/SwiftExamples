//
//  OfferValidator.swift
//  facettes
//
//  Created by Vitaliy on 24.07.2024.
//

import Foundation

struct IntValidator: Validator {

    func isValid(text: String) -> Bool {
        let digits = text.components(separatedBy: CharacterSet.decimalDigits.inverted)
            .joined()
        let int = Int(digits)
        
        if let int, int > 0 {
            return true
        }
        return false
    }
}
