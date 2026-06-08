#!/bin/bash
# PostToolUse 护栏脚本
# 在工具调用后执行：日志记录和资源清理

INPUT=$(cat)
TOOL_NAME=$(echo "$INPUT" | jq -r '.tool_name // empty')
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // .tool_response.filePath // empty')
SUCCESS=$(echo "$INPUT" | jq -r '.tool_response.success // false')

# ---- 文件修改后自动格式化 ----
if [ "$TOOL_NAME" = "Write" ] || [ "$TOOL_NAME" = "Edit" ]; then
    if [ "$SUCCESS" = "true" ] && [ -n "$FILE_PATH" ]; then
        # 记录修改日志
        echo "[$(date '+%Y-%m-%d %H:%M:%S')] $TOOL_NAME: $FILE_PATH" >> /tmp/claude-code-file-changes.log
    fi
fi

# ---- 命令执行后日志 ----
if [ "$TOOL_NAME" = "Bash" ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] BASH: $(echo "$INPUT" | jq -r '.tool_input.command')" >> /tmp/claude-code-command-log.log
fi

echo '{"continue":true}'
