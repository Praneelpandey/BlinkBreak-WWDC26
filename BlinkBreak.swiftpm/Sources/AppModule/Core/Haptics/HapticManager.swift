import UIKit

/// Centralized haptic feedback manager using Apple's Taptic Engine.
/// Provides game-specific feedback patterns for maximum polish.
@MainActor
final class HapticManager {
    static let shared = HapticManager()
    
    private let lightImpact = UIImpactFeedbackGenerator(style: .light)
    private let mediumImpact = UIImpactFeedbackGenerator(style: .medium)
    private let heavyImpact = UIImpactFeedbackGenerator(style: .heavy)
    private let notification = UINotificationFeedbackGenerator()
    
    /// Game haptics switch in Settings (on by default)
    private var isEnabled: Bool {
        UserDefaults.standard.object(forKey: "hapticFeedback") as? Bool ?? true
    }
    
    private init() {
        // Pre-warm the generators for instant response
        lightImpact.prepare()
        mediumImpact.prepare()
        heavyImpact.prepare()
        notification.prepare()
    }
    
    /// Light tap — laser fire
    func fireLaser() {
        guard isEnabled else { return }
        lightImpact.impactOccurred(intensity: 0.6)
        lightImpact.prepare()
    }
    
    /// Medium tap — enemy destroyed
    func enemyDestroyed() {
        guard isEnabled else { return }
        mediumImpact.impactOccurred(intensity: 0.8)
        mediumImpact.prepare()
    }
    
    /// Heavy slam — player takes damage
    func playerHit() {
        guard isEnabled else { return }
        heavyImpact.impactOccurred(intensity: 1.0)
        heavyImpact.prepare()
    }
    
    /// Success pattern — barrel roll activated / ghost mode
    func barrelRoll() {
        guard isEnabled else { return }
        notification.notificationOccurred(.success)
        notification.prepare()
    }
    
    /// Warning — shield at 1 HP
    func shieldWarning() {
        guard isEnabled else { return }
        notification.notificationOccurred(.warning)
        notification.prepare()
    }
    
    /// Error — game over
    func gameOver() {
        guard isEnabled else { return }
        heavyImpact.impactOccurred(intensity: 1.0)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.heavyImpact.impactOccurred(intensity: 0.7)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                self.heavyImpact.impactOccurred(intensity: 0.4)
                self.heavyImpact.prepare()
            }
        }
    }
    
    /// Unlocked an achievement
    func playSuccessHaptic() {
        guard isEnabled else { return }
        notification.notificationOccurred(.success)
        notification.prepare()
    }
    
    /// Hyperjump — rapid escalating taps
    func hyperJump() {
        guard isEnabled else { return }
        for i in 0..<5 {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.06) {
                self.mediumImpact.impactOccurred(intensity: 0.4 + CGFloat(i) * 0.15)
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
            self.notification.notificationOccurred(.success)
            self.mediumImpact.prepare()
        }
    }
    
    // MARK: - UI Interactions
    
    /// Generic soft tap for UI selection
    func playSelectionHaptic() {
        guard isEnabled else { return }
        lightImpact.impactOccurred(intensity: 0.5)
        lightImpact.prepare()
    }
    
    /// Granular impact for buttons
    func playImpactHaptic(style: UIImpactFeedbackGenerator.FeedbackStyle) {
        guard isEnabled else { return }
        switch style {
        case .light:
            lightImpact.impactOccurred()
            lightImpact.prepare()
        case .medium:
            mediumImpact.impactOccurred()
            mediumImpact.prepare()
        case .heavy:
            heavyImpact.impactOccurred()
            heavyImpact.prepare()
        case .soft, .rigid: // Fallbacks for newer styles
            mediumImpact.impactOccurred()
            mediumImpact.prepare()
        @unknown default:
            mediumImpact.impactOccurred()
        }
    }
}
