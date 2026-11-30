//
//  HighlightsSearchButton.swift
//  score-ios
//

import SwiftUI

struct HighlightsSearchButton: View {
    @EnvironmentObject private var viewModel: HighlightsViewModel
    @EnvironmentObject private var session: AppSession
    @State private var showSearch = false

    let title: String
    let scope: HighlightsScope

    var body: some View {
        Button("Search highlights", systemImage: "magnifyingglass") {
            showSearch = true
        }
        .labelStyle(.iconOnly)
        .font(.system(size: 18, weight: .medium))
        .foregroundStyle(Constants.Colors.black)
        .frame(minWidth: 44, minHeight: 44)
        .contentShape(Rectangle())
        .fullScreenCover(isPresented: $showSearch) {
            SearchViewFullScreen(title: title, scope: scope)
                // fullScreenCover does not always inherit environment objects — forward explicitly.
                .environmentObject(viewModel)
                .environmentObject(session)
                .onAppear {
                    viewModel.clearSearch()
                }
        }
        .onChange(of: showSearch) { _, isPresented in
            viewModel.isSearchCoverPresented = isPresented
        }
    }
}

#Preview {
    HighlightsSearchButton(title: "Search All Highlights", scope: .all)
        .environmentObject(HighlightsViewModel.shared)
        .environmentObject(AppSession())
}
