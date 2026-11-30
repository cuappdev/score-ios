//
//  MainTabView.swift
//  score-ios
//
//  Created by Hsia Lu wu on 11/16/24.
//

import SwiftUI

struct MainTabView: View {

    // MARK: Properties

    @Binding var selectedTab: MainTab
    @EnvironmentObject private var session: AppSession
    @StateObject private var gamesViewModel = GamesViewModel.shared
    @StateObject private var highlightViewModel = HighlightsViewModel.shared

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                switch selectedTab {
                    case .schedule:
                        UpcomingGamesView()
                            .environmentObject(gamesViewModel)
                    case .highlights:
                        HighlightView()
                            .environmentObject(highlightViewModel)
                    case .scores:
                        PastGamesView()
                            .environmentObject(gamesViewModel)
                    case .profiles:
                        ProfileView()
                }

                HStack {
                    ForEach(MainTab.allCases) { tab in
                        TabViewIcon(selectedTab: $selectedTab, tab: tab)
                            .frame(height: MainTab.iconHeight)
                            .padding(.top, MainTab.iconTopPadding)
                        if tab != .profiles { Spacer() }
                    }
                }
                // Different paddings to balance text lengths
                .padding(.trailing, 48)
                .padding(.leading, 38)
                .padding(.bottom, MainTab.barBottomPadding)
                .padding(.top, MainTab.barTopPadding)
                .frame(maxWidth: .infinity)
                .background(
                    Color.white
                        .shadow(color: Color.black.opacity(0.25), radius: 10, x: 0, y: -6)
                )

            }
            .ignoresSafeArea(edges: .bottom)
            .background(Color.white)
            .toolbar(.hidden)
            .navigationBarHidden(true)
        }
        // Suppress sign-in sheet while search cover owns presentation.
        .highlightBookmarkChrome(
            viewModel: highlightViewModel,
            presentsSignInSheet: !highlightViewModel.isSearchCoverPresented,
            onAuthenticated: handleBookmarkAuthResult
        )
        .environmentObject(highlightViewModel)
    }

    private func handleBookmarkAuthResult(_ result: AuthManager.AuthResult) {
        if case .newUser = result {
            session.showOnboarding = true
        }
    }
}

#Preview {
    MainTabView(selectedTab: .constant(.schedule))
        .environmentObject(AppSession())
}
