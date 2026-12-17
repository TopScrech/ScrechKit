import Foundation
import OSLog

@available(iOS 16, macOS 13, tvOS 16, watchOS 9, *)
public func timeSinceISO(_ date: String) -> LocalizedStringKey {
    let formatter = ISO8601DateFormatter()
    
    guard let date = formatter.date(from: date) else {
        Logger().warning("Couldn't parse date: \(date)")
        return "-"
    }
    
    return timeSinceISO(date)
}

/// Localized by the system, e.g. "5 minutes ago" or "5 минут назад"
@available(iOS 16, macOS 13, tvOS 16, watchOS 9, *)
public func timeSinceISO(_ date: Date) -> LocalizedStringKey {
    LocalizedStringKey(relativeTimeString(date))
}

@available(iOS 16, macOS 13, tvOS 16, watchOS 9, *)
func relativeTimeString(_ date: Date, now: Date = .now, locale: Locale = .current) -> String {
    let formatter = RelativeDateTimeFormatter()
    formatter.locale = locale
    formatter.unitsStyle = .full
    formatter.dateTimeStyle = .named
    
    let sinceNowSeconds = Int(now.timeIntervalSince(date))
    
    guard sinceNowSeconds > 1 else {
        return formatter.localizedString(from: DateComponents(second: 0))
    }
    
    guard sinceNowSeconds > 60 else {
        return formatter.localizedString(from: DateComponents(second: -sinceNowSeconds))
    }
    
    let sinceNowMinutes = sinceNowSeconds / 60
    guard sinceNowMinutes > 60 else {
        return formatter.localizedString(from: DateComponents(minute: -sinceNowMinutes))
    }
    
    let sinceNowHours = sinceNowMinutes / 60
    guard sinceNowHours > 24 else {
        return formatter.localizedString(from: DateComponents(hour: -sinceNowHours))
    }
    
    return formatter.localizedString(from: DateComponents(day: -(sinceNowHours / 24)))
}
