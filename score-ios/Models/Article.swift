//
//  Article.swift
//  score-ios
//
//  Created by Zain Bilal on 10/8/25.
//

import Foundation
import GameAPI

struct Article: Identifiable, Equatable {
    var id: String
    /// False when `id` is a local fallback — bookmark API needs a real server id.
    var hasServerId: Bool
    var title: String
    var image: String
    var url: String
    var publishedAt: String
    var sport: Sport

    var formattedDate: String {
        if let date = ISO8601DateFormatter().date(from: publishedAt) {
            let formatter = DateFormatter()
            formatter.dateFormat = "MM/dd"
            return formatter.string(from: date)
        }
        return publishedAt
    }

    init(from gqlArticle: ArticlesQuery.Data.Article) {
        self.init(
            id: gqlArticle.id,
            title: gqlArticle.title,
            image: gqlArticle.image,
            url: gqlArticle.url,
            publishedAt: gqlArticle.publishedAt,
            sportsType: gqlArticle.sportsType
        )
    }

    init(from gqlArticle: MyBookmarkedHighlightsQuery.Data.MyBookmarkedHighlight.AsArticleType) {
        self.init(
            id: gqlArticle.id,
            title: gqlArticle.title,
            image: gqlArticle.image,
            url: gqlArticle.url,
            publishedAt: gqlArticle.publishedAt,
            sportsType: gqlArticle.articleSportsType
        )
    }

    private init(
        id: String?,
        title: String,
        image: String?,
        url: String,
        publishedAt: String,
        sportsType: String
    ) {
        self.hasServerId = id != nil
        self.id = id ?? "article:\(url)"
        self.title = title
        self.image = image ?? ""
        self.url = url
        self.publishedAt = publishedAt
        self.sport = Sport(normalizedValue: sportsType) ?? .All
    }
}
