//
//  SwiftUIView.swift
//  MathQuest
//
//  Created by Vladuslav on 11.09.2025.
//

import SwiftUI

struct BalanceOverlay: ViewModifier {
    var enabled: Bool
    
    func body(content: Content) -> some View {
        content
            .overlay(alignment: .topTrailing) {
                if enabled {
                    BalanceView()
                }
            }
    }
}

extension View {
    func withBalance(_ enabled: Bool = true) -> some View {
        self.modifier(BalanceOverlay(enabled: enabled))
    }
}
