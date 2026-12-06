//
//  ReminderScheduler.swift
//  ReflectIT
//
//  The daily reminder (DECISIONS.md, 20, 22, 23).
//  It is a local notification: made and delivered on the phone, no server.
//  The message is fixed. It never contains what the person wrote.
//

import Foundation
import UserNotifications
import os

enum ReminderScheduler {
    static let identifier = "daily-reminder"
    static let defaultHour = 20
    static let defaultMinute = 0
    static let message = "Ambil waktu sejenak. Ceritakan harimu kepada Tuhan."

    private static let logger = Logger(subsystem: "ReflectIt", category: "Reminder")

    /// What iOS currently allows for this app.
    static func authorizationStatus() async -> UNAuthorizationStatus {
        await UNUserNotificationCenter.current().notificationSettings().authorizationStatus
    }

    /// Shows the iOS permission pop-up (only the first time). Returns true if allowed.
    static func requestAuthorization() async -> Bool {
        do {
            return try await UNUserNotificationCenter.current()
                .requestAuthorization(options: [.alert, .sound])
        } catch {
            logger.error("Notification permission failed: \(error.localizedDescription)")
            return false
        }
    }

    /// Plans one notification every day at this time. Replaces the old one.
    static func schedule(hour: Int, minute: Int) async {
        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: [identifier])

        let content = UNMutableNotificationContent()
        content.title = "ReflectIT"
        content.body = message
        content.sound = .default

        var time = DateComponents()
        time.hour = hour
        time.minute = minute
        let trigger = UNCalendarNotificationTrigger(dateMatching: time, repeats: true)

        do {
            try await center.add(UNNotificationRequest(identifier: identifier, content: content, trigger: trigger))
        } catch {
            logger.error("Could not schedule the reminder: \(error.localizedDescription)")
        }
    }

    static func cancel() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [identifier])
    }
}
