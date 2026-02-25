#!/usr/bin/env zsh
# Ghostty Window Switcher - 应用修复

echo "🔧 应用 Ghostty Window Switcher 修复..."
echo ""

# 1. 清除旧的函数定义
echo "1. 清除旧的函数定义..."
unfunction ghostty-switch ghostty-list ghostty-new-window ghostty-set-title 2>/dev/null
unalias gs gl gn gt 2>/dev/null

# 2. 重新定义 ghostty-switch 函数（修复版）
echo "2. 重新定义 ghostty-switch 函数..."

ghostty-switch() {
    # 检查依赖
    if ! command -v fzf &> /dev/null; then
        echo "❌ 需要安装 fzf: brew install fzf"
        return 1
    fi

    # 检查 Ghostty 是否运行
    if ! ps aux | grep -i "[g]hostty" > /dev/null 2>&1; then
        echo "❌ Ghostty 未运行"
        return 1
    fi

    # 获取窗口列表（修复：移除 windowID）
    local windows_info
    windows_info=$(osascript 2>/dev/null <<'EOF'
tell application "System Events"
    if not (exists process "ghostty") then
        return ""
    end if

    tell process "ghostty"
        set output to ""
        set windowCount to count of windows

        repeat with i from 1 to windowCount
            try
                set w to window i
                set windowName to name of w

                -- 格式: 窗口索引|窗口标题
                set output to output & i & "|" & windowName & linefeed
            end try
        end repeat

        return output
    end tell
end tell
EOF
    )

    if [[ -z "$windows_info" ]]; then
        echo "❌ 无法获取 Ghostty 窗口信息"
        return 1
    fi

    # 格式化显示并使用 fzf 选择（修复：使用 $2 而不是 $3）
    local selected=$(echo "$windows_info" | \
        awk -F'|' '{printf "[窗口 %s] %s\n", $1, $2}' | \
        fzf --prompt="🔍 搜索 Ghostty 窗口: " \
            --height=50% \
            --border=rounded \
            --preview-window=hidden \
            --header="↑↓ 导航 | Enter 切换 | Esc 取消" \
            --color="border:#89b4fa,prompt:#f5c2e7,pointer:#f38ba8" \
            --pointer="▶" \
            --marker="✓")

    if [[ -z "$selected" ]]; then
        return 0
    fi

    # 提取窗口索引
    local window_index=$(echo "$selected" | grep -oE '\[窗口 [0-9]+\]' | grep -oE '[0-9]+')

    if [[ -n "$window_index" ]]; then
        # 切换到选中的窗口
        osascript 2>/dev/null <<EOF
tell application "System Events"
    tell process "ghostty"
        set frontmost to true
        try
            perform action "AXRaise" of window $window_index
            set focused of window $window_index to true
        end try
    end tell
end tell
EOF
        echo "✅ 已切换到窗口 $window_index"
    fi
}

# 3. 重新定义其他函数
ghostty-list() {
    osascript 2>/dev/null <<'EOF'
tell application "System Events"
    if not (exists process "ghostty") then
        return "Ghostty 未运行"
    end if

    tell process "ghostty"
        set windowCount to count of windows
        set output to "📋 Ghostty 窗口列表 (共 " & windowCount & " 个):" & linefeed & linefeed

        repeat with i from 1 to windowCount
            try
                set w to window i
                set windowName to name of w
                set output to output & "  [" & i & "] " & windowName & linefeed
            end try
        end repeat

        return output
    end tell
end tell
EOF
}

ghostty-new-window() {
    local title="${1:-新窗口}"

    osascript 2>/dev/null <<EOF
tell application "Ghostty"
    activate
end tell

tell application "System Events"
    tell process "ghostty"
        keystroke "n" using {command down}
        delay 0.5
        keystroke "t" using {command down, shift down}
        delay 0.3
        keystroke "$title"
        keystroke return
    end tell
end tell
EOF

    echo "✅ 已创建新窗口: $title"
}

ghostty-set-title() {
    local title="${1:-}"

    if [[ -z "$title" ]]; then
        echo "用法: ghostty-set-title <标题>"
        return 1
    fi

    printf '\033]0;%s\007' "$title"
    echo "✅ 已设置窗口标题: $title"
}

# 4. 设置别名
alias gs='ghostty-switch'
alias gl='ghostty-list'
alias gn='ghostty-new-window'
alias gt='ghostty-set-title'

echo "✅ 修复已应用！"
echo ""
echo "现在可以使用以下命令："
echo "  gs              搜索并切换窗口"
echo "  gl              列出所有窗口"
echo "  gn \"标题\"       创建新窗口"
echo "  gt \"标题\"       设置窗口标题"
echo ""
