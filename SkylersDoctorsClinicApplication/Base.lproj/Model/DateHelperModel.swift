import Foundation
 
struct DateHelper {
    static func makeDate(offset: Int, hour: Int, minute: Int) -> Date {
        let cal  = Calendar.current
        var comps = cal.dateComponents([.year, .month, .day], from: Date())
        comps.day    = (comps.day ?? 0) + offset
        comps.hour   = hour
        comps.minute = minute
        return cal.date(from: comps) ?? Date()
    }
 
    static func formattedDate(_ date: Date, format: String = "MMM dd, yyyy") -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        return formatter.string(from: date)
    }
}
 
