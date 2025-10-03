//
//  SwiftUIView.swift
//  MathQuest
//
//  Created by Vladuslav on 03.05.2025.
//

import SwiftUI

struct MenuButton<Destination: View>: View {
    var title: String
    var icon: String
    var color: Color
    var colortext: Color
    var destination: Destination

    var body: some View {
        NavigationLink(destination: destination) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(colortext)
                    .font(.title2)
                Text(title)
                    .foregroundColor(colortext)
                    .font(Font.custom("Pixel", size: 32))
                    .padding(.leading, 5)
            }
            .frame(maxWidth: .infinity)
            .padding(25)
            .background(AppColors.plum.opacity(0.4))
            .cornerRadius(20)
            .shadow(radius: 1)
        }
        .padding(.horizontal)
    }
}


//#Preview {
////    HomeView()
//}
