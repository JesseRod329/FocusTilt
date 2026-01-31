import SwiftUI
import AVFoundation

struct SettingsView: View {
    @ObservedObject var timerVM: TimerViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            Form {
                // MARK: - Timer Durations
                Section(header: Text("TIMER DURATIONS")) {
                    Stepper(value: $timerVM.workDuration, in: 60...3600, step: 60) {
                        HStack {
                            Text("Work Duration")
                            Spacer()
                            Text("\(Int(timerVM.workDuration / 60)) min")
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    Stepper(value: $timerVM.breakDuration, in: 60...1800, step: 60) {
                        HStack {
                            Text("Short Break")
                            Spacer()
                            Text("\(Int(timerVM.breakDuration / 60)) min")
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    Stepper(value: $timerVM.longBreakDuration, in: 300...3600, step: 300) {
                        HStack {
                            Text("Long Break")
                            Spacer()
                            Text("\(Int(timerVM.longBreakDuration / 60)) min")
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    Stepper(value: $timerVM.sessionsBeforeLongBreak, in: 2...8) {
                        HStack {
                            Text("Sessions Before Long Break")
                            Spacer()
                            Text("\(timerVM.sessionsBeforeLongBreak)")
                                .foregroundColor(.secondary)
                        }
                    }
                }
                
                // MARK: - Alarm Sounds
                Section(header: Text("ALARM SOUND")) {
                    Picker("Sound", selection: $timerVM.selectedSound) {
                        ForEach(TimerViewModel.AlarmSound.allCases, id: \.self) { sound in
                            Text(sound.rawValue).tag(sound)
                        }
                    }
                    .pickerStyle(.menu)
                    
                    Button("Test Sound") {
                        if let soundID = timerVM.selectedSound.systemSoundID {
                            AudioServicesPlaySystemSound(soundID)
                        }
                    }
                    .disabled(timerVM.selectedSound == .none)
                }
                
                // MARK: - Theme
                Section(header: Text("APPEARANCE")) {
                    Picker("Theme", selection: $timerVM.selectedTheme) {
                        ForEach(TimerViewModel.AppTheme.allCases, id: \.self) { theme in
                            Text(theme.rawValue).tag(theme)
                        }
                    }
                    .pickerStyle(.menu)
                    
                    // Theme preview
                    HStack(spacing: 12) {
                        ForEach([Color.orange, Color.teal, Color.pink, Color.green, Color.cyan], id: \.self) { color in
                            Circle()
                                .fill(color)
                                .frame(width: 30, height: 30)
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                // MARK: - Feedback
                Section(header: Text("FEEDBACK")) {
                    Toggle("Haptic Feedback", isOn: $timerVM.hapticEnabled)
                    
                    Toggle("Auto-start Next Timer", isOn: .constant(true))
                        .disabled(true)
                }
                
                // MARK: - Statistics
                Section(header: Text("STATISTICS")) {
                    StatRow(title: "Completed Sessions", value: "\(timerVM.completedSessions)")
                    StatRow(title: "Current Streak", value: "\(timerVM.currentSessionStreak)/\(timerVM.sessionsBeforeLongBreak)")
                    StatRow(title: "Focus Time Today", value: "\(timerVM.completedSessions * Int(timerVM.workDuration / 60)) min")
                }
                
                // MARK: - About
                Section(header: Text("ABOUT")) {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                    
                    Link("Privacy Policy", destination: URL(string: "https://focustilt.app/privacy")!)
                    Link("Support", destination: URL(string: "mailto:support@focustilt.app")!)
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct StatRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title)
            Spacer()
            Text(value)
                .font(.headline)
                .foregroundColor(.accentColor)
        }
    }
}

// MARK: - Sound Preview Button
struct SoundPreviewButton: View {
    let sound: TimerViewModel.AlarmSound
    @Binding var selectedSound: TimerViewModel.AlarmSound
    
    var body: some View {
        Button(action: {
            selectedSound = sound
            if let soundID = sound.systemSoundID {
                AudioServicesPlaySystemSound(soundID)
            }
        }) {
            HStack {
                Image(systemName: selectedSound == sound ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(selectedSound == sound ? .accentColor : .secondary)
                
                Text(sound.rawValue)
                    .foregroundColor(.primary)
                
                Spacer()
                
                Image(systemName: "speaker.wave.2.fill")
                    .foregroundColor(.secondary)
                    .font(.caption)
            }
        }
    }
}
