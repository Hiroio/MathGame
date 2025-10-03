//
//  SpriteView.swift
//  MathQuest
//
//  Created by Vladuslav on 24.09.2025.
//

import SwiftUI

struct SpriteView: View {
    let baseName: String
    @Binding var animation: CharacterAnimation
    
    @State private var currentFrame = 1
    @State private var timer: Timer?
    
    var body: some View {
        Image("\(baseName)\(suffix)_ \(currentFrame)")
            .resizable()
            .frame(width: 200, height: 200)
            .onChange(of: animation) { _, newValue in
                startAnimation(newValue)
            }
            .onAppear {
                startAnimation(animation)
            }
            .onDisappear {
                timer?.invalidate()
            }
    }
    
    // суфікс залежно від анімації
    private var suffix: String {
        switch animation {
        case .idle: return "I"
        case .punch: return "P"
        case .takeHit: return "T"
        case .dead: return "D"
        }
    }
    
    private func startAnimation(_ anim: CharacterAnimation) {
        timer?.invalidate()
        currentFrame = 1
        
        // idle — нескінченний цикл
        if anim == .idle {
            timer = Timer.scheduledTimer(withTimeInterval: 0.25, repeats: true) { _ in
                currentFrame = (currentFrame % anim.frameCount) + 1
            }
            return
        }
        
        // інші — одноразові
        let frameTime = anim.duration / Double(anim.frameCount)
        var frame = 1
        timer = Timer.scheduledTimer(withTimeInterval: frameTime, repeats: true) { t in
            currentFrame = frame
            frame += 1
            if frame >= anim.frameCount {
                t.invalidate()
                if anim != .dead{
                    animation = .idle // повертаємось до idle
                }
            }
        }
    }
}


#Preview {
    FightingMenu()
}
