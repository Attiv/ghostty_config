#!/usr/bin/env zsh
# Ghostty Window/Tab Switcher Plugin
# 类似 Warp 的窗口/标签搜索切换功能

# 主函数：列出并切换 Ghostty 窗口/标签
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

    # 获取窗口列表
    local windows_info=$(osascript 2>/dev/null <<'EOF'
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

    # 格式化显示并使用 fzf 选择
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

# 快速创建新窗口并设置标题
ghostty-new-window() {
    local title="${1:-新窗口}"

    osascript 2>/dev/null <<EOF
tell application "Ghostty"
    activate
    -- 创建新窗口的逻辑取决于 Ghostty 的 AppleScript 支持
    -- 这里使用快捷键模拟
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

# 列出所有 Ghostty 窗口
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

# 设置当前窗口标题
ghostty-set-title() {
    local title="${1:-}"

    if [[ -z "$title" ]]; then
        echo "用法: ghostty-set-title <标题>"
        return 1
    fi

    # 使用 OSC 序列设置窗口标题
    printf '\033]0;%s\007' "$title"
    echo "✅ 已设置窗口标题: $title"
}

# 快捷键绑定
# Ctrl+G 然后 S: 切换窗口
bindkey -s '^Gs' 'ghostty-switch\n'

# Ctrl+G 然后 L: 列出窗口
bindkey -s '^Gl' 'ghostty-list\n'

# Ctrl+G 然后 N: 新建窗口
bindkey -s '^Gn' 'ghostty-new-window '

# 别名
alias gs='ghostty-switch'
alias gl='ghostty-list'
alias gn='ghostty-new-window'
alias gt='ghostty-set-title'

# 自动补全
_ghostty_switcher_completion() {
    local -a commands
    commands=(
        'ghostty-switch:搜索并切换 Ghostty 窗口'
        'ghostty-list:列出所有 Ghostty 窗口'
        'ghostty-new-window:创建新窗口并设置标题'
        'ghostty-set-title:设置当前窗口标题'
    )
    _describe 'ghostty commands' commands
}

compdef _ghostty_switcher_completion ghostty-switch
compdef _ghostty_switcher_completion gs

echo "✨ Ghostty Switcher 插件已加载"
echo "   命令: gs (切换) | gl (列表) | gn (新建) | gt (设置标题)"
echo "   快捷键: Ctrl+G S (切换) | Ctrl+G L (列表) | Ctrl+G N (新建)"
