//
//  MenuButton.swift
//  MathQuest
//
//  Created by Vladuslav on 06.08.2025.
//

import SwiftUI

struct MenueButton<Destination: View>: View {
    let imgName: String
    let destination: Destination
    var body: some View {
        NavigationLink(destination: destination){
            Image("\(imgName)")
                .resizable()
                .scaledToFit()
        }
        .frame(width: 125, height: 130)
        .shadow(color: .black.opacity(0.4), radius: 0, x: 5, y: 9)

        
    }
}


