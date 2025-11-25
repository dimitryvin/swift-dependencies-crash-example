//
//  APIClient.swift
//  APIClientPackage
//
//  Created by Dimitry Vinogradov on 11/25/25.
//

import Dependencies
import DependenciesMacros
import Foundation

@DependencyClient
public struct APIClient: Sendable {
    public var fetchUser: @Sendable (_ userID: Int) async throws -> User
    public var fetchPosts: @Sendable () async throws -> [Post]
    public var submitComment: @Sendable (_ comment: String) async throws -> Void
}

public struct User: Codable, Sendable {
    public let id: Int
    public let name: String
    public let email: String

    public init(id: Int, name: String, email: String) {
        self.id = id
        self.name = name
        self.email = email
    }
}

public struct Post: Codable, Sendable {
    public let id: Int
    public let title: String
    public let body: String

    public init(id: Int, title: String, body: String) {
        self.id = id
        self.title = title
        self.body = body
    }
}

extension APIClient: DependencyKey {
    public static let liveValue = APIClient(
        fetchUser: { id in
            // Real implementation would make network call
            User(id: id, name: "John Doe", email: "john@example.com")
        },
        fetchPosts: {
            // Real implementation would make network call
            []
        },
        submitComment: { comment in
            // Real implementation would submit to server
        }
    )
}

extension DependencyValues {
    public var apiClient: APIClient {
        get { self[APIClient.self] }
        set { self[APIClient.self] = newValue }
    }
}
