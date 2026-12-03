import SwiftUI

public struct UserProfile: Equatable, Sendable {
    public let username: String
    public let tier: String

    public init(username: String = "alex.dev", tier: String = "Gold Member") {
        self.username = username
        self.tier = tier
    }
}

public struct AccountView: View {
    private let profile: UserProfile

    public init(profile: UserProfile = UserProfile()) {
        self.profile = profile
    }

    public var body: some View {
        Form {
            Section("Member Details") {
                LabeledContent("Username", value: profile.username)
                LabeledContent("Tier", value: profile.tier)
            }
        }
        .navigationTitle("Account")
    }
}
