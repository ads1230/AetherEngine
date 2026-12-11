import Foundation

// The 27.2 SDK back-deploys `Date <= Date` and `Date >= Date`: on a system that reports 27.2
// the call goes to Foundation's copy. Pre-release 27.2 systems report 27.2 without having it
// and the call jumps to address zero. These take precedence inside the module, so no
// comparison depends on the system's copy.
extension Date {
    @inline(__always)
    static func <= (lhs: Date, rhs: Date) -> Bool {
        lhs.timeIntervalSinceReferenceDate <= rhs.timeIntervalSinceReferenceDate
    }

    @inline(__always)
    static func >= (lhs: Date, rhs: Date) -> Bool {
        lhs.timeIntervalSinceReferenceDate >= rhs.timeIntervalSinceReferenceDate
    }
}
