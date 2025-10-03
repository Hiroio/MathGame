//
//  BlitzStats.swift
//  MathQuest
//
//  Created by Vladuslav on 03.06.2025.
//

import SwiftUI

struct TimeSpend: View {
    var body: some View {
        VStack{
            Image(systemName: "clock")
                .font(.system(size: 55))
                .padding()
            Text("Час проведено")
                .font(.headline)
            
            HStack(alignment: .bottom){
                Text("2.3")
                    .font(.title)
                Text("год.")
                    .font(.headline)
            }
            .padding(25)
            .overlay(
                Ellipse()
                    .stroke(.black, lineWidth: 3)
            )
            .background(
                Ellipse().fill(AppColors.peach.opacity(0.5))
            )
            
        }
        .frame(maxWidth: 250, maxHeight: 200)
        .padding()
        .background(AppColors.olive)
        .cornerRadius(30)
    }
}

#Preview {
    TimeSpend()
}
