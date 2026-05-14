import UIKit



struct UserProfile {
    var fullName: String
    var email: String
    var phone: String
    var birthday: String
    
    
    var initials: String {
        let parts = fullName.split(separator: " ")
        return parts.prefix(2).compactMap { $0.first }.map(String.init).joined()
    }
}
