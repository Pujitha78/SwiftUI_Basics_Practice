//
//  AlertPracticeBootCamp.swift
//  SwiftfulThinkingBootcamp
//
//  Created by Pujitha Kadiyala on 1/31/26.
//

import SwiftUI

struct AlertPracticeBootCamp: View {
    
    @State var showAlert: Bool = false
    @State var alertType: AlertType = .success
    @State var alertTitle: String = ""
    @State var alertMessage: String = ""
    @State var backgroundColor: Color = Color.yellow
    
    enum AlertType: CaseIterable {
        case success
        case error
        case warning
        
        var title: String {
            switch self {
            case .success: return "Show success alert!"
            case .error: return "Show error alert"
            case .warning: return "Show warning alert"
            }
        }
        
        var buttonColor: Color {
            switch self {
            case .success: return .green
            case .error: return .red
            case .warning: return .yellow
            }
        }
    }
   //Alert-1
//    var body: some View {
//        Button("Click here") {
//            showAlert.toggle()
//        }
//        .alert(isPresented: $showAlert, content: {
//            Alert(title: Text("There is an error"),
//                  message: Text("This is an alert"),
//                  dismissButton: .cancel())
//        })
//    }
    
    //Alert-2
//    var body: some View {
//        Button("Click here") {
//            showAlert.toggle()
//        }
//        .alert(isPresented: $showAlert, content: {
//            Alert(title: Text("There is an error"),
//                  message: Text("This is an alert"),
//                  primaryButton: .destructive(Text("OK")),
//                  secondaryButton: .cancel())
////            Alert(title: Text("There is an error"))
//        })
//    }
    
    //Alert-3
//    var body: some View {
//        Button("Alert") {
//            showAlert.toggle()
//        }
//        .alert("Title", isPresented: $showAlert) {
//            Button("OK", role: .cancel) {}
//        } message: {
//            Text("This is the alert")
//        }
//    }
    
    //Alert-4
//    var body: some View {
//        Button("Alert") {
//            showAlert.toggle()
//        }
//        .alert("Delete files", isPresented: $showAlert) {
//            Button("Delete", role: .destructive) {}
//            Button("Cancel", role: .cancel) {}
//        } message: {
//            Text("This is the alert")
//        }
//    }
    
    //Alert-5
//    var body: some View {
//        ZStack {
//            backgroundColor.edgesIgnoringSafeArea(.all)
//            Button("Alert") {
//                showAlert.toggle()
//            }
//            .font(.largeTitle)
//            .foregroundColor(.white)
//            .padding()
//            .background(Color.black.cornerRadius(20))
//            .alert(Text("Alert"), isPresented: $showAlert) {
//                Button(role: .cancel) {
//                    backgroundColor = .yellow
//                } label: {
//                    Text("Cancel")
//                }
//                
//                Button(role: .destructive) {
//                    backgroundColor = .red
//                } label: {
//                    Text("Finish")
//                }
//            } message: {
//                Text("Change background color")
//            }
//        }
//    }
    
    //Customizing alerts, buttons:
//    var body: some View {
//        ZStack {
//            backgroundColor.edgesIgnoringSafeArea(.all)
//            VStack {
//                Button("Button 1") {
//                    alertTitle = "Error uploading video"
//                    alertMessage = "The video could not be allowed"
//                    showAlert.toggle()
//                }
//                .font(.largeTitle)
//                .foregroundColor(.white)
//                .padding()
//                .background(Color.black.cornerRadius(20))
//                
//                Button("Button 2") {
//                    alertTitle = "Successfully uploading video"
//                    alertMessage = "The video is public"
//                    showAlert.toggle()
//                }
//                .font(.largeTitle)
//                .foregroundColor(.white)
//                .padding()
//                .background(Color.black.cornerRadius(20))
//                
//                .alert(Text(alertTitle), isPresented: $showAlert) {
//                    Button("Cancel", role: .destructive) {}
//                    Button("OK", role: .cancel) {}
//                } message: {
//                    Text(alertMessage)
//                }
//            }
//        }
//    }
    
    //in a separate function:
//    var body: some View {
//        ZStack {
//            Button("Alert") {
//                showAlert = true
//            }
//        }
//        .alert(isPresented: $showAlert) {
//            buildAlert()
//        }
//    }
//    
//    func buildAlert() -> Alert {
//        return Alert(
//            title: Text("Hello"),
//            message: Text("This alert is created by a separate function"),
//            dismissButton: .default(Text("Ok"))
//        )
//    }
    
    var body: some View {
        ZStack {
            VStack(spacing: 20) {
                ForEach(AlertType.allCases, id: \.self) { type in
                    alertButton(for: type)
                }
            }
        }
        .padding()
        .alert(isPresented: $showAlert) {
            buildAlert(for: alertType)
        }
    }

    @ViewBuilder
    func alertButton(for type: AlertType) -> some View {
        Button(type.title) {
            alertType = type
            showAlert = true
        }
        .padding()
        .background(type.buttonColor)
        .foregroundColor(.white)
        .cornerRadius (10)
    }

    func buildAlert(for alertType: AlertType) -> Alert {
        switch alertType {
        case .error:
            return Alert(
                title: Text("Error"),
                message: Text("Something went wrong"),
                dismissButton: .default (Text("OK")))
            
        case.success:
            return Alert(
                title: Text("Success"),
                message: Text("Operation successful"),
                dismissButton: .default (Text("OK")))
            
        case.warning:
            return Alert(
                title: Text("Warning"),
                message: Text("Something is not right"),
                dismissButton: .default(Text("OK")))
        }
    }
}

#Preview {
    AlertPracticeBootCamp()
}
