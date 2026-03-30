//
//  ScrollViewBootcamp.swift
//  SwiftfulThinkingBootcamp
//
//  Created by Nick Sarno on 1/20/21.
//

import SwiftUI

struct ScrollViewBootcamp: View {
    
//    var body: some View {
//        ScrollView {
//            VStack(spacing: 20) {
//                ForEach(0..<50) { index in
//                    Rectangle()
//                        .fill(Color.blue)
//                        .frame(height: 300)
//                }
//            }
//        }
//    }
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false, content: {
            HStack(spacing: 20) {
                ForEach(0..<50) { index in
                    Rectangle()
                        .fill(Color.blue)
                        .frame(width: 300, height: 300)
                }
            }
        })
    }
    
//    var body: some View {
//        ScrollView {
//            LazyVStack {
//                ForEach(0..<100) { index in
//                    ScrollView(.horizontal, showsIndicators: false, content: {
//                        LazyHStack {
//                            ForEach(0..<20) { index in
//                                RoundedRectangle(cornerRadius: 25.0)
//                                    .fill(Color.white)
//                                    .frame(width: 200, height: 150)
//                                    .shadow(radius: 10)
//                                    .padding()
//                            }
//                        }
//                    })
//                }
//            }
//        }
//    }
}

struct ScrollViewBootcamp_Previews: PreviewProvider {
    static var previews: some View {
        ScrollViewBootcamp()
    }
}
