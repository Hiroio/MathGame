//
//  CustomTextField.swift
//  MathQuest
//
//  Created by Vladuslav on 20.09.2025.
//

import SwiftUI

struct CustomTextField: View {
    @Binding var text: String
        @FocusState private var isFocused: Bool
        @State private var editing = false
        
        var body: some View {
            Group {
                if editing {
                    TextField("", text: $text, onCommit: {
                        editing = false
                    })
                    .focused($isFocused)
                    .textFieldStyle(PlainTextFieldStyle())
                    .background(Color.clear)
                    .onAppear {
                        DispatchQueue.main.async {
                            isFocused = true
                        }
                    }
                } else {
                    Text(text.isEmpty ? "Tap to edit" : text)
                        .onTapGesture {
                            editing = true
                        }
                }
            }
        }
}


#Preview {
    @Previewable @State var text = "username"
    CustomTextField(text: $text)
}
