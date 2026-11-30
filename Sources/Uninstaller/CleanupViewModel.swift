import Foundation
import SwiftUI
import UninstallerCore

@MainActor
final class CleanupViewModel: ObservableObject {
    @Published var groups: [CleanupGroup] = []
    @Published var isScanning = false
    @Published var hasScanned = false
    @Published var statusMessage: String?

    private let libraryRoot = FileManager.default.homeDirectoryForCurrentUser
        .appendingPathComponent("Library", isDirectory: true)
    private let sizer = SizeCalculator()
    private var scanGeneration = 0

    var selectedItems: [RemovableItem] { groups.flatMap { $0.items.filter(\.isSelected) } }
    var selectedCount: Int { selectedItems.count }
    var selectedBytes: Int64 { selectedItems.reduce(0) { $0 + ($1.sizeBytes ?? 0) } }
    var reclaimableBytes: Int64 { groups.reduce(0) { $0 + $1.totalBytes } }

    func scan() async {
        scanGeneration &+= 1
        let generation = scanGeneration
        isScanning = true
        defer {
            if scanGeneration == generation {
                isScanning = false
                hasScanned = true
            }
        }
        statusMessage = nil

        let root = libraryRoot
        let installed = await Task.detached { AppScanner().installedBundleIDs() }.value
        guard scanGeneration == generation else { return }
        let scanned = await Task.detached {
            CleanupScanner().scan(installedBundleIDs: installed, libraryRoot: root)
        }.value
        guard scanGeneration == generation else { return }
        groups = scanned                        // render immediately

        // Stream sizes in without clobbering checkbox toggles made while sizing.
        let allURLs = scanned.flatMap { $0.items.map(\.url) }
        let sizer = self.sizer
        let sizes = await Task.detached { await sizer.sizes(of: allURLs) }.value
        guard scanGeneration == generation else { return }
        for g in groups.indices {
            for i in groups[g].items.indices {
                if let bytes = sizes[groups[g].items[i].url] {
                    groups[g].items[i].sizeBytes = bytes
                }
            }
            // Largest first within each group.
            groups[g].items.sort { ($0.sizeBytes ?? 0) > ($1.sizeBytes ?? 0) }
        }
    }

    func toggle(_ item: RemovableItem) {
        for g in groups.indices {
            if let i = groups[g].items.firstIndex(where: { $0.id == item.id }) {
                groups[g].items[i].isSelected.toggle()
                return
            }
        }
    }

    func setGroup(_ groupID: String, on: Bool) {
        guard let g = groups.firstIndex(where: { $0.id == groupID }) else { return }
        for i in groups[g].items.indices { groups[g].items[i].isSelected = on }
    }

    func clean() async {
        let items = selectedItems
        guard !items.isEmpty else { return }
        scanGeneration &+= 1
        isScanning = false
        let urls = items.map(\.url)
        let results = await Task.detached { Remover().trash(urls) }.value
        let ok = results.filter(\.succeeded).count
        let failed = results.count - ok
        statusMessage = failed == 0
            ? "Moved \(ok) item\(ok == 1 ? "" : "s") to the Trash."
            : "Moved \(ok) to the Trash, \(failed) could not be removed (permission)."
        await scan()
    }
}
