#!/usr/bin/env bash
# Shared title resolver for Antigravity CLI scripts (agy-statusline, agy-title).
# Resolves conversation_title / session_name from stdin JSON, falling back to
# ~/.gemini/antigravity-cli/annotations/<id>.pbtxt (where agy writes auto-generated
# titles without syncing them into statusLine/title stdin JSON), and finally to
# ConversationService/GetConversation if LS env vars are present.

_agy_resolve_title() {
    local input="$1"
    local existing_title conv_id pbtxt raw_title decoded
    IFS=$'\t' read -r existing_title conv_id < <(
        printf '%s' "$input" | jq -r '[(.conversation_title // .session_name // ""), (.conversation_id // .session_id // "")] | map(if . == "" then "-" else . end) | @tsv'
    )
    [ "$existing_title" = "-" ] && existing_title=""
    [ "$conv_id" = "-" ] && conv_id=""

    if [ -n "$existing_title" ]; then
        printf '%s' "$existing_title"
        return 0
    fi

    if [ -z "$conv_id" ]; then
        return 0
    fi

    pbtxt="${HOME}/.gemini/antigravity-cli/annotations/${conv_id}.pbtxt"
    if [ -f "$pbtxt" ]; then
        raw_title=$(sed -n 's/^title:[[:space:]]*//p' "$pbtxt" | head -n 1)
        if [ -n "$raw_title" ]; then
            decoded=$(printf '%s' "$raw_title" | jq -r . 2>/dev/null)
            if [ -n "$decoded" ]; then
                printf '%s' "$decoded"
            else
                printf '%s' "$raw_title" | sed 's/^"//;s/"$//'
            fi
            return 0
        fi
    fi

    if [ -n "${ANTIGRAVITY_LS_ADDRESS:-}" ] && [ -n "${ANTIGRAVITY_CSRF_TOKEN:-}" ]; then
        curl -sS --max-time 0.5 -X POST \
            "http://${ANTIGRAVITY_LS_ADDRESS}/product.v1.ConversationService/GetConversation" \
            -H "Content-Type: application/json" \
            -H "Connect-Protocol-Version: 1" \
            -H "x-antigravity-csrf-token: ${ANTIGRAVITY_CSRF_TOKEN}" \
            -d "{\"conversationId\":\"${conv_id}\"}" 2>/dev/null \
            | jq -r '.annotations.title // empty' 2>/dev/null
    fi
}
