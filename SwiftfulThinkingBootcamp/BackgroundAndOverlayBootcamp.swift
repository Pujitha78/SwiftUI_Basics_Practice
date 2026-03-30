//
//  BackgroundAndOverlayBootcamp.swift
//  SwiftfulThinkingBootcamp
//
//  Created by Nick Sarno on 1/19/21.
//

import SwiftUI

struct BackgroundAndOverlayBootcamp: View {
    //frame on text
//    var body: some View {
//        Text("Hello world")
//            .frame(width: 100, height: 100, alignment: .center)
//            .background(
//                Circle()
//                    .fill(Color.blue)
//            )
//            .frame(width: 120, height: 120, alignment: .center)
//            .background(
//                Circle()
//                    .fill(Color.red)
//            )
//    }
    
    //frame on circle
//    var body: some View {
//        Text("Hello world")
//            .background(
//                Circle()
//                    .fill(LinearGradient(
//                        gradient: Gradient(colors: [.red, .blue]),
//                        startPoint: .leading,
//                        endPoint: .trailing))
//                    .frame(width: 100, height: 100, alignment: .center)
//            )
//            .background(
//                Circle()
//                    .fill(LinearGradient(
//                        gradient: Gradient(colors: [.blue, .red]),
//                        startPoint: .leading,
//                        endPoint: .trailing))
//                    .frame(width: 120, height: 120, alignment: .center))
//    }
    
    
    //overlays: over or upon something
//    var body: some View {
//        Circle()
//            .fill(Color.pink)
//            .frame(width: 150, height: 150, alignment: .center)
//            .overlay(
//                Text("Hello world")
//                    .font(.largeTitle)
//                    .foregroundColor(.white)
//            )
//            .background(
//                Circle()
//                    .fill(Color.blue)
//                    .frame(width: 200, height: 200, alignment: .center)
//            )
//    }
    
    
//    var body: some View {
//        Rectangle()
//            .frame(width: 150, height: 150)
//            .overlay(
//                Rectangle()
//                    .fill(Color.red)
//                    .frame(width: 100, height: 100)
//                ,alignment: .topLeading)
//            .background(
//                Rectangle()
//                    .fill(Color.blue)
//                    .frame(width: 200, height: 200)
//                , alignment: .bottomTrailing
//            )
//    }
    
    var body: some View {
        Image(systemName: "heart.fill")
            .font(.system(size: 40))
            .foregroundColor(Color.white)
            .background(
                Circle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [Color(#colorLiteral(red: 0.5568627715, green: 0.3529411852, blue: 0.9686274529, alpha: 1)), Color(#colorLiteral(red: 0.3647058904, green: 0.06666667014, blue: 0.9686274529, alpha: 1))]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing)
                    )
                    .frame(width: 100, height: 100)
                    .shadow(color: Color(#colorLiteral(red: 0.3647058904, green: 0.06666667014, blue: 0.9686274529, alpha: 0.5)), radius: 10, x: 0.0, y: 10)
                    .overlay(
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 35, height: 35)
                            .overlay(
                                Text("5")
                                    .font(.headline)
                                    .foregroundColor(.white)
                            )
                            .shadow(color: Color(#colorLiteral(red: 0.3647058904, green: 0.06666667014, blue: 0.9686274529, alpha: 0.5)), radius: 10, x: 5, y: 5)
                        , alignment: .bottomTrailing)
            )
    }
}

struct BackgroundAndOverlayBootcamp_Previews: PreviewProvider {
    static var previews: some View {
        BackgroundAndOverlayBootcamp()
    }
}
