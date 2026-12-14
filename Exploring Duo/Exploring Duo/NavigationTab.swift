//
//  NavigationTab.swift
//  Exploring Duo
//
//  Created by JIHYEON YOON on 12/2/26.
//

import SwiftUI

struct NavigationTab: View {
    @State private var selectedTopic: Topic?
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    
    var welcomeMessage: String {
        if dynamicTypeSize <= .xxLarge {
            return "This app is your playground for discovering modern SwiftUI interfaces can adapt to different devices, screen sizes, orientations, and accessibility settings."
        } else if dynamicTypeSize <= .accessibility3 {
            return "Explore SwiftUI, adaptive layouts, accessibility, and more."
        } else {
            return "Explore adaptive layouts."
        }
    }
    
    var body: some View {
        VStack {
//            Text(welcomeMessage)
//                .font(.title)
//                .fontWeight(.semibold)
//                .padding()
//                .frame(maxWidth: .infinity, alignment: .leading)
//                .background(Color.red.opacity(0.3))
            NavigationSplitView {
                List(Topic.examaples, selection: $selectedTopic) { topic in
                    NavigationLink(value: topic) {
                        if dynamicTypeSize >= .accessibility4 {
                            Text(topic.title)
                                .font(dynamicTypeSize >= .xxLarge ? .caption : .body)
                        } else {
                            Label(topic.title, systemImage: topic.icon)
                                .font(
                                    dynamicTypeSize >= .xxLarge ? .caption : .title3
                                )
                        }
                    }
                }
            } detail: {
                if let selectedTopic {
                    TopicDetailView(topic: selectedTopic)
                } else {
                    ContentUnavailableView(
                        "Select a topic",
                        systemImage: "sidebar.left",
                        description: Text("Choose a topic from the list.")
                    )
                }
            }
        }
    }
}

#Preview {
    NavigationTab()
}
