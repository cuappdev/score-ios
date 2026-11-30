//
//  Highlight.swift
//  score-ios
//
//  Created by Zain Bilal on 10/8/25.
//

import Foundation

enum Highlight: Identifiable, Equatable {
    case video(YouTubeVideo)
    case article(Article)

    var id: String {
        switch self {
        case .video(let video):
            return video.id
        case .article(let article):
            return article.id
        }
    }

    var publishedAt: String {
        switch self {
        case .video(let video):
            return video.publishedAt
        case .article(let article):
            return article.publishedAt
        }
    }

    var title: String {
        switch self {
        case .article(let article):
            return article.title
        case .video(let video):
            return video.title
        }
    }

    var sport: Sport {
        switch self {
        case .article(let article):
            return article.sport
        case .video(let video):
            return video.sport
        }
    }

    /// Videos/articles with a real server id only — synthetic `video:…` / `article:…` fallbacks are not API-valid.
    var isBookmarkable: Bool {
        switch self {
        case .video(let video):
            return video.hasServerId
        case .article(let article):
            return article.hasServerId
        }
    }

    /// Best-effort gender from title when the API does not provide one.
    var inferredGender: Sex? {
        let lowered = title.lowercased()
        if lowered.range(of: #"\b(women|womens|women's)\b"#, options: .regularExpression) != nil {
            return .Women
        }
        if lowered.range(of: #"\b(men|mens|men's)\b"#, options: .regularExpression) != nil {
            return .Men
        }
        return nil
    }

    func matchesFavoriteTeam(_ team: FavoriteTeam) -> Bool {
        guard let sport = Sport(normalizedValue: team.sport), self.sport == sport else {
            return false
        }
        // No API gender field — only claim a team match when the title clearly implies gender.
        guard let inferred = inferredGender else { return false }
        return inferred == team.sex
    }
}
