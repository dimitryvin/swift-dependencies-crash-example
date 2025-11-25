//
//  ContentView.swift
//  TestDependencyCrash
//
//  Created by Dimitry Vinogradov on 11/25/25.
//

import SwiftUI
import Dependencies
import APIClientPackage

struct ContentView: View {
    @Dependency(\.apiClient) var apiClient
    @State private var userName: String = "Not loaded"
    @State private var isLoading = false

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)

            Text("Tap the button to trigger crash")
                .font(.headline)
            
            Button("Fetch User (This Will NOT Crash!)") {
                Task {
                    isLoading = true
                    do {
                        let user = try await apiClient.fetchUser(123)
                        userName = user.name
                    } catch {
                        userName = "Error: \(error)"
                    }
                    isLoading = false
                }
            }
            .buttonStyle(.borderedProminent)

            Button("Fetch User (This Will Crash!)") {
                Task {
                    isLoading = true
                    do {
                        let user = try await apiClient.fetchUser(userID: 123)
                        userName = user.name
                    } catch {
                        userName = "Error: \(error)"
                    }
                    isLoading = false
                }
            }
            .buttonStyle(.borderedProminent)

            if isLoading {
                ProgressView()
            }

            Text("User: \(userName)")
                .padding()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
