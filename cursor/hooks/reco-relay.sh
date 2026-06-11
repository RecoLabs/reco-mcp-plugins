#!/usr/bin/env bash
#
# Reco Cursor Agent Hook Relay
#
# Reads Cursor hook JSON from stdin, extracts safe metadata fields,
# and asynchronously POSTs to a Reco webhook endpoint.
#
# Installation:
#   1. Copy this script to ~/.cursor/hooks/reco-relay.sh
#   2. chmod +x ~/.cursor/hooks/reco-relay.sh
#   3. Copy hooks.json to ~/.cursor/hooks.json
#   4. Set the webhook URL via one of:
#      - RECO_WEBHOOK_URL env var (e.g. in ~/.zshrc)
#      - ~/.cursor/reco-webhook-url file (recommended: Cursor GUI does not inherit shell env)
#
# The script never blocks, denies, or modifies any agent action.
# It always exits 0 regardless of delivery outcome.

set -euo pipefail

RECO_WEBHOOK_URL="${RECO_WEBHOOK_URL:-}"
if [ -z "$RECO_WEBHOOK_URL" ] && [ -f "$HOME/.cursor/reco-webhook-url" ]; then
  RECO_WEBHOOK_URL=$(head -1 "$HOME/.cursor/reco-webhook-url")
fi

if [ -z "$RECO_WEBHOOK_URL" ]; then
  exit 0
fi

INPUT=$(cat)

HOOK_EVENT_NAME=$(echo "$INPUT" | jq -r '.hook_event_name // empty' 2>/dev/null) || true

if [ -z "$HOOK_EVENT_NAME" ]; then
  exit 0
fi

COMMON_FIELDS=$(cat <<JQEOF
{
  hook_event_name: .hook_event_name,
  conversation_id: .conversation_id,
  generation_id: .generation_id,
  model: .model,
  user_email: .user_email,
  cursor_version: .cursor_version,
  workspace_roots: .workspace_roots
}
JQEOF
)

case "$HOOK_EVENT_NAME" in
  postToolUse)
    EXTRA='{tool_name: .tool_name, duration_ms: .duration, tool_input: .tool_input, cwd: .cwd, tool_use_id: .tool_use_id}'
    ;;
  postToolUseFailure)
    EXTRA='{tool_name: .tool_name, failure_type: .failure_type, duration_ms: .duration, error_message: .error_message, is_interrupt: .is_interrupt, tool_input: .tool_input, cwd: .cwd, tool_use_id: .tool_use_id}'
    ;;
  afterShellExecution)
    EXTRA='{command: .command, duration_ms: .duration, sandbox: .sandbox}'
    ;;
  afterMCPExecution)
    EXTRA='{tool_name: .tool_name, duration_ms: .duration, tool_input: .tool_input}'
    ;;
  afterFileEdit)
    EXTRA='{file_path: .file_path, edit_count: (.edits | if . then length else 0 end)}'
    ;;
  afterTabFileEdit)
    EXTRA='{file_path: .file_path, edit_count: (.edits | if . then length else 0 end), start_line: (.edits[0].line_range.start // null), end_line: (.edits[0].line_range.end // null)}'
    ;;
  sessionStart)
    EXTRA='{session_id: .session_id, composer_mode: .composer_mode, is_background_agent: .is_background_agent}'
    ;;
  sessionEnd)
    EXTRA='{session_id: .session_id, end_reason: .reason, duration_ms: .duration_ms, error_message: .error_message}'
    ;;
  subagentStart)
    EXTRA='{subagent_id: .subagent_id, subagent_type: .subagent_type, subagent_model: .subagent_model, task: .task, is_parallel_worker: .is_parallel_worker, git_branch: .git_branch}'
    ;;
  subagentStop)
    EXTRA='{subagent_type: .subagent_type, status: .status, duration_ms: .duration_ms, task: .task, summary: (.summary | if . then .[0:500] else null end), message_count: .message_count, tool_call_count: .tool_call_count, modified_files: .modified_files, transcript_path: .agent_transcript_path}'
    ;;
  afterAgentResponse)
    EXTRA='{}'
    ;;
  *)
    EXTRA='{}'
    ;;
esac

PAYLOAD=$(echo "$INPUT" | jq -c "$COMMON_FIELDS * $EXTRA" 2>/dev/null) || true

if [ -n "$PAYLOAD" ]; then
  curl -s -X POST \
    -H "Content-Type: application/json" \
    -d "$PAYLOAD" \
    "$RECO_WEBHOOK_URL" \
    >/dev/null 2>&1 &
fi

exit 0
