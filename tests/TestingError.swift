//
//  GeometryAdditions
//  Created by Maic Lopez Saenz.
//


import Foundation


enum TestingError: LocalizedError, Equatable {

    case anError

    var errorDescription: String? {
        switch self {
        case .anError:
            "A dummy testing error has occurred"
        }
    }
}
