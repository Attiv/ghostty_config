#!/usr/bin/env bash
# Ghostty Window Switcher - 新用户快速开始脚本
# 这个脚本会引导新用户完成所有必要的设置

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

clear

cat << "EOF"
╔══════════════════════════════════════════════════════════════╗
║                                                              ║
║     🎉 欢迎使用 Ghostty Window Switcher！                   ║
║                                                              ║
║     为 Ghostty 终端添加类似 Warp 的窗口搜索功能            ║
║                                                              ║
╚══════════════════════════════════════════════════════════════╝
EOF

echo ""
echo -e "${CYAN}这个向导将帮助你完成以下设置：${NC}"
echo ""
echo "  ✓ 检查并安装依赖 (fzf)"
echo "  ✓ 配置 Ghostty 快捷键"
echo "  ✓ 配置 Zsh 插件"
echo "  ✓ 测试功能"
echo ""
echo -e "${YELLOW}预计需要 2-3 分钟${NC}"
echo ""
read -p "按 Enter 键开始安装..." -r
echo ""

# 步骤 1: 检查 Ghostty
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${BLUE}[1/5]${NC} 检查 Ghostty..."
echo ""

if command -v ghostty &> /dev/null || [ -d "/Applications/Ghostty.app" ]; then
    echo -e "${GREEN}✓${NC} Ghostty 已安装"
else
    echo -e "${RED}✗${NC} 未找到 Ghostty"
    echo ""
    echo "请先安装 Ghostty:"
    echo "  访问: https://ghostty.org"
    echo ""
    exit 1
fi

sleep 1

# 步骤 2: 检查并安装 fzf
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${BLUE}[2/5]${NC} 检查 fzf (模糊搜索工具)..."
echo ""

if command -v fzf &> /dev/null; then
    echo -e "${GREEN}✓${NC} fzf 已安装"
else
    echo -e "${YELLOW}⚠${NC} fzf 未安装"
    echo ""

    if command -v brew &> /dev/null; then
        echo "fzf 是窗口搜索功能的核心依赖"
        echo ""
        read -p "是否使用 Homebrew 安装 fzf? (y/n) " -n 1 -r
        echo ""

        if [[ $REPLY =~ ^[Yy]$ ]]; then
            echo ""
            echo "正在安装 fzf..."
            brew install fzf
            echo ""
            echo -e "${GREEN}✓${NC} fzf 安装完成"
        else
            echo ""
            echo -e "${RED}✗${NC} 需要 fzf 才能使用窗口搜索功能"
            echo "请手动安装: brew install fzf"
            exit 1
        fi
    else
        echo -e "${RED}✗${NC} 未找到 Homebrew"
        echo "请先安装 Homebrew 或手动安装 fzf"
        exit 1
    fi
fi

sleep 1

# 步骤 3: 配置 Ghostty
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${BLUE}[3/5]${NC} 配置 Ghostty 快捷键..."
echo ""

config_file="$HOME/.config/ghostty/config"

# 创建配置文件（如果不存在）
if [ ! -f "$config_file" ]; then
    echo "创建 Ghostty 配置文件..."
    mkdir -p "$(dirname "$config_file")"
    touch "$config_file"
fi

# 检查是否已配置
if grep -q "keybind.*gs" "$config_file" 2>/dev/null; then
    echo -e "${YELLOW}⚠${NC} 快捷键已配置，跳过"
else
    echo "将添加 Cmd+P 快捷键到 Ghostty 配置"
    echo ""
    read -p "是否继续? (y/n) " -n 1 -r
    echo ""

    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "" >> "$config_file"
        echo "# Ghostty Window Switcher 快捷键" >> "$config_file"
        echo "keybind = super+p=text:gs\\n" >> "$config_file"
        echo ""
        echo -e "${GREEN}✓${NC} Ghostty 配置完成"
        echo ""
        echo -e "${YELLOW}注意: 需要重启 Ghostty 使快捷键生效${NC}"
    fi
fi

sleep 1

# 步骤 4: 配置 Zsh
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${BLUE}[4/5]${NC} 配置 Zsh 插件..."
echo ""

