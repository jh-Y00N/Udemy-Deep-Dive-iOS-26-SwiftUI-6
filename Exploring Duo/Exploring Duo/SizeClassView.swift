//
//  SizeClassView.swift
//  Exploring Duo
//
//  Created by JIHYEON YOON on 12/2/26.
//

import SwiftUI

struct SizeClassView: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.verticalSizeClass) private var verticalSizeClass
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    
    //    @ScaledMetric(relativeTo: .largeTitle) private var titleFontSize = 24.0
    var textWidth: String {
        if horizontalSizeClass == .compact {
            return "Compact Width"
        } else if horizontalSizeClass == .regular {
            return "Regular Width"
        } else {
            return "Width Unavailable"
        }
    }
    var textHeight: String {
        if verticalSizeClass == .compact {
            return "Compact Height"
        } else if verticalSizeClass == .regular {
            return "Regular Height"
        } else {
            return "Height Unavailable"
        }
    }
    let titleFontSize = 24.0
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Current Size Classes")
                    .font(
                        .custom(
                            "Chalkduster",
                            size: titleFontSize,
                            relativeTo: .largeTitle
                        )
                    )
                    .multilineTextAlignment(.center)
                    .minimumScaleFactor(0.1)
//                ViewThatFits(in: .horizontal) {
//                    Text("\(textWidth) - \(textHeight)")
//                    VStack {
//                        Text(textWidth)
//                        Text(textHeight)
//                    }
//                }
                Group {
                    if dynamicTypeSize > .xLarge {
                        VStack {
                            Text(textWidth)
                            Text(textHeight)
                        }
                    } else {
                        Text("\(textWidth) - \(textHeight)")
                    }
                }
                .font(.largeTitle)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.top)
            }.padding()
        }
    }
}

#Preview {
    SizeClassView()
}
