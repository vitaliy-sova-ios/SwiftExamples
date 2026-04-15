//
//  Logger.swift
//  facettes
//
//  Created by Vitaliy on 09.05.2024.
//

import Foundation

enum LogTag {
    
    case error
    case warning
    case success
    case ui
    case network
    case other
    
    var label: String {
        switch self {
        case .error   : return "[ERROR 🔴]"
        case .warning : return "[WARNING 🟠]"
        case .success : return "[SUCCESS 🟢]"
        case .ui      : return "[UI 🔵]"
        case .network : return "[NETWORK 🌍]"
        case .other   : return "[OTHER ⚪️]"
        }
    }
}

let excludedLogTags: [LogTag] = []

func appLog(tag: LogTag = .other, _ items: Any...,
            file: String = #file,
            function: String = #function,
            line: Int = #line ,
            separator: String = " ") {
#if DEBUG
    
    guard excludedLogTags.contains(tag) == false else { return }
    
    let shortFileName = file.components(separatedBy: "/").last ?? "---"
    
    let output = items.map {
        if let itm = $0 as? CustomStringConvertible {
            return "\(itm.description)"
        } else {
            return "\($0)"
        }
    }
        .joined(separator: separator)
    
    print("")
    var msg = "\(tag.label) \(shortFileName) - \(function) - line \(line)"
    if !output.isEmpty { msg += "\n\(output)" }
    print(msg)
#endif
}
