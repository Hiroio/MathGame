//
//  ContentView.swift
//  TestProject0105
//
//  Created by Federico on 01/05/2022.
//

import SwiftUI



struct TasksView: View {
    @State private var tabSelected: Tab = .blitz
    @Environment(\.dismiss) var dismiss
    let backList: [String: String] = ["Map": "backgroundMap", "Duel": "WaterType", "Tetris": "tetrisBack"]
    init() {
        UITabBar.appearance().isHidden = true
    }
    let destinationList: [String: AnyView] = ["Map": AnyView(MapModeView()), "Duel": AnyView(FightingMenu()), "Tetris": AnyView(Tetris())]
    
    var body: some View {
        ZStack {
            Image("PlankBack")
                .resizable(resizingMode: .tile)
                .ignoresSafeArea()
            VStack{
                Text("Choose GameMode")
                    .foregroundStyle(.white)
                    .font(.custom("Press Start 2P", size: 22))
                    .padding()
                ForEach(Array(backList.keys), id: \.self){i in
                    NavigationLink(destination: destinationList[i]){
                        ZStack{
                            Image(backList[i] ?? "")
                                .resizable()
                                .scaledToFill()
                                .frame(width: .infinity, height: 200)
                                .clipped()
                                .cornerRadius(30)
                                .padding()
                            
                            Color.black.opacity(0.2)
                                .cornerRadius(30)
                                .padding(10)
                            
                            
                            Text(i)
                                .font(.custom("Press Start 2P", size: 42))
                                .foregroundStyle(.white)
                                .shadow(radius: 0, x: 10, y: 5)
                        }
                        .background(.green.mix(with: .black, by: 0.34))
                        .cornerRadius(40)
                    }
                }
            }
            .padding()
//            VStack {
//                TabView(selection: $tabSelected) {
//                    BlitzModeView()
//                        .tag(Tab.blitz)
//                    MapModeView(onStartLevel: {})
//                        .tag(Tab.map)
//                    TetrisPreMenu()
//                        .tag(Tab.free)
//                    
//                }
//            }
//            VStack{
//                Spacer()
//                CustomTabBar(selectedTab: $tabSelected)
//            }
        }
                .navigationBarBackButtonHidden(true)
                .toolbar{
                    ToolbarItem(placement: .topBarLeading){
                        Text("<")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundStyle(AppColors.plum)
                            .onTapGesture{dismiss()}
                    }
                }
        
    }
}
    
    
    
    struct ContentView_Previews: PreviewProvider {
        static var previews: some View {
            TasksView()
                .previewInterfaceOrientation(.portrait)
        }
    }

