//
//  Validator.swift
//  facettes
//
//  Created by Vitaliy on 24.07.2024.
//

import Foundation

protocol Validator {
    func isValid(text: String) -> Bool
}

struct EmptyValidator: Validator {
    func isValid(text: String) -> Bool { return true }
}
