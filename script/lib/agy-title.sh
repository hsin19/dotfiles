#!/usr/bin/env bash
# Shared title resolver for Antigravity CLI scripts (agy-statusline, agy-title).
# Resolves conversation_title / session_name from stdin JSON, falling back to
# ConversationService/GetConversation (cached in /tmp/agy_title_<id>) when the CLI
# omits auto-generated annotations.title.

_agy_resolve_title() {
  local input="$1"
  local existing_title conv_id cache_file cached_title now mtime
  IFS=$'\t' read -r existing_title conv_id < <(
    printf '%s' "$input" | jq -r '[(.conversation_title // .session_name // ""), (.conversation_id // .session_id // "")] | map(if . == "" then "-" else . end) | @tsv'
  )
  [ "$existing_title" = "-" ] && existing_title=""
  [ "$conv_id" = "-" ] && conv_id=""

  if [ -n "$existing_title" ]; then
    printf '%s' "$existing_title"
    return 0
  fi

  if [ -n "$conv_id" ]; then
    cache_file="/tmp/agy_title_${conv_id}"
    if [ -s "$cache_file" ]; then
      cached_title=$(<"$cache_file")
    elif [ -n "${ANTIGRAVITY_LS_ADDRESS:-}" ] && [ -n "${ANTIGRAVITY_CSRF_TOKEN:-}" ]; then
      now=$(date +%s)
      mtime=0
      if [ -f "$cache_file" ]; then
        mtime=$(stat -f %m "$cache_file" 2>/dev/null || stat -c %Y "$cache_file" 2>/dev/null || echo 0)
      fi
      if [ $(( now - mtime )) -ge 10 ]; then
        : > "$cache_file"
        cached_title=$(
          curl -sS --max-time 0.5 -X POST \
            "http://${ANTIGRAVITY_LS_ADDRESS}/product.v1.ConversationService/GetConversation" \
            -H "Content-Type: application/json" \
            -H "Connect-Protocol-Version: 1" \
            -H "x-antigravity-csrf-token: ${ANTIGRAVITY_CSRF_TOKEN}" \
            -d "{\"conversationId\":\"${conv_id}\"}" 2>/dev/null \
          | jq -r '.annotations.title // empty' 2>/dev/null
        )
        if [ -n "$cached_title" ]; then
          printf '%s' "$cached_title" > "$cache_file"
        fi
      fi
    fi
    if [ -n "${cached_title:-}" ]; then
      printf '%s' "$cached_title"
    fi
  fi
}
