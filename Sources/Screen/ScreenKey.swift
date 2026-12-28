import Foundation

/// А screen key that can be used to search for a container in the container hierarchy.
///
/// Usually you don't need to create an instance of this type.
/// It can be obtained from the `key` property of the `Screen` protocol.
///
/// - SeeAlso: `Screen`.
/// - SeeAlso: `ScreenKeyedContainer`.
public struct ScreenKey: Hashable, CustomStringConvertible {

    /// Screen name.
    public let name: String

    /// Screen traits that are used to distinguish screens with the same name.
    public let traits: Set<AnyHashable>

    /// A diagnostic description. Only the name and traits determine screen identity.
    public let description: String

    /// Creates a screen key.
    ///
    /// - Parameters:
    ///   - name: Screen name.
    ///   - traits: Screen traits that are used to distinguish screens with the same name.
    public init(name: String, traits: Set<AnyHashable> = []) {
        self.name = name
        self.traits = traits
        let traits = self.traits.map { $0.base }
        description = traits.isEmpty
            ? name
            : "\(name)(\(traits))"
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(name)
        hasher.combine(traits)
    }
}

extension ScreenKey: Equatable {

    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.name == rhs.name && lhs.traits == rhs.traits
    }
}
