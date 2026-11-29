//
//  AppLinks.swift
//  Asspp
//

import Foundation

/// Where this build of Asspp is developed and released.
enum AppLinks {
    static let repository = URL(string: "https://github.com/tirls/Asspp")!
    static let latestRelease = URL(string: "https://github.com/tirls/Asspp/releases/latest")!

    static func ipatoolCommit(_ revision: String) -> URL? {
        URL(string: "https://github.com/majd/ipatool/commit/\(revision)")
    }
}
