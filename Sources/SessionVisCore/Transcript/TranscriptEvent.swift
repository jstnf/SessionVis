import Foundation

/// The events one transcript record can yield.
public enum TranscriptEvent: Equatable, Sendable {
    case title(String)
    /// A `custom-title` record: the name the session was given (renamed by the user or the app). Outranks `title`.
    case customTitle(String)
    case relocated(cwd: String)
    case worktree(name: String, branch: String, path: String)
    case userPrompt(text: String)
    case toolUse(id: String, name: String, filePath: String?, description: String?, question: String?, command: String? = nil)
    case toolResult(toolUseId: String, text: String? = nil)
    case assistantText(text: String, endOfTurn: Bool)
    case turnEnded
    /// The user pressed Esc: `[Request interrupted by user…]`.
    case interrupted
    /// The parent's `<task-notification>` record for a background task; `taskId` is the subagent id for Agent tasks.
    case taskNotification(taskId: String, status: String)
    /// One assistant record's token accounting. A response split into several records repeats the id; the last repeat carries the full output count.
    /// `model` is nil when the record names none.
    case usage(messageID: String, model: String?, input: Int, output: Int, cacheRead: Int, cacheCreate: Int)
    /// A `compact_boundary` system record: the context size before and after compaction.
    case compacted(pre: Int, post: Int)
}

public struct TranscriptLine: Equatable, Sendable {
    public var timestamp: Date?
    public var cwd: String?
    public var gitBranch: String?
    public var agentId: String?
    public var event: TranscriptEvent

    public init(timestamp: Date? = nil, cwd: String? = nil, gitBranch: String? = nil, agentId: String? = nil, event: TranscriptEvent) {
        self.timestamp = timestamp; self.cwd = cwd; self.gitBranch = gitBranch; self.agentId = agentId; self.event = event
    }
}
