//
//  String+Digits.swift
//  facettes
//
//  Created by Vitaliy on 24.07.2024.
//

import Foundation

extension String {
    var digits: String {
        return components(separatedBy: CharacterSet.decimalDigits.inverted)
            .joined()
    }
    
    var digitsAndDot: String {
        var set = CharacterSet.decimalDigits
        set.insert(charactersIn: ".")
        return replacingOccurrences(of: ",", with: ".").components(separatedBy: set.inverted)
            .joined()
    }
}
