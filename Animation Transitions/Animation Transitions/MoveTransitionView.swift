//
//  MoveTransitionView.swift
//  Animation Transitions
//
//  Created by JIHYEON YOON on 8/9/26.
//

import SwiftUI

struct MoveTransitionView: View {
    @State private var show = false
    var body: some View {
        ZStack {
            BackgroundView()
            VStack {
                if show {
                    RoundedRectangle(cornerRadius: 25)
                        .fill(.pink.gradient)
                        .frame(width: 200, height: 200)
                }
                Button(show ? "Hide" : "Show") {
                    show.toggle()
                }
            }
        }
    }
}

#Preview {
    MoveTransitionView()
}
