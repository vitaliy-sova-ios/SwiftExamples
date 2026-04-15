//
//  PhoneValidator.swift
//  facettes
//
//  Created by Vitaliy on 24.07.2024.
//

import Foundation

struct PhoneValidator: Validator {

    func isValid(text: String) -> Bool {
        let digits = text.components(separatedBy: CharacterSet.decimalDigits.inverted)
            .joined()
        return digits.count >= 4
    }
}
