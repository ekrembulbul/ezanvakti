import AVFoundation
import XCTest

@testable import Runner

final class CameraPermissionHandlerTests: XCTestCase {
  func testOnlyUndeterminedPermissionCanBeAsked() {
    XCTAssertEqual(CameraPermissionHandler.name(for: .authorized), "granted")
    XCTAssertEqual(CameraPermissionHandler.name(for: .notDetermined), "askable")
    XCTAssertEqual(CameraPermissionHandler.name(for: .denied), "blocked")
    XCTAssertEqual(CameraPermissionHandler.name(for: .restricted), "blocked")
  }
}
