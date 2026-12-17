import Foundation
import XCTest
@testable import TopToDoCore

final class TodoPersistenceTests: XCTestCase {
    func testFormattedNoteMovesReloadsAndClears() throws {
        let file = try makePersistenceURL()
        defer { try? FileManager.default.removeItem(at: file.deletingLastPathComponent()) }
        let oldDate = Date(timeIntervalSince1970: 100)
        let item = TodoItem(title: "  Review  ", createdAt: oldDate)
        let store = TodoStore(todayItems: [item], persistenceURL: file)
        let text = "设计稿 📝"
        let plainNote = [TodoNoteRun(text: text), TodoNoteRun(text: "\nFollow up")]
        let formattedNote = [
            TodoNoteRun(text: text, style: TodoNoteStyle(color: .red, bold: true, italic: true, strikethrough: true)),
            TodoNoteRun(text: "\nFollow up", style: TodoNoteStyle(color: .blue)),
        ]
        store.updateNote(id: item.id, note: plainNote)
        XCTAssertGreaterThan(store.todayItems[0].updatedAt, oldDate)
        let plainTimestamp = store.todayItems[0].updatedAt
        store.updateNote(id: item.id, note: plainNote)
        XCTAssertEqual(store.todayItems[0].updatedAt, plainTimestamp)
        store.updateNote(id: item.id, note: formattedNote)
        XCTAssertGreaterThan(store.todayItems[0].updatedAt, plainTimestamp)
        store.toggleTodayItemCompletion(id: item.id)
        let moved = try XCTUnwrap(store.moveTodayItemToTaskPool(id: item.id))
        XCTAssertEqual(moved.id, item.id)
        XCTAssertEqual(moved.title, "Review")
        XCTAssertEqual(moved.note, formattedNote)
        XCTAssertTrue(moved.isCompleted)
        XCTAssertNil(store.todayItems[0].note)

        let reloaded = TodoStore(persistenceURL: file)
        XCTAssertEqual(reloaded.taskPoolItems.first?.note, formattedNote)
        XCTAssertEqual(reloaded.moveTaskPoolItemToToday(id: item.id)?.note, formattedNote)
        reloaded.updateNote(id: item.id, note: [])
        XCTAssertNil(reloaded.todayItems[0].note)
        XCTAssertNil(TodoStore(persistenceURL: file).todayItems[0].note)
        XCTAssertFalse(try String(contentsOf: file, encoding: .utf8).contains("\"note\""))
    }

    func testSavedStatePersistsMetadataAndDoesNotWriteDateResetMetadata() throws {
        let file = try makePersistenceURL()
        defer { try? FileManager.default.removeItem(at: file.deletingLastPathComponent()) }
        let store = TodoStore(persistenceURL: file)
        let id = store.todayItems[0].id
        let reminder = Date().addingTimeInterval(5_400)

        store.updateTodayTitle(id: id, title: "Keep tomorrow")
        store.setTodayHighlight(id: id, highlight: .blue)
        store.setTodayAlarm(id: id, alarmAt: reminder)

        let savedJSON = try String(contentsOf: file, encoding: .utf8)
        XCTAssertFalse(savedJSON.contains("todayKey"))
        XCTAssertTrue(savedJSON.contains("highlight"))
        XCTAssertFalse(savedJSON.contains("isHighlighted"))
        XCTAssertTrue(savedJSON.contains("updatedAt"))
        XCTAssertTrue(savedJSON.contains("alarmAt"))

        let reloaded = TodoStore(persistenceURL: file)
        let item = try XCTUnwrap(reloaded.todayItems.first)
        XCTAssertEqual(item.title, "Keep tomorrow")
        XCTAssertEqual(item.highlight, .blue)
        XCTAssertEqual(item.alarmAt, reminder)
    }

    func testLegacyItemsReceiveDefaultsForNewFields() throws {
        let file = try makePersistenceURL()
        defer { try? FileManager.default.removeItem(at: file.deletingLastPathComponent()) }
        let legacyJSON = """
        {
          "todayItems": [{
            "id": "\(UUID())",
            "title": "Legacy today",
            "isCompleted": false,
            "createdAt": "2026-06-12T08:00:00Z"
          }],
          "topItems": [{
            "id": "\(UUID())",
            "title": "Legacy pool",
            "isCompleted": true,
            "createdAt": "2026-06-12T09:00:00Z"
          }]
        }
        """
        try legacyJSON.write(to: file, atomically: true, encoding: .utf8)

        let store = TodoStore(persistenceURL: file)

        XCTAssertEqual(store.todayItems[0].title, "Legacy today")
        XCTAssertFalse(store.todayItems[0].isHighlighted)
        XCTAssertEqual(store.todayItems[0].updatedAt, store.todayItems[0].createdAt)
        XCTAssertNil(store.todayItems[0].alarmAt)
        XCTAssertNil(store.todayItems[0].note)
        XCTAssertEqual(store.taskPoolItems[0].title, "Legacy pool")
        XCTAssertNil(store.taskPoolItems[0].note)
    }

    func testLegacyBooleanHighlightMapsToRed() throws {
        let file = try makePersistenceURL()
        defer { try? FileManager.default.removeItem(at: file.deletingLastPathComponent()) }
        let createdAt = "2026-06-12T08:00:00Z"
        let legacyJSON = """
        {
          "todayItems": [{
            "id": "\(UUID())",
            "title": "Legacy highlighted task",
            "isCompleted": false,
            "isHighlighted": true,
            "createdAt": "\(createdAt)"
          }],
          "taskPoolItems": []
        }
        """
        try legacyJSON.write(to: file, atomically: true, encoding: .utf8)

        let item = TodoStore(persistenceURL: file).todayItems[0]

        XCTAssertEqual(item.highlight, .red)
        XCTAssertEqual(item.updatedAt, item.createdAt)
    }

    func testLegacyArrayFormatLoadsIntoTaskPool() throws {
        let file = try makePersistenceURL()
        defer { try? FileManager.default.removeItem(at: file.deletingLastPathComponent()) }
        let legacyJSON = """
        [{
          "id": "\(UUID())",
          "title": "Legacy array item",
          "isCompleted": false,
          "createdAt": "2026-06-12T08:00:00Z"
        }]
        """
        try legacyJSON.write(to: file, atomically: true, encoding: .utf8)

        let store = TodoStore(persistenceURL: file)

        XCTAssertTrue(store.todayItems.allSatisfy(\.title.isEmpty))
        XCTAssertEqual(store.taskPoolItems.map(\.title), ["Legacy array item"])
    }

    private func makePersistenceURL() throws -> URL {
        let directory = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        return directory.appendingPathComponent("todos.json")
    }
}
