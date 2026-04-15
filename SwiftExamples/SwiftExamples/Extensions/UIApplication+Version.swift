//
//  UIApplication+Version.swift
//  facettes
//
//  Created by Vitaliy on 13.01.2025.
//

import UIKit

extension UIApplication {
    static var release: String {
        return Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "x.x"
    }
    static var build: String {
        return Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "x"
    }
    static var version: String {
        return "\(release).\(build)"
    }
}
