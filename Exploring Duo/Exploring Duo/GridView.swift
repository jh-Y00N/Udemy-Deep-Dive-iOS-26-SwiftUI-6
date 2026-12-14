//
//  GridView.swift
//  Exploring Duo
//
//  Created by JIHYEON YOON on 12/2/26.
//

import SwiftUI

struct GridView: View {
    @ScaledMetric private var minimum: CGFloat = 200
    var columns: [GridItem] {
        [
            GridItem(.adaptive(minimum: minimum), spacing: 16)
        ]
    }
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns) {
                    ForEach(Topic.examaples) { topic in
                        TopicGridCell(topic: topic)
                    }
                }.padding()
            }.scrollBounceBehavior(.basedOnSize)
            .navigationTitle("Adaptive Grid")
        }
    }
}

struct TopicGridCell: View {
    @ScaledMetric(relativeTo: .largeTitle) private var minHeight: CGFloat = 160
    let topic: Topic
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: topic.icon)
                .font(.title)
            Text(topic.title)
                .font(.title)
            Text(topic.subtitle)
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }.frame(maxWidth: .infinity, minHeight: minHeight)
            .padding()
            .background(Color.secondary.opacity(0.1))
            .clipShape(.rect(cornerRadius: 16))
    }
}

#Preview {
    GridView()
}
