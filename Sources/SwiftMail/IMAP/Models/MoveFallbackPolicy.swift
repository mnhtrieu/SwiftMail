/// Controls whether the public `move` APIs may emulate MOVE.
public enum MoveFallbackPolicy: Sendable {
    /// Preserve the traditional behavior: use MOVE when eligible, otherwise
    /// fall back to COPY, STORE `\Deleted`, and EXPUNGE.
    case copyStoreExpunge

    /// Require the server's MOVE extension and never emit fallback commands.
    case disabled

    /// Send MOVE even when the server does not advertise it, and never emit fallback
    /// commands. For servers known to implement MOVE without listing it (iCloud). A server
    /// that really lacks MOVE answers BAD, which changes nothing on the server.
    case unadvertised
}
