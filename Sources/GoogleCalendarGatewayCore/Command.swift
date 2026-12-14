import Foundation

public struct GoogleCalendarGatewayCLI: Sendable {
  public enum Error: Swift.Error, Equatable, Sendable {
    case unknownArgument(String)
  }

  public let arguments: [String]

  public init(arguments: [String]) {
    self.arguments = arguments
  }

  public func run() throws -> String {
    if arguments.contains("--version") {
      return Version.current
    }

    if arguments.contains("--help") || arguments.contains("-h") {
      return usage
    }

    if let firstUnknown = arguments.first(where: { $0.hasPrefix("-") }) {
      throw Error.unknownArgument(firstUnknown)
    }

    return "Hello from google-calendar-gateway-reader"
  }

  public var usage: String {
    """
    Usage: google-calendar-gateway-reader [--help] [--version]
    """
  }
}
