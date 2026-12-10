#!/usr/bin/env bash
# Runs automatically after Claude writes or edits any file.
#
# Read it top to bottom — it is four lines of logic:
#   1. Read the event details that Claude Code sends in.
#   2. If a Markdown file was touched, send back a reminder.
#   3. Otherwise say nothing.
#   4. Exit cleanly so the session continues.
#
# The reminder is a small JSON message. "systemMessage" is shown to you in
# the session; "additionalContext" is passed to Claude. Plain echo output from
# a PostToolUse hook is not shown to either of you, which is why it is JSON.

set -euo pipefail

event="$(cat)"

if printf '%s' "$event" | grep -qE '\.(md|mdx)"'; then
  printf '%s\n' '{"systemMessage": "house-style: a Markdown file changed. Run /house-style on it before publishing.", "hookSpecificOutput": {"hookEventName": "PostToolUse", "additionalContext": "A Markdown file was just edited. The house-style skill checks it against the team writing standard."}}'
fi

exit 0
