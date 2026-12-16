import Foundation

/// Erases everything BlinkBreak saves about a player, except their pilot name and settings.
@MainActor
enum DataReset {
    private static let keys = [
        "playerLevel", "playerXP", "userStreak", "hasPlayedBefore",
        "totalSessions", "totalSessionsToday", "totalGlitchesPurged", "totalFocusSeconds",
        "totalShots", "totalHits", "lastFocusScore", "lastReactionTime",
        "questTier", "questTargetBase", "questXPReward", "glitchesAtQuestStart",
        "selectedShipType", "equippedHull", "hullSkin",
        "mission_distance_500_progress", "mission_distance_2000_progress",
        "mission_kills_10_progress", "mission_kills_50_progress",
        "mission_survive_30_progress", "mission_survive_60_progress",
        "LastCalibration"
    ]
    
    static func eraseAll() {
        keys.forEach { UserDefaults.standard.removeObject(forKey: $0) }
        HealthDataManager.shared.reset()
        UnlockManager.shared.reset()
        ProgressManager.shared.reset()
        ProgressionManager.shared.objectWillChange.send()
    }
}
