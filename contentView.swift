//
//  LogInView.swift
//  Daily Work
//
//  Created by Bighnaraj Panda on 11/12/24.
//

import SwiftUI

struct ContentView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isLoggedIn: Bool = false
    @State private var showAlert: Bool = false
    @State private var alertMessage: String = ""

    var body: some View {
        ZStack {
            // Background color using RGB values (light yellow)
            Color(red: 26/255, green: 54/255, blue: 54/255)  // Equivalent to #E9FF97
                .ignoresSafeArea()

            VStack {
                if isLoggedIn {
                    // Show this view after successful login
                    LoggedInView()
                } else {
                    // Login Page UI
                    VStack(spacing: 20) {
                        Image(systemName: "person.circle")
                            .resizable()
                            .frame(width: 150, height: 150)
                            .foregroundColor(Color(red: 182/255, green: 234/255, blue: 218/255)) //B6EADA

                        TextField("Email", text: $email)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .keyboardType(.emailAddress)
                            .textInputAutocapitalization(.never)
                            .padding(.horizontal)
                            .font(.system(size: 21.50)) // Set custom font size for the email field

                        SecureField("Password", text: $password)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .padding(.horizontal)
                            .font(.system(size: 21.50)) // Set custom font size for the email field

                        Button(action: handleLogin) {
                            Text("Log In")
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(red: 0.0, green: 0.5, blue: 0.0)) // Dark Green
                                .cornerRadius(15)
                        }
                        .padding(.horizontal)
                    }
                    .padding()
                    .alert(isPresented: $showAlert) {
                        Alert(title: Text("Error"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
                    }
                }
            }
        }
    }

    private func handleLogin() {
        // Email validation: Must contain "@" and end with ".com" or other valid domain
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let emailPredicate = NSPredicate(format:"SELF MATCHES %@", emailRegex)
        
        // Password validation: Must be at least 8 characters, include at least 1 uppercase letter and 1 special character
        let passwordRegex = "^(?=.*[A-Z])(?=.*[!@#$&*]).{8,}$"
        let passwordPredicate = NSPredicate(format: "SELF MATCHES %@", passwordRegex)

        if email.isEmpty || password.isEmpty {
            alertMessage = "Please fill in all fields."
            showAlert = true
        } else if !emailPredicate.evaluate(with: email) {
            alertMessage = "Please enter a valid email (e.g., someone@gmail.com)."
            showAlert = true
        } else if !passwordPredicate.evaluate(with: password) {
            alertMessage = "Password must be at least 8 characters, with 1 uppercase letter and 1 special character."
            showAlert = true
        } else {
            // Simulate successful login
            isLoggedIn = true
        }
    }
}

struct LoggedInView: View {
    var body: some View {
        ZStack {
            // Background color using RGB values (dark)
            Color(red: 26/255, green: 54/255, blue: 54/255)  // Dark Background
                .ignoresSafeArea()

            VStack {
                Image(systemName: "checkmark.circle")
                    .resizable()
                    .frame(width: 150, height: 150)
                    .foregroundColor(Color(red: 210/255, green: 255/255, blue: 114/255)) //rgb(210, 255, 114)

                Text("Welcome 🤗!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.top)

                Text("You are now logged in.")
                    .font(.body)
                    .foregroundColor(.white)
                    .padding(.top, 5)
                    .font(.system(size: 20))
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
