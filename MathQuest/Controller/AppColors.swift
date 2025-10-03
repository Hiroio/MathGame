//
//  AppColors.swift
//  MathQuest
//
//  Created by Vladuslav on 29.04.2025.
//

import SwiftUI

struct AppColors {
    static let orange = Color(hex: "#FED7A5")
    static let coffee = Color(hex: "#9E6752")
    static let peach = Color(hex: "#FED7A5")
    static let cocoa = Color(hex: "#9E6752")
    static let plum = Color(hex: "#534145")
    static let night = Color(hex: "#20212B")
    static let olive = Color(hex: "#73766A")
    static let plumtab = Color(hex: "#4b3a3e")
    static let level = Color(hex: "#eacb80")
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        let scanner = Scanner(string: hex)

        if hex.hasPrefix("#") {
            scanner.currentIndex = hex.index(after: hex.startIndex)
        }

        var color: UInt64 = 0
        scanner.scanHexInt64(&color)

        let r = Double((color & 0xFF0000) >> 16) / 255.0
        let g = Double((color & 0x00FF00) >> 8) / 255.0
        let b = Double(color & 0x0000FF) / 255.0

        self.init(red: r, green: g, blue: b)
    }
}
