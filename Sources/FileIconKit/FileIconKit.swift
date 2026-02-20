#if canImport(AppKit)
import AppKit

extension URL {
    /// The effective icon for this file URL, as determined by the system.
    public var effectiveIcon: NSImage? {
        try? self.resourceValues(forKeys: [.effectiveIconKey]).effectiveIcon as? NSImage
    }

    /// A custom icon set on this file URL, if any.
    public var customIcon: NSImage? {
        try? self.resourceValues(forKeys: [.customIconKey]).customIcon
    }

    /// Returns the custom icon if available, falling back to the effective icon.
    public var resolvedIcon: NSImage? {
        self.customIcon ?? self.effectiveIcon
    }

    /// The date the file at this URL was last accessed.
    public var contentAccessDate: Date? {
        try? self.resourceValues(forKeys: [.contentAccessDateKey]).contentAccessDate
    }
}
#endif

extension String {
    /// Extracts the file name (without extension) from a path string.
    public func fileName() -> String {
        URL(fileURLWithPath: self).deletingPathExtension().lastPathComponent
    }

    /// Extracts the file extension from a path string.
    public func fileExtension() -> String {
        URL(fileURLWithPath: self).pathExtension
    }
}
