#!/usr/bin/env bash
# Ghostty Window Switcher - 新用户一键安装脚本
# 适用于从零开始的完整安装

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 打印带颜色的消息
print_info() {
    echo -e "${BLUE}ℹ${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_header() {
    echo ""
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║                                                              ║"
    echo "║     🚀 Ghostty Window Switcher - 一键安装 🚀                ║"
    echo "║                                                              ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
    echo ""
}

# 检查命令是否存在
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# 检查 Ghostty 是否安装
check_ghostty() {
    print_info "检查 Ghostty 是否安装..."
    if command_exists ghostty || [ -d "/Applications/Ghostty.app" ]; then
        print_success "Ghostty 已安装"
        return 0
    else
        print_error "未找到 Ghostty"
        print_info "请先安装 Ghostty: https://ghostty.org"
        return 1
    fi
}

# 检查并安装 fzf
check_fzf() {
    print_info "检查 fzf 是否安装..."
    if command_exists fzf; then
        print_success "fzf 已安装"
        return 0
    else
        print_warning "fzf 未安装"

        if command_exists brew; then
            print_info "正在使用 Homebrew 安装 fzf..."
            brew install fzf
            print_success "fzf 安装完成"
            return 0
        else
            print_error "未找到 Homebrew"
            print_info "请手动安装 fzf: brew install fzf"
            print_info "或访问: https://github.com/junegunn/fzf"
            return 1
        fi
    fi
}

# 创建目录结构
create_directories() {
    print_info "创建目录结构..."
    mkdir -p ~/.config/ghostty/scripts
    print_success "目录创建完成"
}

# 安装插件文件（已存在，跳过）
install_plugin() {
    print_info "检查插件文件..."

    local plugin_file="$HOME/.config/ghostty/scripts/ghostty-switcher.plugin.zsh"

    if [ -f "$plugin_file" ]; then
        print_success "插件文件已存在"
        return 0
    else
        print_error "插件文件不存在"
        print_info "请确保 ghostty-switcher.plugin.zsh 文件在正确位置"
        return 1
    fi
}

# 配置 Ghostty
configure_ghostty() {
    print_info "配置 Ghostty 快捷键..."

    local config_file="$HOME/.config/ghostty/config"
    local keybind_line="keybind = super+p=text:gs\\n"

    # 创建配置文件（如果不存在）
    if [ ! -f "$config_file" ]; then
        print_warning "配置文件不存在，将创建新文件"
        mkdir -p "$(dirname "$config_file")"
        touch "$config_file"
    fi

    # 检查是否已经配置
    if grep -q "keybind.*gs" "$config_file" 2>/dev/null; then
        print_warning "已在 Ghostty 配置中找到快捷键，跳过"
        return 0
    fi

    # 添加快捷键配置
    echo "" >> "$config_file"
    echo "# Ghostty Window Switcher 快捷键" >> "$config_file"
    echo "$keybind_line" >> "$config_file"

    print_success "Ghostty 快捷键配置完成 (Cmd+P)"
}

# 配置 zsh
configure_zsh() {
    print_info "配置 .zshrc..."

    local zshrc="$HOME/.zshrc"
    local source_line="source ~/.config/ghostty/scripts/ghostty-switcher.plugin.zsh"

    # 检查 .zshrc 是否存在
    if [ ! -f "$zshrc" ]; then
        print_warning ".zshrc 不存在，将创建新文件"
        touch "$zshrc"
    fi

    # 检查是否已经配置
    if grep -q "ghostty-switcher.plugin.zsh" "$zshrc" 2>/dev/null; then
        print_warning "已在 .zshrc 中找到配置，跳过"
        return 0
    fi

    # 添加配置
    echo "" >> "$zshrc"
    echo "# Ghostty Window Switcher" >> "$zshrc"
    echo "$source_line" >> "$zshrc"

    print_success ".zshrc 配置完成"
}

# 创建快速参考文档
create_quickref() {
    print_info "创建快速参考文档..."

    cat > "$HOME/.config/ghostty/scripts/QUICKREF.txt" <<'EOF'
╔══════════════════════════════════════════════════════════════╗
║                                                              ║
║     Ghostty Window Switcher - 快速参考                      ║
║                                                              ║
╚══════════════════════════════════════════════════════════════╝

## 基本命令

gs              搜索并切换窗口
gl              列出所有窗口
gn "标题"       创建新窗口
gt "标题"       设置窗口标题

## 快捷键

Cmd+P           窗口搜索（推荐）
Ctrl+G S        搜索窗口
Ctrl+G L        列出窗口
Ctrl+G N        创建新窗口

## 使用示例

# 搜索窗口
gs

# 列出所有窗口
gl

# 创建新窗口
gn "开发环境"
gn "测试服务器"

# 设置窗口标题
gt "项目A - 开发"

## 故障排除

# 如果命令不工作，重新加载配置
source ~/.zshrc

# 如果快捷键不工作，重启 Ghostty
# 完全退出 Ghostty 后重新打开

# 查看完整文档
cat ~/.config/ghostty/scripts/INSTALL_GUIDE.md

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
EOF

    print_success "快速参考文档创建完成"
}

# 测试安装
test_installation() {
    print_info "测试安装..."

    # 加载插件
    source "$HOME/.config/ghostty/scripts/ghostty-switcher.plugin.zsh" 2>/dev/null || true

    # 测试命令是否存在
    if command_exists gs && command_exists gl && command_exists gn && command_exists gt; then
        print_success "所有命令安装成功"
        return 0
    else
        print_warning "部分命令可能未正确安装"
        return 1
    fi
}

# 显示安装完成信息
show_completion_message() {
    echo ""
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║                                                              ║"
    echo "║     ✅ 安装完成！                                            ║"
    echo "║                                                              ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
    echo ""
    print_success "Ghostty Window Switcher 已成功安装"
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "📝 下一步操作："
    echo ""
    echo "  1. 重新加载终端配置："
    echo -e "     ${GREEN}source ~/.zshrc${NC}"
    echo ""
    echo "  2. 重启 Ghostty（使快捷键生效）："
    echo "     完全退出 Ghostty 后重新打开"
    echo ""
    echo "  3. 测试功能："
    echo -e "     ${GREEN}gs${NC}              # 搜索窗口"
    echo -e "     ${GREEN}gl${NC}              # 列出窗口"
    echo -e "     ${GREEN}gn \"标题\"${NC}       # 创建新窗口"
    echo -e "     ${GREEN}gt \"标题\"${NC}       # 设置标题"
    echo ""
    echo "  4. 使用快捷键："
    echo -e "     ${GREEN}Cmd+P${NC}           # 窗口搜索"
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "📚 查看文档："
    echo ""
    echo "  快速参考："
    echo -e "  ${BLUE}cat ~/.config/ghostty/scripts/QUICKREF.txt${NC}"
    echo ""
    echo "  完整指南："
    echo -e "  ${BLUE}cat ~/.config/ghostty/scripts/INSTALL_GUIDE.md${NC}"
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
}

# 主函数
main() {
    print_header

    # 检查依赖
    check_ghostty || exit 1
    check_fzf || exit 1

    # 安装
    create_directories
    install_plugin || exit 1
    configure_zsh
    configure_ghostty
    create_quickref

    # 测试
    test_installation

    # 完成
    show_completion_message
}

# 运行主函数
main
