//
//  TopicDetailView.swift
//  Exploring Duo
//
//  Created by JIHYEON YOON on 12/2/26.
//

import SwiftUI

struct TopicDetailView: View {
    let topic: Topic
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: topic.icon)
                .font(.system(size: 60))
                .foregroundStyle(.blue)
            Text(topic.title)
                .font(.largeTitle)
                .bold()
            Text(topic.subtitle)
                .font(.title3)
                .foregroundStyle(.secondary)
            Text("This is the detail view for \(topic.title)")
                .foregroundStyle(.secondary)
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding()
            .multilineTextAlignment(.center)
            .navigationTitle(topic.title)
//            .background(Color.blue.opacity(0.5))
//            .containerRelativeFrame(.horizontal) { width, _ in
//                min(width * 0.8, 600)
//            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        print("favorite")
                    } label: {
                        Image(systemName: "star")
                    }

                }
            }
    }
}

#Preview {
    NavigationStack {
        TopicDetailView(topic: Topic.examaples[0])
    }
}
