import SwiftUI

struct NowPlayingView: View {
    let track: Track
    @Binding var isPlaying: Bool
    let isSaved: Bool
    let onSave: () -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var progress = 0.28
    @State private var isShuffling = false
    @State private var repeatMode = 0

    private let accent = Color(red: 0.12, green: 0.82, blue: 0.43)

    var body: some View {
        ZStack {
            LinearGradient(
                colors: track.colors.map { $0.opacity(0.72) } + [Color.black],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                header
                Spacer(minLength: 22)

                GeometryReader { proxy in
                    ArtworkView(track: track, size: min(proxy.size.width, 340))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
                .aspectRatio(1, contentMode: .fit)
                .shadow(color: .black.opacity(0.35), radius: 28, y: 16)

                Spacer(minLength: 28)
                trackDetails
                playbackProgress
                    .padding(.top, 26)
                playbackControls
                    .padding(.top, 22)
                footer
                    .padding(.top, 26)
                Spacer(minLength: 18)
            }
            .padding(.horizontal, 26)
            .foregroundStyle(.white)
        }
        .tint(accent)
    }

    private var header: some View {
        HStack {
            Button { dismiss() } label: {
                Image(systemName: "chevron.down")
                    .font(.title3.weight(.semibold))
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            Spacer()
            VStack(spacing: 3) {
                Text("NOW PLAYING")
                    .font(.system(size: 10, weight: .bold))
                    .tracking(1.8)
                    .foregroundStyle(.white.opacity(0.65))
                Text("From your library")
                    .font(.caption.weight(.medium))
            }
            Spacer()

            Button {} label: {
                Image(systemName: "ellipsis")
                    .font(.title3.weight(.semibold))
                    .frame(width: 40, height: 40)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("More options")
        }
        .padding(.top, 8)
    }

    private var trackDetails: some View {
        HStack(alignment: .center, spacing: 16) {
            VStack(alignment: .leading, spacing: 7) {
                Text(track.title)
                    .font(.title2.bold())
                    .lineLimit(1)
                Text(track.artist)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.68))
                    .lineLimit(1)
            }
            Spacer(minLength: 8)
            Button(action: onSave) {
                Image(systemName: isSaved ? "heart.fill" : "heart")
                    .font(.title2)
                    .foregroundStyle(isSaved ? accent : .white.opacity(0.85))
            }
            .buttonStyle(.plain)
            .accessibilityLabel(isSaved ? "Remove from liked songs" : "Add to liked songs")
        }
    }

    private var playbackProgress: some View {
        VStack(spacing: 8) {
            Slider(value: $progress, in: 0...1)
                .tint(.white)
            HStack {
                Text("1:12")
                Spacer()
                Text("3:48")
            }
            .font(.caption2.monospacedDigit())
            .foregroundStyle(.white.opacity(0.65))
        }
    }

    private var playbackControls: some View {
        HStack(spacing: 0) {
            Button { isShuffling.toggle() } label: {
                Image(systemName: "shuffle")
                    .foregroundStyle(isShuffling ? accent : .white.opacity(0.7))
                    .frame(maxWidth: .infinity)
            }
            Button {} label: {
                Image(systemName: "backward.end.fill")
                    .font(.title2)
                    .frame(maxWidth: .infinity)
            }
            Button { isPlaying.toggle() } label: {
                Image(systemName: isPlaying ? "pause.circle.fill" : "play.circle.fill")
                    .font(.system(size: 68))
                    .frame(maxWidth: .infinity)
            }
            Button {} label: {
                Image(systemName: "forward.end.fill")
                    .font(.title2)
                    .frame(maxWidth: .infinity)
            }
            Button {
                repeatMode = (repeatMode + 1) % 3
            } label: {
                Image(systemName: repeatMode == 2 ? "repeat.1" : "repeat")
                    .foregroundStyle(repeatMode == 0 ? .white.opacity(0.7) : accent)
                    .frame(maxWidth: .infinity)
            }
        }
        .buttonStyle(.plain)
    }

    private var footer: some View {
        HStack {
            Image(systemName: "hifispeaker")
            Spacer()
            Image(systemName: "list.bullet")
        }
        .font(.title3)
        .foregroundStyle(.white.opacity(0.75))
    }
}
