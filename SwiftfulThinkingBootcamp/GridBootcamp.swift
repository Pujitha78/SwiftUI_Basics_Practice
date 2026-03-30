//
//  GridBootcamp.swift
//  SwiftfulThinkingBootcamp
//
//  Created by Nick Sarno on 1/20/21.
//

import SwiftUI

//struct GridBootcamp: View {
//    var body: some View {
//        //grids are lazy bydeafult, beacause thousand of items are created when are in use or when are in display
//        
//        let columns: [GridItem] = [
//            GridItem(.fixed(50), spacing: nil, alignment: nil),
//            GridItem(.fixed(75), spacing: nil, alignment: nil),
//            GridItem(.fixed(100), spacing: nil, alignment: nil),
//            GridItem(.fixed(75), spacing: nil, alignment: nil),
//            GridItem(.fixed(50), spacing: nil, alignment: nil)
//            ]
//        LazyVGrid(columns: columns) {
//            ForEach(0..<50) { index in
//                Rectangle()
//                    .frame(height: 50)
//            }
//        }
//        .padding()
//    }
    
    
//    var body: some View {
//        //resizes according to the screen
//        let columns: [GridItem] = [
//            GridItem(.flexible(), spacing: nil, alignment: nil),
//            GridItem(.flexible(), spacing: nil, alignment: nil),
//            GridItem(.flexible(), spacing: nil, alignment: nil),
//            GridItem(.flexible(), spacing: nil, alignment: nil),
//            GridItem(.flexible(), spacing: nil, alignment: nil),
//            GridItem(.flexible(), spacing: nil, alignment: nil)
//            ]
//        LazyVGrid(columns: columns) {
//            ForEach(0..<50) { index in
//                Rectangle()
//                    .frame(height: 50)
//            }
//        }
//        .padding()
//    }
//}

struct GridBootcamp: View {
    let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 6, alignment: nil),
        GridItem(.flexible(), spacing: 6, alignment: nil),
        GridItem(.flexible(), spacing: 6, alignment: nil),
    ]
    
    var body: some View {
        ScrollView {
            
            Rectangle()
                .fill(Color.orange)
                .frame(height: 400)
            
            LazyVGrid(
                columns: columns,
                alignment: .center,
                spacing: 6,
                pinnedViews: [.sectionHeaders],
                content: {
                    Section(header:
                                Text("Section 1")
                                .foregroundColor(.white)
                                .font(.title)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.blue)
                                .padding()
                    ) {
                        ForEach(0..<20) { index in
                            Rectangle()
                                .frame(height: 150)
                        }
                    }
                    
                    Section(header:
                                Text("Section 2")
                                .foregroundColor(.white)
                                .font(.title)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.red)
                                .padding()
                    ) {
                        ForEach(0..<20) { index in
                            Rectangle()
                                .fill(Color.green)
                                .frame(height: 150)
                        }
                    }
                    
            })
        }
    }
}

struct GridBootcamp_Previews: PreviewProvider {
    static var previews: some View {
        GridBootcamp()
    }
}
