//
//  AppFont.swift
//  NYC high schools
//
//  Created by Manoj Reddy on 07/09/25.
//

import Foundation
import SwiftUI

extension Font {
    static func robotoRegular(size: CGFloat = 16) -> Font {
        .custom("Roboto-Regular", size: size)
    }
    
    static func robotoBold(size: CGFloat = 18) -> Font {
        .custom("Roboto-Bold", size: size)
    }
    
    static func robotoMedium(size: CGFloat = 16) -> Font {
        .custom("Roboto-Medium", size: size)
    }
}
