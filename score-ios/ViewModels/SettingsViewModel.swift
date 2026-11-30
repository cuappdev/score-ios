//
//  SettingsViewModel.swift
//  score-ios
//
//  Created by Duru Alaylı on 11/29/26.
//

import SwiftUI

@MainActor
final class SettingsViewModel: ObservableObject {

    // MARK: - Properties

    @Published var showDeleteConfirmation = false
    @Published var showDeleteError = false
    @Published private(set) var isDeleting = false

    // MARK: - Account

    func logOut() async {
        await AuthManager.shared.logOut()
    }

    func deleteAccount() async -> Bool {
        isDeleting = true
        defer { isDeleting = false }
        do {
            try await AuthManager.shared.deleteAccount()
            return true
        } catch {
            showDeleteConfirmation = false
            showDeleteError = true
            return false
        }
    }
}
