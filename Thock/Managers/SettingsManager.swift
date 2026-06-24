
import Foundation

/// Manages user-facing settings and syncs related system state as needed.
final class SettingsManager {
    static let shared = SettingsManager()
    static let defaultOpenAtLogin: Bool = false
    static let defaultDisableModifierKeys: Bool = false
    static let defaultIgnoreRapidKeyEvents: Bool = false
    static let defaultAutoMuteOnMusicPlayback: Bool = false
    static let defaultIdleTimeoutSeconds: TimeInterval = 10.0
    static let defaultAudioBufferSize: UInt32 = 256
    static let defaultSelectedAudioDeviceUID: String? = nil
    static let defaultPerDeviceVolumes: [String: Float] = [:]
    static let defaultPitchVariation: Float = 0.0
    static let defaultMouseSoundEnabled: Bool = false
    static let defaultAutoEnableOnHeadphone: Bool = false
    
    
    private init() {}
    
    /// Whether the app should launch at login.
    /// Automatically updates the system login item registration.
    var openAtLogin: Bool {
        get { UserDefaults.openAtLogin }
        set { UserDefaults.openAtLogin = newValue }
    }
    
    /// Whether modifier keys should be ignored in sound playback.
    var disableModifierKeys: Bool {
        get { UserDefaults.disableModifierKeys }
        set { UserDefaults.disableModifierKeys = newValue }
    }
    
    /// Whether to filter out key events that occur too rapidly in succession.
    var ignoreRapidKeyEvents: Bool {
        get { UserDefaults.ignoreRapidKeyEvents }
        set { UserDefaults.ignoreRapidKeyEvents = newValue }
    }
    
    /// Whether to mute keyboard sounds when music is playing.
    var autoMuteOnMusicPlayback: Bool {
        get { UserDefaults.autoMuteOnMusicPlayback }
        set { UserDefaults.autoMuteOnMusicPlayback = newValue }
    }
    
    /// Number of seconds of inactivity before stopping the audio queue to save CPU.
    /// Set to 0 to disable idle timeout (queue always runs).
    var idleTimeoutSeconds: TimeInterval {
        get { UserDefaults.idleTimeoutSeconds }
        set { UserDefaults.idleTimeoutSeconds = newValue }
    }
    
    /// Audio buffer size in frames. Lower values reduce latency but use more CPU.
    var audioBufferSize: UInt32 {
        get { UserDefaults.audioBufferSize }
        set { UserDefaults.audioBufferSize = newValue }
    }
    
    /// Selected audio output device UID. nil means use system default.
    var selectedAudioDeviceUID: String? {
        get { UserDefaults.selectedAudioDeviceUID }
        set { UserDefaults.selectedAudioDeviceUID = newValue }
    }
    
    //I actually think if we're going to make it easier to reuse volume stuff then might as well do it all the way. Here included. But they don't all need to know the enum, we just need to pass in like a volume key probably most places?
    
    //do we actually need to know the whole enum here or can we also use a string key and just pass it forward to userdefaults
    
    //a named subscript actually does fit the settingsEngine style better than a get/set function
    subscript(volumesFor key: String) -> [String: Float] {
        get {
            //either switch here or we should just pass in a string key. I think string key
            UserDefaults.getPerDeviceVolumes(for: key)
        }
        set(newValue) {
            UserDefaults.setPerDeviceVolumes(for: key, newValue: newValue)
        }
    }
    
//    func getPerDeviceVolumes(for kind: VolumeKind) -> [String: Float] {
//        
//    }
//    
//    func setPerDeviceVolumes(for kind: VolumeKind) {
//        
//    }
//    
    
    
    /// Per-device keyboard volume levels. Dictionary keyed by device UID.
//    var perDeviceKeyboardVolumes: [String: Float] {
//        get { UserDefaults.perDeviceKeyboardVolumes }
//        set { UserDefaults.perDeviceKeyboardVolumes = newValue }
//    }
//    
//    /// Per-device mouse volume levels. Dictionary keyed by device UID.
//    var perDeviceMouseVolume: [String: Float] {
//        get { UserDefaults.perDeviceMouseVolumes }
//        set { UserDefaults.perDeviceMouseVolumes = newValue }
//    }
    
    /// Pitch variation range in semitones for random pitch shifts.
    var pitchVariation: Float {
        get { UserDefaults.pitchVariation }
        set { UserDefaults.pitchVariation = newValue }
    }
    
    /// Whether to play sound when clicking the mouse.
    var mouseSoundEnabled: Bool {
        get { UserDefaults.mouseSoundEnabled }
        set { UserDefaults.mouseSoundEnabled = newValue }
    }
    
    /// Whether to auto-enable Thock when headphones are connected.
    var autoEnableOnHeadphone: Bool {
        get { UserDefaults.autoEnableOnHeadphone }
        set { UserDefaults.autoEnableOnHeadphone = newValue }
    }
    
    /// Whether keyboard cleaning mode is active. NOT PERSISTED
    var isCleaningMode: Bool {
        get { UtilityManager.shared.isCleaningMode }
        set { UtilityManager.shared.isCleaningMode = newValue }
    }
}

