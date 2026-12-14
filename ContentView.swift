import SwiftUI

private enum AppTab: String, CaseIterable {
    case home = "Home"
    case search = "Search"
    case library = "Your Library"

    var icon: String {
        switch self {
        case .home: return "house.fill"
        case .search: return "magnifyingglass"
        case .library: return "books.vertical.fill"
        }
    }
}

struct ContentView: View {
    @State private var selectedTab: AppTab = .home
    @State private var currentTrack = Track.samples[0]
    @State private var isPlaying = false
    @State private var searchText = ""
    @State private var showPlayer = false
    @State private var savedTracks: Set<Track> = [Track.samples[1], Track.samples[3]]

    private let background = Color(red: 0.035, green: 0.045, blue: 0.04)
    private let green = Color(red: 0.12, green: 0.82, blue: 0.43)

    var body: some View {
        ZStack(alignment: .bottom) {
            background.ignoresSafeArea()

            VStack(spacing: 0) {
                Group {
                    switch selectedTab {
                    case .home: homeView
                    case .search: searchView
                    case .library: libraryView
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                if selectedTab != .search || !searchText.isEmpty {
                    miniPlayer
                }

                tabBar
            }
        }
        .sheet(isPresented: $showPlayer) {
            NowPlayingView(track: currentTrack, isPlaying: $isPlaying, isSaved: savedTracks.contains(currentTrack)) {
                toggleSaved(currentTrack)
            }
            .presentationDetents([.large])
            .presentationDragIndicator(.visible)
        }
        .tint(green)
    }

    private var homeView: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 26) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Good evening").font(.subheadline).foregroundStyle(.white.opacity(0.65))
                        Text("Listen to something").font(.largeTitle.bold())
                    }
                    Spacer()
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 34)).foregroundStyle(.white.opacity(0.85))
                }
                .padding(.top, 18)

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                    ForEach(Array(Track.samples.prefix(4).enumerated()), id: \.element.id) { index, track in
                        Button {
                            play(track)
                        } label: {
                            HStack(spacing: 10) {
                                ArtworkView(track: track, size: 56)
                                Text(track.title).font(.subheadline.bold()).lineLimit(2)
                                Spacer(minLength: 0)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.white.opacity(0.09))
                            .clipShape(RoundedRectangle(cornerRadius: 7))
                        }
                        .buttonStyle(.plain)
                    }
                }

                VStack(alignment: .leading, spacing: 14) {
                    sectionHeading("Made for your mood", subtitle: "A little something for today")
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            ForEach(Track.samples) { track in
                                Button { play(track) } label: {
                                    VStack(alignment: .leading, spacing: 8) {
                                        ArtworkView(track: track, size: 154)
                                        Text(track.title).font(.subheadline.bold()).foregroundStyle(.white).lineLimit(1)
                                        Text(track.artist).font(.caption).foregroundStyle(.white.opacity(0.6)).lineLimit(1)
                                    }
                                    .frame(width: 154, alignment: .leading)
                                }.buttonStyle(.plain)
                            }
                        }
                    }
                }

                VStack(alignment: .leading, spacing: 14) {
                    sectionHeading("Recently played", subtitle: "Pick up where you left off")
                    ForEach(Track.samples.prefix(3)) { track in
                        TrackRow(track: track, isSaved: savedTracks.contains(track), onTap: { play(track) }, onSave: { toggleSaved(track) })
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 18)
        }
    }

    private var searchView: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 22) {
                Text("Search").font(.largeTitle.bold()).padding(.top, 18)
                HStack(spacing: 10) {
                    Image(systemName: "magnifyingglass").foregroundStyle(.black)
                    TextField("What do you want to play?", text: $searchText)
                        .foregroundStyle(.black)
                        .tint(.black)
                }
                .padding(14)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 9))

                Text(searchText.isEmpty ? "Browse all" : "Results")
                    .font(.title2.bold())

                let results = Track.samples.filter {
                    searchText.isEmpty || $0.title.localizedCaseInsensitiveContains(searchText) || $0.artist.localizedCaseInsensitiveContains(searchText)
                }

                if results.isEmpty {
                    ContentUnavailableView.search(text: searchText)
                        .foregroundStyle(.white)
                } else {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        ForEach(results) { track in
                            Button { play(track) } label: {
                                VStack(alignment: .leading, spacing: 8) {
                                    ZStack(alignment: .bottomLeading) {
                                        ArtworkView(track: track, size: 160)
                                        Text(track.album).font(.caption2.bold()).padding(8).lineLimit(1)
                                    }
                                    Text(track.title).font(.subheadline.bold()).foregroundStyle(.white)
                                    Text(track.artist).font(.caption).foregroundStyle(.white.opacity(0.6))
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }.buttonStyle(.plain)
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
        }
    }

    private var libraryView: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 22) {
                Text("Your Library").font(.largeTitle.bold()).padding(.top, 18)
                HStack(spacing: 10) {
                    Image(systemName: "plus.circle.fill").font(.title2).foregroundStyle(green)
                    Text("Create playlist").font(.headline)
                }
                .padding(.vertical, 10)
                HStack(spacing: 10) {
                    Image(systemName: "music.note.list").font(.title2).foregroundStyle(green)
                    VStack(alignment: .leading, spacing: 3) {
                        Text("Liked Songs").font(.headline)
                        Text("\(savedTracks.count) saved tracks").font(.caption).foregroundStyle(.white.opacity(0.6))
                    }
                }
                Divider().overlay(.white.opacity(0.15))
                if savedTracks.isEmpty {
                    Text("Songs you save will show up here.")
                        .foregroundStyle(.white.opacity(0.6))
                        .padding(.top, 20)
                } else {
                    ForEach(Array(savedTracks)) { track in
                        TrackRow(track: track, isSaved: true, onTap: { play(track) }, onSave: { toggleSaved(track) })
                    }
                }
            }
            .padding(.horizontal, 20)
        }
    }

    private var miniPlayer: some View {
        HStack(spacing: 12) {
            ArtworkView(track: currentTrack, size: 42)
            VStack(alignment: .leading, spacing: 3) {
                Text(currentTrack.title).font(.subheadline.bold()).lineLimit(1)
                Text(currentTrack.artist).font(.caption).foregroundStyle(.white.opacity(0.65)).lineLimit(1)
            }
            Spacer()
            Button { isPlaying.toggle() } label: {
                Image(systemName: isPlaying ? "pause.fill" : "play.fill").font(.title3)
            }
            .padding(.horizontal, 8)
            Button { showPlayer = true } label: {
                Image(systemName: "list.bullet").font(.title3)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 9)
        .background(Color(red: 0.13, green: 0.17, blue: 0.14))
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .padding(.horizontal, 8)
        .padding(.bottom, 5)
        .onTapGesture { showPlayer = true }
    }

    private var tabBar: some View {
        HStack {
            ForEach(AppTab.allCases, id: \.self) { tab in
                Button { selectedTab = tab } label: {
                    VStack(spacing: 5) {
                        Image(systemName: tab.icon).font(.system(size: 20))
                        Text(tab.rawValue).font(.caption2)
                    }
                    .foregroundStyle(selectedTab == tab ? .white : .white.opacity(0.55))
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.top, 10)
        .padding(.bottom, 7)
        .background(background)
    }

    private func sectionHeading(_ title: String, subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title).font(.title2.bold())
            Text(subtitle).font(.caption).foregroundStyle(.white.opacity(0.55))
        }
    }

    private func play(_ track: Track) {
        currentTrack = track
        isPlaying = true
    }

    private func toggleSaved(_ track: Track) {
        if savedTracks.contains(track) { savedTracks.remove(track) }
        else { savedTracks.insert(track) }
    }
}

struct ArtworkView: View {
    let track: Track
    let size: CGFloat

    var body: some View {
        ZStack {
            LinearGradient(colors: track.colors, startPoint: .topLeading, endPoint: .bottomTrailing)
            Image(systemName: track.symbol)
                .font(.system(size: size * 0.34, weight: .light))
                .foregroundStyle(.white.opacity(0.9))
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

struct TrackRow: View {
    let track: Track
    let isSaved: Bool
    let onTap: () -> Void
    let onSave: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Button(action: onTap) {
                HStack(spacing: 12) {
                    ArtworkView(track: track, size: 52)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(track.title).font(.subheadline.bold()).foregroundStyle(.white)
                        Text(track.artist).font(.caption).foregroundStyle(.white.opacity(0.6))
                    }
                }
            }
            .buttonStyle(.plain)
            Spacer()
            Button(action: onSave) {
                Image(systemName: isSaved ? "heart.fill" : "heart")
                    .foregroundStyle(isSaved ? Color.green : Color.white.opacity(0.7))
            }
        }
    }
}