zshrc="$HOME/.zshrc"

# 创建 .zshrc（如果不存在）
if [ ! -f "$zshrc" ]; then
    echo "创建 .zshrc 文件..."
    touch "$zshrc"
fi

# 检查是否已配置
if grep -q "ghostty-switcher.plugin.zsh" "$zshrc" 2>/dev/null; then
    echo -e "${YELLOW}⚠${NC} 插件已在 .zshrc 中配置，跳过"
else
    echo "将在 .zshrc 中添加插件加载配置"
    echo ""
    read -p "是否继续? (y/n) " -n 1 -r
    echo ""

    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "" >> "$zshrc"
        echo "# Ghostty Window Switcher" >> "$zshrc"
        echo "source ~/.config/ghostty/scripts/ghostty-switcher.plugin.zsh" >> "$zshrc"
        echo ""
        echo -e "${GREEN}✓${NC} .zshrc 配置完成"
    fi
fi

sleep 1

# 步骤 5: 测试功能
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${BLUE}[5/5]${NC} 测试功能..."
echo ""

# 加载插件
source "$HOME/.config/ghostty/scripts/ghostty-switcher.plugin.zsh" 2>/dev/null || true

# 测试命令
echo "测试命令是否可用..."
echo ""

if command -v gs &> /dev/null; then
    echo -e "${GREEN}✓${NC} gs  - 搜索窗口"
else
    echo -e "${RED}✗${NC} gs  - 未找到"
fi

if command -v gl &> /dev/null; then
    echo -e "${GREEN}✓${NC} gl  - 列出窗口"
else
    echo -e "${RED}✗${NC} gl  - 未找到"
fi

if command -v gn &> /dev/null; then
    echo -e "${GREEN}✓${NC} gn  - 创建窗口"
else
    echo -e "${RED}✗${NC} gn  - 未找到"
fi

if command -v gt &> /dev/null; then
    echo -e "${GREEN}✓${NC} gt  - 设置标题"
else
    echo -e "${RED}✗${NC} gt  - 未找到"
fi

sleep 1

# 完成
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
cat << "EOF"
╔══════════════════════════════════════════════════════════════╗
║                                                              ║
║     ✅ 安装完成！                                            ║
║                                                              ║
╚══════════════════════════════════════════════════════════════╝
EOF

echo ""
echo -e "${GREEN}🎉 Ghostty Window Switcher 已成功安装！${NC}"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo -e "${CYAN}📝 下一步操作：${NC}"
echo ""
echo "  1️⃣  重新加载终端配置："
echo -e "     ${GREEN}source ~/.zshrc${NC}"
echo ""
echo "  2️⃣  重启 Ghostty（使快捷键生效）："
echo "     完全退出 Ghostty 后重新打开"
echo ""
echo "  3️⃣  测试功能："
echo -e "     ${GREEN}gs${NC}              # 搜索窗口"
echo -e "     ${GREEN}gl${NC}              # 列出窗口"
echo -e "     ${GREEN}gn \"标题\"${NC}       # 创建新窗口"
echo -e "     ${GREEN}gt \"标题\"${NC}       # 设置标题"
echo ""
echo "  4️⃣  使用快捷键："
echo -e "     ${GREEN}Cmd+P${NC}           # 窗口搜索（推荐）"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo -e "${CYAN}📚 查看文档：${NC}"
echo ""
echo "  快速参考："
echo -e "  ${BLUE}cat ~/.config/ghostty/scripts/QUICKREF.txt${NC}"
echo ""
echo "  完整指南："
echo -e "  ${BLUE}cat ~/.config/ghostty/scripts/INSTALL_GUIDE.md${NC}"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo -e "${CYAN}💡 提示：${NC}"
echo ""
echo "  • 打开多个 Ghostty 窗口后，按 Cmd+P 即可快速搜索切换"
echo "  • 使用 gt 命令为窗口设置有意义的标题，方便搜索"
echo "  • 使用 emoji 标记窗口，例如: gn \"🚀 开发环境\""
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo -e "${GREEN}享受高效的终端窗口管理体验！🎉${NC}"
echo ""
