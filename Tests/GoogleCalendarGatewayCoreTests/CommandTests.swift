import Testing
@testable import GoogleCalendarGatewayCore

@Test func commandReportsVersion() throws {
  let command = GoogleCalendarGatewayCLI(arguments: ["--version"])
  #expect(try command.run() == Version.current)
}

@Test func commandReportsUsage() throws {
  let command = GoogleCalendarGatewayCLI(arguments: ["--help"])
  #expect(try command.run().contains("Usage: google-calendar-gateway-reader"))
}

@Test func commandRejectsUnknownFlags() throws {
  let command = GoogleCalendarGatewayCLI(arguments: ["--unknown"])
  do {
    _ = try command.run()
    Issue.record("Expected an unknown argument error")
  } catch GoogleCalendarGatewayCLI.Error.unknownArgument(let argument) {
    #expect(argument == "--unknown")
  } catch {
    Issue.record("Unexpected error: \(error)")
  }
}
