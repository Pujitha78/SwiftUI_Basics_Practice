//
//  PickerPracticeBootCamp.swift
//  SwiftfulThinkingBootcamp
//
//  Created by Pujitha Kadiyala on 1/31/26.
//

import SwiftUI

struct PickerPracticeBootCamp: View {
    
    @State private var selected: String = "Apple"
    let items = ["Apple", "Mango", "Banana"]
    @State private var selectedItem: String?
    enum Status: String, CaseIterable {
        case active
        case inactive
        case pending
    }
    @State private var status: Status = .active
    @State private var selection: String = "Most Recent"
    let filter: [String] = ["Most Recent", "Oldest", "Most Viewed", "Most Liked"]
    
//    var body: some View {
//        Picker("Select Fruit", selection: $selected) {
//            Text("Apple").tag("Apple")
//            Text("Mango").tag("Mango")
//            Text("Banana").tag("Banana")
//        }
//    }
    
//    var body: some View {
//        VStack {
//            Text("Select: \(selected)")
//            Picker(selection: $selected, label: Text("Choose Fruit")) { Text("Apple").tag("Apple")
//                Text("Mango").tag("Mango")
//                Text("Banana").tag("Banana")
//            }
//            .pickerStyle(.menu)
//        }
//        .padding()
//    }


//    Wheel picker
//
//    var body: some View {
//        Picker("Select", selection: $selected) {
//            ForEach(items, id: \.self) { item in
//                Text(item)
//            }
//        }
//        .pickerStyle(WheelPickerStyle())
//        .frame(height: 150)
//    }
    
//
//    label is displayed if the picker is inside the Form
//        var body: some View {
//            Form {
//                Picker("Select", selection: $selected) {
//                    ForEach(items, id: \.self) { item in
//                        Text(item)
//                    }
//                }
//            }
//        }
//

//        or using custom label we can get the label
//        var body: some View {
//            HStack {
//                Text("Choose Fruit")
//                Spacer()
//                Picker("", selection: $selected) {
//                    ForEach(items, id: \.self) { item in
//                        Text(item)
//                    }
//                }
//                .pickerStyle(.menu)
//            }
//            .padding()
//        }

    
//        Segmented picker
//        var body: some View {
//            Picker("Filter", selection: $selected) {
//                Text("All").tag(0)
//                Text("Favorites").tag(1)
//            }
//            .pickerStyle(.segmented)
//            .frame(width: 200)
//        }
//
//        Menu picker:
//
//        var body: some View {
//            Picker("Options", selection: $selected) { Text("Low").tag("Low") Text("Medium").tag("Medium") Text("High").tag("High")
//            }
//            .pickerStyle(.menu) frame(width: 200)
//        }
//
//
//        using enum
        var body: some View {
            Picker("Status", selection: $status) {
                ForEach(Status.allCases, id: \.self) { status in Text(status.rawValue.capitalized).tag(status)
                }
            }
        }
//
//
//        var body: some View {
//            Picker(selection: $selected, label: HStack { Image(systemName: "sun.max")
//                Text("Choose")
//            }) {
//                Text("Morning").tag("morning")
//                Text("Evening").tag("evening")
//            }
//        }
//
//        var body: some View {
//            VStack {
//                HStack{
//                    Text("Selected Fruit: ")
//                    Text(selectedItem ?? "Apple")
//                }
//                List {
//                    Picker(selection: $selectedItem) {
//                        ForEach(items, id: \.self) { options in
//                            Text(options)
//                                .tag(options)
//                        }
//                    }label: {
//                        Text("Fruit")
//                    }
//                    .pickerStyle(.inline)
//                }
//            }
//        }
//
//        var body: some View {
//            VStack {
//                HStack{
//                    Text("Selected Age: ")
//                    Text(selectedItem ?? "0")
//                }
//                List{
//                    Picker(selection: $selectedItem) {
//                        ForEach(20..<40) { id in
//                            Text("\(id)")
//                                .font(.headline)
//                                .tag("\(id)")
//                        }
//                    } label: {
//                        Text("Age")
//                    }
//                }
//            }
//        }
//
//
//        var body: some View {
//            VStack {
//                HStack {
//                    Text("Filter:")
//                    Text(selection)
//                }
//                .font(.headline)
//                .foregroundColor(.white)
//                .padding()
//                .background(Color.blue.cornerRadius (10))
//                .shadow(color: Color.blue.opacity(0.2), radius: 10, x: 0, y: 10)
//                Picker("", selection: $selection) {
//                    ForEach(filter, id: \.self) { item in
//                        Text(item).tag(item)
//                    }
//
//                }
//            }
//
//        }
}

#Preview {
    PickerPracticeBootCamp()
}
