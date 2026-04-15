//
//  Array+ClearDuplicates.swift
//  facettes
//
//  Created by Vitaliy on 20.01.2025.
//

extension Array where Element == String {
    var clearDuplicates: [Element] {
        var temp: [Element] = []
        
        for item in self {
            if !temp.contains(where: { $0.lowercased() == item.lowercased() }) {
                temp.append(item)
            }
        }
        
        return temp
    }
}
