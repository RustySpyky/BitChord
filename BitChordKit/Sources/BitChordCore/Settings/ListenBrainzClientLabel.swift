import Foundation

/// Honest, editable ListenBrainz client identity for this fork.
///
/// The presets name the client family without claiming to be another service and without
/// embedding a person's name. A blank value resets to the default.
public enum ListenBrainzClientLabel {
    public static let defaultValue = "BitChord Karaoke"
    public static let presets = ["BitChord Karaoke", "BitChord", "BitChord Fork"]
    public static let maximumLength = 80

    public static func normalized(_ value: String) -> String {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return defaultValue }
        return String(trimmed.prefix(maximumLength))
    }
}
