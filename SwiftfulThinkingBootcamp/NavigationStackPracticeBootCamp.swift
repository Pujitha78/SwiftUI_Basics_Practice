import SwiftUI

struct NavigationStackPracticeBootCamp: View {
    //    var body: some View {
    //        // only load the screen when we go to the screen
    //        NavigationView {
    //            ScrollView {
    //                VStack(spacing: 40) {
    //                    ForEach(0..<10) { x in
    //                        NavigationLink(destination: {
    //                            MyScreen(value: x)
    //                        }, label: {
    //                            Text("Click me \(x)")
    //                        })
    //                    }
    //                    .navigationTitle("Navigation")
    //                }
    //            }
    //        }
    //    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 40) {
                    ForEach(0..<10) { x in
                        NavigationLink(value: x, label: {
                            Text("Click me: \(x)")
                        })
                    }
                }
            }
            .navigationTitle("Navigation")
            .navigationDestination(for: Int.self, destination: { value in
                MyScreen(value: value)
            })
        }
    }
}

struct MyScreen: View {
    let value: Int
    init(value: Int) {
        self.value = value
        print("INIT Screen = \(value)")
    }
    var body: some View {
        Text("Screen \(value)")
    }
}

#Preview {
    NavigationStackPracticeBootCamp()
}
