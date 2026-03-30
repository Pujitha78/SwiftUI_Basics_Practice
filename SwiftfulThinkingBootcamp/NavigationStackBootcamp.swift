//
//  NavigationStackBootcamp.swift
//  SwiftfulThinkingBootcamp
//
//  Created by Nick Sarno on 5/16/23.
//

import SwiftUI

//struct NavigationStackBootcamp: View {
//    
//    let fruits = ["Apple", "Orange", "Banana"]
//    
//    @State private var stackPath = NavigationPath()
//    
//    var body: some View {
//        NavigationStack(path: $stackPath) {
//            ScrollView {
//                VStack(spacing: 40) {
//                    
//                    Button("Super segue!") {
//                        stackPath.append("Coconut")
//                        stackPath.append("Watermelon")
//                        stackPath.append("Mango")
//                    }
//                    
//                    ForEach(fruits, id: \.self) { fruit in
//                        NavigationLink(value: fruit) {
//                            Text(fruit)
//                        }
//                    }
//                    
//                    ForEach(0..<10) { x in
//                        NavigationLink(value: x) {
//                            Text("Click me: \(x)")
//                        }
//                    }
//                }
//            }
//            .navigationTitle("Nav Bootcamp")
//            .navigationDestination(for: Int.self) { value in
//                MySecondScreen(value: value)
//            }
//            .navigationDestination(for: String.self) { value in
//                Text("ANOTHER SCREEN: \(value)")
//            }
//        }
//    }
//}
//
struct MySecondScreen: View {
    
    let value: Int
    
    init(value: Int) {
        self.value = value
        print("INIT SCREEN: \(value)")
    }
    
    var body: some View {
        Text("Screen \(value)")
    }

}


struct NavigationStackBootcamp: View {

    let fruits = ["Apple", "Orange", "Banana"]

    @State private var stackPath: [Route] = []

    var body: some View {
        NavigationStack(path: $stackPath) {
            ScrollView {
                VStack(spacing: 40) {

                    Button("Super segue!") {
                        stackPath.append(.fruit("Coconut"))
                        stackPath.append(.fruit("Watermelon"))
                        stackPath.append(.fruit("Mango"))
                    }

                    ForEach(fruits, id: \.self) { fruit in
                        NavigationLink(value: Route.fruit(fruit)) {
                            Text(fruit)
                        }
                    }

                    ForEach(0..<10, id: \.self) { x in
                        NavigationLink(value: Route.number(x)) {
                            Text("Click me: \(x)")
                        }
                    }
                }
            }
            .navigationTitle("Nav Bootcamp")
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .fruit(let name):
                    Text("ANOTHER SCREEN: \(name)")
                case .number(let value):
                    MySecondScreen(value: value)
                }
            }
        }
    }
}

// MARK: - Route Enum
enum Route: Hashable {
    case fruit(String)
    case number(Int)
}


struct NavigationStackBootcamp_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStackBootcamp()
    }
}
