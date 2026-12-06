//
//  ReminderSheet.swift
//  ReflectIT
//
//  Small sheet opened by the bell on the home screen:
//  turn the daily reminder on or off, and pick the time.
//

import SwiftUI
import UserNotifications

struct ReminderSheet: View {
    @AppStorage("reminder.enabled") private var enabled = false
    @AppStorage("reminder.hour") private var hour = ReminderScheduler.defaultHour
    @AppStorage("reminder.minute") private var minute = ReminderScheduler.defaultMinute
    @State private var blocked = false

    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL

    /// The time as a Date, for the picker.
    private var time: Binding<Date> {
        Binding(
            get: { Calendar.current.date(from: DateComponents(hour: hour, minute: minute)) ?? .now },
            set: { newValue in
                let parts = Calendar.current.dateComponents([.hour, .minute], from: newValue)
                hour = parts.hour ?? ReminderScheduler.defaultHour
                minute = parts.minute ?? ReminderScheduler.defaultMinute
                if enabled {
                    Task { await ReminderScheduler.schedule(hour: hour, minute: minute) }
                }
            }
        )
    }

    private var switchBinding: Binding<Bool> {
        Binding(get: { enabled }, set: { turn($0) })
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Pengingat harian")
                .appText(.cardTitle)
                .foregroundColor(.secondaryTextColor)
                .accessibilityAddTraits(.isHeader)

            Text("Satu pesan lembut setiap hari, pada jam yang kamu pilih.")
                .appText(.journalSmall)
                .foregroundColor(.secondaryTextColor)

            VStack(spacing: 0) {
                Toggle("Ingatkan aku setiap hari", isOn: switchBinding)
                    .appText(.label)
                    .tint(.primaryTextColor)
                    .padding(.vertical, 12)
                    .frame(minHeight: 44)

                Divider()

                DatePicker("Jam", selection: time, displayedComponents: .hourAndMinute)
                    .appText(.label)
                    .disabled(!enabled)
                    .opacity(enabled ? 1 : 0.5)
                    .padding(.vertical, 12)
                    .frame(minHeight: 44)
            }
            .padding(.horizontal, 16)
            .background(RoundedRectangle(cornerRadius: Layout.cardRadius).fill(Color.white))

            if blocked {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Notifikasi sedang mati. Nyalakan notifikasi di Pengaturan.")
                        .appText(.note)
                        .foregroundColor(.secondaryTextColor)

                    Button("Buka Pengaturan") {
                        if let url = URL(string: UIApplication.openSettingsURLString) {
                            openURL(url)
                        }
                    }
                    .appText(.label)
                    .foregroundColor(.primaryTextColor)
                    .frame(minHeight: 44, alignment: .leading)
                }
            }

            Text("Pesan dibuat di ponselmu. Isinya tidak pernah memuat tulisanmu.")
                .appText(.note)
                .foregroundColor(.secondaryTextColor.opacity(0.8))

            Spacer(minLength: 0)

            PrimaryButton(text: "Selesai") { dismiss() }
        }
        .padding(Layout.margin)
        .background(ScreenBackground(tint: .tintNeutral, height: 220))
        .task { await refreshBlocked() }
    }

    /// Turn the reminder on or off. Asks iOS for permission the first time.
    private func turn(_ on: Bool) {
        Task {
            guard on else {
                enabled = false
                ReminderScheduler.cancel()
                return
            }

            var status = await ReminderScheduler.authorizationStatus()
            if status == .notDetermined {
                _ = await ReminderScheduler.requestAuthorization()
                status = await ReminderScheduler.authorizationStatus()
            }

            let allowed = status == .authorized || status == .provisional || status == .ephemeral
            blocked = !allowed
            enabled = allowed
            if allowed {
                await ReminderScheduler.schedule(hour: hour, minute: minute)
            }
        }
    }

    private func refreshBlocked() async {
        blocked = await ReminderScheduler.authorizationStatus() == .denied
    }
}

#Preview {
    ReminderSheet()
}
