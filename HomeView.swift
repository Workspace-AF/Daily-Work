//
//  HomeView.swift
//  Daily Work
//
//  Created by Bighnaraj Panda on 11/12/24.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        ZStack {
            // Background color
            Color(red: 240/255, green: 240/255, blue: 240/255)  // Light gray
                .ignoresSafeArea()

            VStack {
                Text("Welcome to the Home Page!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.blue)
                    .padding()

                Spacer()

                // Example content
                Text("Here are your tasks for today.")
                    .font(.body)
                    .foregroundColor(.gray)
                    .padding()

                Spacer()
            }
        }
    }
}

#Preview {
    HomeView()
}
