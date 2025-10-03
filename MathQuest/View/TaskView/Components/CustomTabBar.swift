//
//  CustomTabBar.swift
//  TestProject0105
//
//  Created by Federico on 01/05/2022.
//

import SwiftUI

enum Tab: String, CaseIterable {
    case blitz
    case map
    case free
    
    var iconName: String{
        switch self {
        case .blitz:
            return "BlitzIcon"
        case .map:
            return "mapIcon"
        case .free:
            return "TetrisIcon"
        }
    }
    
    var tabName: String{
        switch self {
        case .blitz:
            return "Бліц"
        case .map:
            return "Карта"
        case .free:
            return "Вільний"
        }
    }
}

struct CustomTabBar: View {
    @Binding var selectedTab: Tab
    private var fillImage: String {
        selectedTab.rawValue + ".fill"
    }
    private var tabColor: Color {
        switch selectedTab {
        case .blitz:
            return AppColors.peach
        case .map:
            return AppColors.peach
        case .free:
            return AppColors.peach
        }
    }

    
    
    var body: some View {
        VStack {
            HStack(spacing: 45) {
                ForEach(Tab.allCases, id: \.rawValue) { tab in
                    Image("\(tab.iconName)")
                        .resizable()
                        .frame(width: 60, height: 60)
                        .foregroundColor(tab == selectedTab ? tabColor : .gray)
                        .onTapGesture {
                            withAnimation(.easeInOut(duration: 0.1)) {
                                selectedTab = tab
                            }
                        }
                        .background(
                            Image("BackIcon")
                                .resizable()
                                .frame(width: 120, height: 110)
                                .shadow(radius: 0, x: 5, y: 5)
                                
                        )
                        .scaleEffect(tab == selectedTab ? 1.25 : 1.0)
                }
            }
            .frame(width: .infinity, height: 70)
            .padding(.bottom, 20)
        }
    }
}

struct CustomTabBar_Previews: PreviewProvider {
    static var previews: some View {
        CustomTabBar(selectedTab: .constant(.blitz))
    }
}