private extension UserDefaults {
    private enum Keys {
        static let openAtLogin = "openAtLogin"
        static let disableModifierKeys = "disableModifierKeys"
        static let ignoreRapidKeyEvents = "ignoreRapidKeyEvents"
        static let autoMuteOnMusicPlayback = "autoMuteOnMusicPlayback"
        static let idleTimeoutSeconds = "idleTimeoutSeconds"
        static let audioBufferSize = "audioBufferSize"
        static let selectedAudioDeviceUID = "selectedAudioDeviceUID"
//        static let perDeviceKeyboardVolumes = "perDeviceKeyboardVolume"
//        static let perDeviceMouseVolumes = "perDeviceMouseVolumes"
        static let pitchVariation = "pitchVariation"
        static let mouseSoundEnabled = "mouseSoundEnabled"
        static let autoEnableOnHeadphone = "autoEnableOnHeadphone"
    }
    
    static var openAtLogin: Bool {
        get {
            if standard.object(forKey: Keys.openAtLogin) == nil {
                return SettingsManager.defaultOpenAtLogin
            }
            return standard.bool(forKey: Keys.openAtLogin)
        }
        set {
            standard.set(newValue, forKey: Keys.openAtLogin)
        }
    }
    
    static var disableModifierKeys: Bool {
        get {
            if standard.object(forKey: Keys.disableModifierKeys) == nil {
                return SettingsManager.defaultDisableModifierKeys
            }
            return standard.bool(forKey: Keys.disableModifierKeys)
        }
        set {
            standard.set(newValue, forKey: Keys.disableModifierKeys)
        }
    }
    
    static var ignoreRapidKeyEvents: Bool {
        get {
            if standard.object(forKey: Keys.ignoreRapidKeyEvents) == nil {
                return SettingsManager.defaultIgnoreRapidKeyEvents
            }
            return standard.bool(forKey: Keys.ignoreRapidKeyEvents)
        }
        set {
            standard.set(newValue, forKey: Keys.ignoreRapidKeyEvents)
        }
    }
    
    static var autoMuteOnMusicPlayback: Bool {
        get {
            if standard.object(forKey: Keys.autoMuteOnMusicPlayback) == nil {
                return SettingsManager.defaultAutoMuteOnMusicPlayback
            }
            return standard.bool(forKey: Keys.autoMuteOnMusicPlayback)
        }
        set {
            standard.set(newValue, forKey: Keys.autoMuteOnMusicPlayback)
        }
    }
    
    static var idleTimeoutSeconds: TimeInterval {
        get {
            if standard.object(forKey: Keys.idleTimeoutSeconds) == nil {
                return SettingsManager.defaultIdleTimeoutSeconds
            }
            return standard.double(forKey: Keys.idleTimeoutSeconds)
        }
        set {
            standard.set(newValue, forKey: Keys.idleTimeoutSeconds)
        }
    }
    
    static var audioBufferSize: UInt32 {
        get {
            if standard.object(forKey: Keys.audioBufferSize) == nil {
                return SettingsManager.defaultAudioBufferSize
            }
            return UInt32(standard.integer(forKey: Keys.audioBufferSize))
        }
        set {
            standard.set(newValue, forKey: Keys.audioBufferSize)
        }
    }
    
    static var selectedAudioDeviceUID: String? {
        get {
            if standard.object(forKey: Keys.selectedAudioDeviceUID) == nil {
                return SettingsManager.defaultSelectedAudioDeviceUID
            }
            return standard.string(forKey: Keys.selectedAudioDeviceUID)
        }
        set {
            standard.set(newValue, forKey: Keys.selectedAudioDeviceUID)
        }
    }
    
    static func getPerDeviceVolumes(for key: String) -> [String: Float] {
            if standard.object(forKey: key) == nil {
                return SettingsManager.defaultPerDeviceVolumes
            }
            return standard.dictionary(forKey: key) as? [String: Float] ?? SettingsManager.defaultPerDeviceVolumes
        }
        
    static func setPerDeviceVolumes(for key: String, newValue: [String: Float]) {
            standard.set(newValue, forKey: key)
        }
        
    
    static var pitchVariation: Float {
        get {
            if standard.object(forKey: Keys.pitchVariation) == nil {
                return SettingsManager.defaultPitchVariation
            }
            return standard.float(forKey: Keys.pitchVariation)
        }
        set {
            standard.set(newValue, forKey: Keys.pitchVariation)
        }
    }
    
    static var mouseSoundEnabled: Bool {
        get {
            if standard.object(forKey: Keys.mouseSoundEnabled) == nil {
                return SettingsManager.defaultMouseSoundEnabled
            }
            return standard.bool(forKey: Keys.mouseSoundEnabled)
        }
        set {
            standard.set(newValue, forKey: Keys.mouseSoundEnabled)
        }
    }
    
    static var autoEnableOnHeadphone: Bool {
        get {
            if standard.object(forKey: Keys.autoEnableOnHeadphone) == nil {
                return SettingsManager.defaultAutoEnableOnHeadphone
            }
            return standard.bool(forKey: Keys.autoEnableOnHeadphone)
        }
        set {
            standard.set(newValue, forKey: Keys.autoEnableOnHeadphone)
        }
    }
}
