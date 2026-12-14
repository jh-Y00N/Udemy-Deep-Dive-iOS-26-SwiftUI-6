//
//  ContentView.swift
//  Exploring Duo
//
//  Created by JIHYEON YOON on 12/1/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        if #available(anyAppleOS 27.1, *) {
//            ZStack {
                ContentViewiOS27()
//                Text("ContentViewiOS27")
//            }
        } else {
//            ZStack {
                LegacyContentView()
//                Text("LegacyContentView")
//            }
        }
    }
}

struct LegacyContentView: View {
    var body: some View {
        TabView {
            Tab("Topics", systemImage: "list.bullet") {
                NavigationTab()
            }
            Tab("Size Classes", systemImage: "square.resize") {
                SizeClassView()
            }
            Tab("grid", systemImage: "square.grid.2x2") {
                GridView()
            }
        }
    }
}

@available(iOS 27.1, *)
struct ContentViewiOS27: View {
    @State private var hinge: DeviceHinge? = nil
//    var hingeRadians: Double {
//        hinge?.angle.radians ?? 0
//    }
    var hingeDegrees: Double {
        hinge?.angle.degrees ?? 0
    }
    var opacity: Double {
        0.2 + hingeDegrees / 180 * 0.5
    }
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            TabView {
                Tab("Topics", systemImage: "list.bullet") {
                    NavigationTab()
                }
                Tab("Size Classes", systemImage: "square.resize") {
                    SizeClassView()
                }
                Tab("grid", systemImage: "square.grid.2x2") {
                    GridView()
                }
            }
            Image(.birds)
                .resizable()
                .scaledToFit()
                .containerRelativeFrame(.horizontal) { width, _ in
                    width / 8
                }
                .rotation3DEffect(hinge?.angle ?? .zero, axis: (x: 1, y: 0, z: 0))
                .opacity(opacity)
            
//            VStack(alignment: .leading) {
//                Text("Hinge: ")
//                Text("\(hingeRadians.formatted()) radians")
//                Text("\(hingeDegrees.formatted())°")
//                Text("Opacity: \(opacity.formatted())")
//                    .foregroundStyle(.blue)
//            }
//            .bold()
//            .foregroundStyle(.red)
//            .padding()
//            .background(.ultraThinMaterial)
        }
        .onHingeChange { _, newContext in
            hinge = newContext.hinge
        }
    }
}

#Preview {
    ContentView()
}
