//
//  AccountStats.swift
//  MathQuest
//
//  Created by Vladuslav on 03.06.2025.
//

import SwiftUI

struct BlitzStats: View {
    let stats: [String] = ["Ігор розпочато", "Прикладів розвʼязано:", "Помилок допущено:", "Рекорда Кількість:"]
    let time: [Int] = [3, 12, 4, 7]
    var body: some View {
        HStack{
            VStack(alignment: .leading, spacing: 0){
                HStack{
                    Text("Бліц Режим")
                    Spacer()
                    Image(systemName: "bolt.fill")
                }
                .font(.title.bold())
                .padding()
                .background(AppColors.cocoa.opacity(0.8))
                .background(AppColors.peach.opacity(0.5))
                
                
                VStack(spacing: 0){
                    ForEach(0..<4, id: \.self){ stat in
                        HStack{
                            Text(stats[stat])
                            Spacer()
                            Text("\(time[stat])")
                        }
                        .padding()
                        .background(stat % 2 == 1 ? AppColors.cocoa.opacity(0.4) : Color.clear)
                    }
                }
                .font(.title2)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: 310)
        .background(AppColors.peach.opacity(0.5))
        .background(AppColors.cocoa.opacity(0.5))
        .cornerRadius(30)
        .padding()
        
    }
}

#Preview {
    BlitzStats()
}
