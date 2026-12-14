import SwiftUI

struct NowPlayingView: View {
    let track: Track
    @Binding var isPlaying: Bool
    let isSaved: Bool
    let onSave: () -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var progress = 0.28

    var body: some View {
        ZStack {
            LinearGradient(colors: track.colors.map { $0.opacity(0.55) } + [Color.black], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack(spacing: 26) {
                HStack {
                    Button { dismiss() } label: { Image(systemName: "chevron.down").font(.title3.bold()) }
                    Spacer()
                    VStack(spacing: 2) {
                        Text("PLAYING FROM").font(.system(size: 9, weight: .bold)).tracking(1.5)
                        Text("Your ReSpotMusic mix").font(.caption.bold())
                    }
                    Spacer()
                    Image(systemName: "ellipsis").font(.title3)
                }
                .padding(.top, 12)

                Spacer(minLength: 10)
                GeometryReader { proxy in\n                    ArtworkView(track: track, size: min(proxy.size.width, 340))\n                }\n                .aspectRatio(1, contentMode: .fit)
                    .shadow(color: .black.opacity(0.3), radius: 24, y: 12)

                HStack(alignment: .center) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(track.title).font(.title2.bold()).lineLimit(1)
                        Text(track.artist).font(.subheadline).foregroundStyle(.white.opacity(0.7))
                    }
                    Spacer()
                    Button(action: onSave) {
                        Image(systemName: isSaved ? "heart.fill" : "heart")
                            .font(.title2).foregroundStyle(isSaved ? .green : .white)
                    }
                }
                .padding(.top, 10)

                VStack(spacing: 8) {
                    Slider(value: $progress)
                        .tint(.white)
                    HStack {
                        Text("1:12")
                        Spacer()
                        Text("3:48")
                    }
                    .font(.caption2).foregroundStyle(.white.opacity(0.65))
                }

                HStack(spacing: 34) {
                    Image(systemName: "shuffle").font(.title3)
                    Image(systemName: "backward.end.fill").font(.title2)
                    Button { isPlaying.toggle() } label: {
                        Image(systemName: isPlaying ? "pause.circle.fill" : "play.circle.fill")
                            .font(.system(size: 66))
                    }
                    Image(systemName: "forward.end.fill").font(.title2)
                    Image(systemName: "repeat").font(.title3)
                }
                .foregroundStyle(.white)

                HStack {
                    Image(systemName: "airplayaudio")
                    Spacer()
                    Image(systemName: "list.bullet")
                }
                .font(.title3)
                .padding(.top, 8)
                Spacer(minLength: 12)
            }
            .padding(.horizontal, 28)
            .foregroundStyle(.white)
        }
    }
}
