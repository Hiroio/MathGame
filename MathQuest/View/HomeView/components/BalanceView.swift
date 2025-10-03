//
//  BalanceView.swift
//  MathQuest
//
//  Created by Vladuslav on 09.09.2025.
//

import SwiftUI
import CoreData

struct BalanceView: View {
    @FetchRequest(
        entity: UserProfile.entity(),
        sortDescriptors: [],
        animation: .default
    ) private var profiles: FetchedResults<UserProfile>
    
    var body: some View {
        HStack(spacing: 8) {
            Text("\(currentBalance)")
                .font(.custom("Press Start 2P", size: 18))
                .foregroundColor(.white)
            Image("Coin")
                .scaledToFit()
        }
        .padding()
        .frame(height: 40)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.black.opacity(0.6))
        )
    }
    
    private var currentBalance: Int32 {
        profiles.first?.balance ?? 0
    }
}

#Preview {
    BalanceView()
}
