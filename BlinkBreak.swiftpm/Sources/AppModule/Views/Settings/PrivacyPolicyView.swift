import SwiftUI

/// In-app copy of the privacy policy. Keep it in step with privacy-policy.html.
struct PrivacyPolicyView: View {
    @Environment(\.dismiss) private var dismiss
    
    private let sections: [(title: String, body: String)] = [
        ("What the camera is used for", "If you allow camera access, BlinkBreak uses Apple's ARKit face tracking to read how open your eyes are, where they are looking (up or down) and how your head is tilted and positioned. This is only used to control the game, calibrate the controls and show your blink statistics. BlinkBreak does not identify you from your face."),
        ("What is saved", "Camera images and face maps are never saved. BlinkBreak saves the following on your device: eye openness values from your last calibration, blink counts and blink rates, flight history, game progress, your pilot name and avatar, and your settings."),
        ("What is shared", "Nothing. BlinkBreak does not send your face data or any other data to us or to anyone else. It has no accounts, ads, analytics or tracking. If you back up your device, Apple may include the app's saved data in that backup."),
        ("How long it is kept and how to delete it", "Saved data stays on your device until you delete it. Purge Neural Data in Settings erases your calibration, blink statistics and game progress. Deleting the app erases everything it saved on your device."),
        ("Playing without the camera", "Camera access is optional. You can play with touch controls, and you can turn camera access off at any time in the Settings app."),
        ("Children", "BlinkBreak does not collect personal information from anyone, including children."),
        ("Changes and contact", "If this policy changes, the new version will be published with a new date. For questions, use the support link on BlinkBreak's App Store page.")
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Last updated December 15, 2026")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                    
                    ForEach(sections, id: \.title) { section in
                        VStack(alignment: .leading, spacing: 6) {
                            Text(section.title).font(.headline)
                            Text(section.body).font(.body)
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(20)
            }
            .navigationTitle("Privacy Policy")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}
