//
//  ClassSuggestions.swift
//  ClassScheduler
//
//  Created by Clay Walkup on 2/17/26.
//

import SwiftUI

struct ClassSuggestions: View {
    
    @Binding var suggestions: [String]
    @Binding var name: String
    @Binding var isTextFieldFocused: Bool
    
    
 

    
    var filteredSuggestions: [String] {
        if name.isEmpty || suggestions.contains([name]) {
            return []
        } else {
            return suggestions.filter { $0.localizedCaseInsensitiveContains(name) }
        }
    }
    
    var body: some View {
        
        if !filteredSuggestions.isEmpty {
            List(filteredSuggestions, id: \.self) { suggestion in
                Button(action: {
                    name = suggestion
                    isTextFieldFocused = false // Dismiss keyboard/focus
                }){
                    HStack{
                        
                        Text(suggestion)
                        Spacer()
                        Button(action: {
                            suggestions.removeAll(where: { $0 == suggestion })
                        }){
                            Image(systemName: "xmark")
                        }
                        
                    }
                }
            }
            .listStyle(.plain)
            .padding(.horizontal)

        }
        
    }
    
}

