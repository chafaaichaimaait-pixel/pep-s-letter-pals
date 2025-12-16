//
//  SoundManager.swift
//  pep's letter pals
//
//  Simple sound helper for short effects and optional background music.
//

import Foundation
import AVFoundation

final class SoundManager {
    static let shared = SoundManager()

    private var effectPlayer: AVAudioPlayer?
    private var musicPlayer: AVAudioPlayer?

    private init() {}

    /// Play a short celebratory effect (e.g. chime).
    func playSuccessEffect() {
        playEffect(named: "success_chime", fileExtension: "mp3")
    }

    func playEffect(named name: String, fileExtension: String) {
        guard let url = Bundle.main.url(forResource: name, withExtension: fileExtension) else {
            return
        }
        do {
            effectPlayer = try AVAudioPlayer(contentsOf: url)
            effectPlayer?.prepareToPlay()
            effectPlayer?.play()
        } catch {
            print("Failed to play effect: \\(error)")
        }
    }

    /// Optional looping background music for kids.
    func startBackgroundMusic() {
        guard let url = Bundle.main.url(forResource: "background_music", withExtension: "mp3") else {
            return
        }
        do {
            musicPlayer = try AVAudioPlayer(contentsOf: url)
            musicPlayer?.numberOfLoops = -1
            musicPlayer?.volume = 0.3
            musicPlayer?.play()
        } catch {
            print("Failed to start music: \\(error)")
        }
    }

    func stopBackgroundMusic() {
        musicPlayer?.stop()
        musicPlayer = nil
    }
}


