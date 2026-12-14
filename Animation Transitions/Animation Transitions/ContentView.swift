//
//  ContentView.swift
//  Animation Transitions
//
//  Created by JIHYEON YOON on 8/8/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            Form {
                Section("Built-in Transitions") {
                    NavigationLink("Move Transition") {
                        
                    }
                    NavigationLink("Slide Transition") {
                        
                    }
                    NavigationLink("Asymmetric Transition") {
                        
                    }
                    NavigationLink("Combined Transition") {
                        
                    }
                }
                Section("Custom Transitions") {
                    
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
