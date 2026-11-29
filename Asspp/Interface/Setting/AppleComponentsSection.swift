//
//  AppleComponentsSection.swift
//  Asspp
//

import SwiftUI

/// Progress bar for the first-time download of the Apple components.
struct AppleComponentsProgress: View {
    let status: IPATool.AssetsStatus
    let bytesPerSecond: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            ProgressView(value: status.fetched > 0 ? status.fraction : nil)
            Text(detail)
                .font(.footnote.monospacedDigit())
                .foregroundStyle(.secondary)
        }
    }

    private var detail: String {
        let fetched = Self.bytes(status.fetched)
        let expected = Self.bytes(status.expected)
        guard status.fetched > 0 else {
            return String(localized: "Preparing Apple components…")
        }
        var text = String(localized: "\(fetched) of about \(expected)")
        if bytesPerSecond > 0 {
            text += " · " + String(localized: "\(Self.bytes(Int64(bytesPerSecond)))/s")
        }
        return text
    }

    static func bytes(_ count: Int64) -> String {
        ByteCountFormatter.string(fromByteCount: count, countStyle: .file)
    }
}

/// Settings section: whether the Apple components are on this device, their
/// size, a button to download them ahead of the first sign-in, and progress.
struct AppleComponentsSection: View {
    @State private var model = AppleComponents.shared

    var body: some View {
        Section {
            LabeledContent("Status") {
                Text(statusText)
            }
            if let status = model.status, status.cacheBytes > 0 {
                LabeledContent("Size on Disk") {
                    Text(AppleComponentsProgress.bytes(status.cacheBytes))
                }
            }
            if model.isDownloading, let status = model.status {
                AppleComponentsProgress(status: status, bytesPerSecond: model.bytesPerSecond)
            } else if model.status?.cached == false {
                Button("Download Now") {
                    Task { await model.prepare() }
                }
            }
            if let error = model.lastError {
                Text(error)
                    .font(.footnote)
                    .foregroundStyle(.red)
                    .textSelection(.enabled)
            }
        } header: {
            Text("Apple Components")
        } footer: {
            Text("ipatool needs these Apple components to pass the App Store's device checks. They download once (about 175 MB) on the first sign-in; download them here on Wi-Fi to skip the wait. iOS may remove them when storage is low, and they download again when needed.")
        }
        .onAppear { model.beginObserving() }
        .onDisappear { model.endObserving() }
    }

    private var statusText: String {
        guard let status = model.status else {
            return String(localized: "Unknown")
        }
        if model.isDownloading {
            return String(localized: "Downloading…")
        }
        if status.loaded {
            return String(localized: "Ready")
        }
        if status.cached {
            return String(localized: "Downloaded")
        }
        return String(localized: "Not Downloaded")
    }
}
