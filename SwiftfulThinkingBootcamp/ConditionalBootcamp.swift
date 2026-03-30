//
//  ConditionalBootcamp.swift
//  SwiftfulThinkingBootcamp
//
//  Created by Nick Sarno on 1/22/21.
//

import SwiftUI

struct ConditionalBootcamp: View {
    
    @State var showCircle: Bool = false
    @State var showRectangle: Bool = false
    @State var isLoading: Bool = false
    @State var isStartingState: Bool = false
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                Button("IS LOADING: \(isLoading.description)") {
                    isLoading.toggle()
                }
                
                if isLoading {
                    ProgressView()
                } else {
                    contentLayer
                }
                ternaryLayer
            }
        }
        .padding(.top, 20)
        .padding(.bottom, 20)
    }
    
    var ternaryLayer: some View {
        VStack {
            Button("Button: \(isStartingState.description)") {
                isStartingState.toggle()
            }
            
            RoundedRectangle(cornerRadius: 25)
                .fill(isStartingState ? Color.red : Color.blue)
                .frame(width: isStartingState ? 200 : 50,
                       height: isStartingState ? 400 : 50)
            
            
        }
    }
    
    var contentLayer: some View {
        VStack(spacing: 20) {
        Button("Circle Button: \(showCircle.description)") {
                showCircle.toggle()
            }
            Button("Rectangle Button: \(showRectangle.description)") {
                showRectangle.toggle()
            }

            if showCircle {
                Circle()
                    .frame(width: 100, height: 100)
            }

            if showRectangle {
                Rectangle()
                    .frame(width: 100, height: 100)
            }

            if showCircle && showRectangle {
                RoundedRectangle(cornerRadius: 25.0)
                    .frame(width: 200, height: 100)
            }
            
            Spacer()
        }
    }
}

struct ConditionalBootcamp_Previews: PreviewProvider {
    static var previews: some View {
        ConditionalBootcamp()
    }
}
