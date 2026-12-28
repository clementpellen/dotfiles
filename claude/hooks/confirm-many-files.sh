#!/bin/bash
# Runs when Claude finishes. If this request changed 5 files or more,
# Claude must show the list and ask whether to keep them.
LIMIT=5

input=$(cat)
session=$(jq -r .session_id <<< "$input")
folder=$(jq -r .cwd <<< "$input")
repo=$(git -C "$folder" rev-parse --show-toplevel 2>/dev/null) || exit 0
cd "$repo" || exit 0

# The files already there the last time Claude finished.
seen="${TMPDIR:-/tmp}/claude-seen-$session"
touch "$seen"

changed=$(git status --porcelain --untracked-files=all | cut -c4- | sort)
new=$(comm -13 "$seen" <(echo "$changed"))
echo "$changed" > "$seen"

count=$(grep -c . <<< "$new")
[ "$count" -lt "$LIMIT" ] && exit 0

jq -n --arg files "$new" --arg count "$count" --arg hook "$(basename "$0")" '{decision: "block", reason: (
  "This request changed many files:\n" + $files + "\n\n" +
  "Write to the user, in this order:\n" +
  "1. \"Le hook " + $hook + " m\u0027a interpelé : cette demande a modifié " + $count + " fichiers.\"\n" +
  "2. The list, with the role of each file in a few words.\n" +
  "3. \"Avais-tu prévu de modifier autant de fichiers (" + $count + " fichiers) ? " +
  "Oui : je les garde. Non : je retire mes changements et on repart de ton feedback.\"\n\n" +
  "Do nothing else until they answer. " +
  "If they say no, undo only your own changes, never theirs.")}'
