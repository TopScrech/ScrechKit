import Testing
@testable import ScrechKit

struct DateTests {
    @Test func testFormatISOString() {
        let date = "2004-05-12T11:08:37+0100"
        let result = formatISO(date)
        
        #expect(result == "May 12, 2004")
    }
    
    @Test func testFormatISODate() throws {
        let calendar = Calendar(identifier: .gregorian)
        
        let date = try #require(calendar.date(from: DateComponents(
            year: 2004,
            month: 5,
            day: 12
        )))
        
        let result = formatISO(date)
        let expected = date.formatted(date: .abbreviated, time: .omitted)
        
        #expect(result == expected)
    }
    
    @Test func testRelativeTimeKeepsDays() {
        let now = Date(timeIntervalSince1970: 1_000_000_000)
        let date = now.addingTimeInterval(-84 * 24 * 60 * 60)
        
        #expect(relativeTimeString(date, now: now, locale: Locale(identifier: "en")) == "84 days ago")
        #expect(relativeTimeString(date, now: now, locale: Locale(identifier: "ru")) == "84 дня назад")
    }
    
    @Test func testRelativeTimeMinutes() {
        let now = Date(timeIntervalSince1970: 1_000_000_000)
        let date = now.addingTimeInterval(-5 * 60)
        
        #expect(relativeTimeString(date, now: now, locale: Locale(identifier: "en")) == "5 minutes ago")
        #expect(relativeTimeString(date, now: now, locale: Locale(identifier: "de")) == "vor 5 Minuten")
    }
}
