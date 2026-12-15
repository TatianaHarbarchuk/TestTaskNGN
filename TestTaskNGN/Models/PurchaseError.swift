import Foundation

enum PurchaseError: Error, Equatable {
    case cancelled
    case network
    case paymentNotAllowed
    case productUnavailable
    case unknown

    var message: String {
        switch self {
        case .cancelled:
            return ""
        case .network:
            return "Please check your internet connection and try again."
        case .paymentNotAllowed:
            return "Purchases are not allowed on this device."
        case .productUnavailable:
            return "This plan is not available right now. Please try again later."
        case .unknown:
            return "Something went wrong. Please try again."
        }
    }
}
