import SwiftUI

struct Track: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let artist: String
    let album: String
    let symbol: String
    let colors: [Color]

    static let samples: [Track] = [
        Track(title: "Midnight City", artist: "M83", album: "Hurry Up, We're Dreaming", symbol: "moon.stars.fill", colors: [.purple, .indigo]),
        Track(title: "Golden", artist: "Harry Styles", album: "Fine Line", symbol: "sun.max.fill", colors: [.orange, .pink]),
        Track(title: "The Night We Met", artist: "Lord Huron", album: "Strange Trails", symbol: "cloud.moon.fill", colors: [.blue, .purple]),
        Track(title: "Ocean Eyes", artist: "Billie Eilish", album: "dont smile at me", symbol: "water.waves", colors: [.teal, .blue]),
        Track(title: "Sweater Weather", artist: "The Neighbourhood", album: "I Love You.", symbol: "cloud.fill", colors: [.gray, .black]),
        Track(title: "Sunflower", artist: "Post Malone", album: "Spider-Man: Into the Spider-Verse", symbol: "sunflower.fill", colors: [.yellow, .orange])
    ]
}
