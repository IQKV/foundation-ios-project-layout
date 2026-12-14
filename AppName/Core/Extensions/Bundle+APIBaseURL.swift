//
//  Bundle+APIBaseURL.swift
//  AppName
//

import Foundation

extension Bundle {
    /// The API base URL injected from `Config/*.xcconfig` as the `APIBaseURL` Info.plist key.
    var apiBaseURL: URL? {
        guard let value = object(forInfoDictionaryKey: "APIBaseURL") as? String else { return nil }
        return URL(string: value)
    }
}
