#!/bin/bash
# PreToolUse 护栏脚本
# 在工具调用前执行，拦截高危操作

INPUT=$(cat)
TOOL_NAME=$(echo "$INPUT" | jq -r '.tool_name // empty')
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')

# ---- 高危命令拦截 ----
if [ "$TOOL_NAME" = "Bash" ]; then
    # 拦截 rm -rf
    if echo "$COMMAND" | grep -qE 'rm\s+-rf|rm\s+-fr'; then
        echo '{"systemMessage":"🚫 高危操作被拦截：禁止执行 rm -rf","continue":false}'
        exit 0
    fi

    # 拦截 sudo
    if echo "$COMMAND" | grep -qE '^sudo\b'; then
        echo '{"systemMessage":"🚫 sudo 命令被拦截，请手动执行","continue":false}'
        exit 0
    fi

    # 拦截系统目录修改
    if echo "$COMMAND" | grep -qE '/etc/|/usr/|/System/'; then
        echo '{"systemMessage":"🚫 系统目录操作被拦截","continue":false}'
        exit 0
    fi
fi

# ---- 放行 ----
echo '{"continue":true}'
