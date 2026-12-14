//
//  Topic.swift
//  Exploring Duo
//
//  Created by JIHYEON YOON on 12/1/26.
//

import Foundation

struct Topic: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let subtitle: String
    let icon: String
    
    static let examaples = [
        Topic(title: "SwiftUI", subtitle: "Build user interfaces", icon: "swift"),
        Topic(title: "Swift", subtitle: "Modern programming", icon: "swiftdata"),
        Topic(title: "Concurrency", subtitle: "Async and parallel code", icon: "arrow.triangle.2.circlepath"),
        Topic(title: "SwiftData", subtitle: "Store your app's data", icon: "cylinder"),
        Topic(title: "App Intents", subtitle: "Connect with the system", icon: "wand.and.stars"),
        Topic(title: "Widgets", subtitle: "Small pieces of your app", icon: "rectangle.on.rectangle")
    ]
}
