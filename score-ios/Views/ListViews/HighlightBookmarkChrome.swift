//
//  HighlightBookmarkChrome.swift
//  score-ios
//

import SwiftUI

struct HighlightBookmarkChrome: ViewModifier {
    @ObservedObject var viewModel: HighlightsViewModel
    var presentsSignInSheet: Bool
    var onAuthenticated: (AuthManager.AuthResult) -> Void
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var signInSheetPresented: Binding<Bool> {
        Binding(
            get: { presentsSignInSheet && viewModel.showSignInToSave },
            set: { isPresented in
                if !isPresented {
                    viewModel.dismissSignInToSave()
                } else if presentsSignInSheet {
                    viewModel.showSignInToSave = true
                }
            }
        )
    }

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .bottom) {
                if let message = viewModel.toastMessage {
                    HighlightSavedToast(message: message, isError: viewModel.toastIsError)
                        .padding(.horizontal, 24)
                        .padding(.bottom, MainTab.scrollClearance)
                }
            }
            .animation(
                reduceMotion ? .easeInOut(duration: 0.15) : .spring(duration: 0.35),
                value: viewModel.toastMessage
            )
            .sheet(isPresented: signInSheetPresented, onDismiss: {
                // Swipe-dismiss skips Close/Not now — still clear the pending bookmark.
                viewModel.dismissSignInToSave()
            }) {
                SignInToSaveSheet(
                    onDismiss: viewModel.dismissSignInToSave,
                    onAuthenticated: { result in
                        viewModel.handleSignInSuccess()
                        onAuthenticated(result)
                    }
                )
            }
    }
}

extension View {
    func highlightBookmarkChrome(
        viewModel: HighlightsViewModel,
        presentsSignInSheet: Bool = true,
        onAuthenticated: @escaping (AuthManager.AuthResult) -> Void = { _ in }
    ) -> some View {
        modifier(HighlightBookmarkChrome(
            viewModel: viewModel,
            presentsSignInSheet: presentsSignInSheet,
            onAuthenticated: onAuthenticated
        ))
    }
}
