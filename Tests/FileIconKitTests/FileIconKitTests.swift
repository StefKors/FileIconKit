import Testing
import Foundation
@testable import FileIconKit

#if canImport(AppKit)
import AppKit

@Test func effectiveIconForKnownURL() {
    let url = URL(fileURLWithPath: "/Applications")
    let icon = url.effectiveIcon
    #expect(icon != nil)
}

@Test func resolvedIconForKnownURL() {
    let url = URL(fileURLWithPath: "/Applications")
    let icon = url.resolvedIcon
    #expect(icon != nil)
}

@Test func contentAccessDateForKnownURL() {
    let url = URL(fileURLWithPath: "/Applications")
    let date = url.contentAccessDate
    #expect(date != nil)
}
#endif

@Test func stringFileName() {
    let path = "/Users/someone/Documents/report.pdf"
    #expect(path.fileName() == "report")
}

@Test func stringFileExtension() {
    let path = "/Users/someone/Documents/report.pdf"
    #expect(path.fileExtension() == "pdf")
}

@Test func stringFileNameNoExtension() {
    let path = "/Users/someone/Documents/README"
    #expect(path.fileName() == "README")
    #expect(path.fileExtension() == "")
}

@Test func stringFileNameMultipleDots() {
    let path = "/archive.tar.gz"
    #expect(path.fileName() == "archive.tar")
    #expect(path.fileExtension() == "gz")
}
