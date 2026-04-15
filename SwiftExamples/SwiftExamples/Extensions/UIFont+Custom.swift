//
//  UIFont+Custom.swift
//  facettes
//
//  Created by Vitaliy on 22.05.2024.
//

import UIKit

//100    Thin (Hairline)
//200    Extra Light (Ultra Light)
//300    Light
//400    Normal (Regular)
//500    Medium
//600    Semi Bold (Demi Bold)
//700    Bold
//800    Extra Bold (Ultra Bold)
//900    Black (Heavy)
//950    Extra Black (Ultra Black)

extension UIFont {
    class func custom(size: CGFloat, weight: UIFont.Weight, italic: Bool = false) -> UIFont {
        var fontName = "Inter"
        
        switch weight {
        case .thin:         fontName += "-Thin"
        case .ultraLight:   fontName += "-ExtraLight"
        case .light:        fontName += "-Light"
        case .regular:      fontName += "-Regular"
        case .medium:       fontName += "-Medium"
        case .semibold:     fontName += "-SemiBold"
        case .bold:         fontName += "-Bold"
        case .heavy:        fontName += "-ExtraBold"
        case .black:        fontName += "-Black"

        default:
            break
        }
        
        return UIFont(name: fontName, size: size) ?? UIFont.systemFont(ofSize: size, weight: weight)
    }
    
    class func futura(size: CGFloat, weight: UIFont.Weight, italic: Bool = false) -> UIFont {
        var fontName = "Futura"
        
        switch weight {
        case .light:        fontName += "-45Light"
        case .regular:      fontName += "-55Regular"
        case .medium:       fontName += "-65Medium"
        case .bold:         fontName += "-75Bold"
            
        default:
            break
        }
        
        return UIFont(name: fontName, size: size) ?? UIFont.systemFont(ofSize: size, weight: weight)
    }
    
    class func playfair(size: CGFloat, weight: UIFont.Weight, italic: Bool = false) -> UIFont {
        var fontName = "PlayfairDisplay"
        
        switch weight {
        case .regular:      fontName += "-Regular"
        case .medium:       fontName += "-Medium"
        case .semibold:     fontName += "-SemiBold"
        case .bold:         fontName += "-Bold"
        case .heavy:        fontName += "-ExtraBold"
        case .black:        fontName += "-Black"

        default:
            break
        }
        
        return UIFont(name: fontName, size: size) ?? UIFont.systemFont(ofSize: size, weight: weight)
    }
    
    class func sourceSans(size: CGFloat, weight: UIFont.Weight, italic: Bool = false) -> UIFont {
        var fontName = "SourceSansPro"
        
        switch weight {
        case .regular:      fontName += "-Regular"
        case .medium:       fontName += "-Medium"
        case .semibold:     fontName += "-SemiBold"
        case .bold:         fontName += "-Bold"
        case .heavy:        fontName += "-ExtraBold"
        case .black:        fontName += "-Black"

        default:
            break
        }
        
        return UIFont(name: fontName, size: size) ?? UIFont.systemFont(ofSize: size, weight: weight)
    }
}
