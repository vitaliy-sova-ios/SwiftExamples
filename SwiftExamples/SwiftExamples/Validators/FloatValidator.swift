//
//  FloatSizeValidator.swift
//  facettes
//
//  Created by Vitaliy on 17.01.2025.
//

import Foundation

struct FloatValidator: Validator {

    func isValid(text: String) -> Bool {
        let digits = text.digitsAndDot
        let int = Float(digits)
        
        if let int, int > 0 {
            return true
        }
        return false
    }
}
