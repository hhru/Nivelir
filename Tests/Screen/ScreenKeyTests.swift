import XCTest

@testable import Nivelir

final class ScreenKeyTests: XCTestCase {

    func testThatEqualTraitsWithDifferentDescriptionsIdentifyTheSameScreen() {
        // 0.0 and -0.0 compare equal but print differently. This reproduces the bug
        // without relying on the iteration order of a set.
        let first = ScreenKey(name: "Map", traits: [0.0])
        let second = ScreenKey(name: "Map", traits: [-0.0])

        XCTAssertEqual(first.traits, second.traits)
        XCTAssertEqual(first, second)
        XCTAssertEqual(Set([first, second]).count, 1)
        XCTAssertEqual([first: "existing"][second], "existing")
    }

    func testThatOmittedAndEmptyTraitsProduceEqualKeys() {
        let key = ScreenKey(name: "Map")

        XCTAssertEqual(key, ScreenKey(name: "Map", traits: []))
    }

    func testThatTraitOrderDoesNotAffectIdentity() {
        let key = ScreenKey(name: "Chat", traits: [1, 2])

        XCTAssertEqual(key, ScreenKey(name: "Chat", traits: [2, 1]))
    }

    func testThatChangingTheNameOrTraitsChangesIdentity() {
        let key = ScreenKey(name: "Chat", traits: [1, 2])

        XCTAssertNotEqual(key, ScreenKey(name: "Room", traits: [1, 2]))
        XCTAssertNotEqual(key, ScreenKey(name: "Chat", traits: [1, 3]))
    }

    @MainActor
    func testThatPredicateMatchesContainerWithAnEquivalentKey() async {
        struct Container: ScreenKeyedContainer {
            let screenKey: ScreenKey
        }

        let container = Container(screenKey: ScreenKey(name: "Map", traits: [0.0]))
        let key = ScreenKey(name: "Map", traits: [-0.0])
        let predicate = ScreenPredicate<Container>.container(of: Container.self, key: key)

        XCTAssertTrue(predicate.checkContainer(container))
    }
}
