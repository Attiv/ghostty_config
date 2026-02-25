#!/bin/bash
# Ghostty Window Switcher - 卸载脚本

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo "🗑️  Ghostty Window Switcher 卸载程序"
echo "=========================================="
echo ""

# 警告
echo -e "${RED}⚠️  警告: 此操作将删除所有插件和数据！${NC}"
echo ""
echo "将要删除的内容:"
echo "  • 插件文件"
echo "  • 配置数据 (历史、收藏、书签等)"
echo "  • .zshrc 中的配置"
echo "  • Ghostty 配置中的快捷键"
echo ""

read -p "确定要继续吗? (输入 'yes' 确认): " confirm

if [[ "$confirm" != "yes" ]]; then
    echo "已取消卸载"
    exit 0
fi

echo ""
echo "开始卸载..."
echo ""

# 备份 .zshrc
backup_zshrc() {
    if [[ -f "$HOME/.zshrc" ]]; then
        local backup_file="$HOME/.zshrc.backup.$(date +%Y%m%d_%H%M%S)"
        cp "$HOME/.zshrc" "$backup_file"
        echo -e "${GREEN}✓${NC} 已备份 .zshrc 到: $backup_file"
    fi
}

# 从 .zshrc 中移除配置
remove_from_zshrc() {
    if [[ -f "$HOME/.zshrc" ]]; then
        echo "正在从 .zshrc 中移除配置..."

        # 移除基础版配置
        sed -i "" '/# Ghostty Window Switcher Plugin/,/^$/d' "$HOME/.zshrc"
        sed -i "" '/ghostty-switcher.plugin.zsh/d' "$HOME/.zshrc"

        # 移除增强版配置
        sed -i "" '/# Ghostty Window Switcher Enhanced Plugin/,/^$/d' "$HOME/.zshrc"
        sed -i "" '/ghostty-switcher-enhanced.plugin.zsh/d' "$HOME/.zshrc"

        # 移除工具集配置
        sed -i "" '/ghostty-utils.plugin.zsh/d' "$HOME/.zshrc"

        echo -e "${GREEN}✓${NC} 已从 .zshrc 中移除配置"
    fi
}

# 备份 Ghostty 配置
backup_ghostty_config() {
    local config_file="$HOME/.config/ghostty/config"
    if [[ -f "$config_file" ]]; then
        local backup_file="$HOME/.config/ghostty/config.backup.$(date +%Y%m%d_%H%M%S)"
        cp "$config_file" "$backup_file"
        echo -e "${GREEN}✓${NC} 已备份 Ghostty 配置到: $backup_file"
    fi
}

# 从 Ghostty 配置中移除快捷键
remove_from_ghostty_config() {
    local config_file="$HOME/.config/ghostty/config"
    if [[ -f "$config_file" ]]; then
        echo "正在从 Ghostty 配置中移除快捷键..."

        # 移除添加的配置块
        sed -i "" '/# Ghostty Window Switcher 配置/,/^$/d' "$config_file"
        sed -i "" '/toggle_tab_overview/d' "$config_file"
        sed -i "" '/prompt_surface_title/d' "$config_file"

        echo -e "${GREEN}✓${NC} 已从 Ghostty 配置中移除快捷键"
    fi
}

# 删除插件文件
remove_plugin_files() {
    echo "正在删除插件文件..."

    local files=(
        "$HOME/.config/ghostty/scripts/ghostty-switcher.plugin.zsh"
        "$HOME/.config/ghostty/scripts/ghostty-switcher-enhanced.plugin.zsh"
        "$HOME/.config/ghostty/scripts/ghostty-utils.plugin.zsh"
        "$HOME/.config/ghostty/scripts/install.sh"
        "$HOME/.config/ghostty/scripts/upgrade-to-enhanced.sh"
        "$HOME/.config/ghostty/scripts/test.sh"
        "$HOME/.config/ghostty/scripts/demo.sh"
        "$HOME/.config/ghostty/scripts/uninstall.sh"
        "$HOME/.config/ghostty/scripts/backup.sh"
        "$HOME/.config/ghostty/scripts/README.md"
        "$HOME/.config/ghostty/scripts/COMPARISON.md"
        "$HOME/.config/ghostty/scripts/QUICKREF.txt"
        "$HOME/.config/ghostty/scripts/PROJECT_SUMMARY.md"
    )

    for file in "${files[@]}"; do
        if [[ -f "$file" ]]; then
            rm "$file"
            echo -e "${GREEN}✓${NC} 已删除: $(basename "$file")"
        fi
    done
}

# 删除数据目录
remove_data_directory() {
    echo ""
    echo "数据目录包含:"
    echo "  • 访问历史"
    echo "  • 收藏列表"
    echo "  • 书签"
    echo "  • 分组"
    echo "  • 快照"
    echo ""

    read -p "是否删除数据目录? (y/n) " -n 1 -r
    echo

    if [[ $REPLY =~ ^[Yy]$ ]]; then
        if [[ -d "$HOME/.config/ghostty/switcher" ]]; then
            # 先备份
            local backup_dir="$HOME/.config/ghostty/switcher.backup.$(date +%Y%m%d_%H%M%S)"
            mv "$HOME/.config/ghostty/switcher" "$backup_dir"
            echo -e "${GREEN}✓${NC} 数据已备份到: $backup_dir"
            echo -e "${GREEN}✓${NC} 已删除数据目录"
        fi
    else
        echo -e "${BLUE}ℹ${NC}  保留数据目录"
    fi
}

# 清理空目录
cleanup_empty_dirs() {
    echo ""
    echo "清理空目录..."

    if [[ -d "$HOME/.config/ghostty/scripts" ]]; then
        if [[ -z "$(ls -A "$HOME/.config/ghostty/scripts")" ]]; then
            rmdir "$HOME/.config/ghostty/scripts"
            echo -e "${GREEN}✓${NC} 已删除空的 scripts 目录"
        fi
    fi
}

# 显示卸载后的清理建议
show_cleanup_suggestions() {
    echo ""
    echo "=========================================="
    echo "✅ 卸载完成"
    echo "=========================================="
    echo ""
    echo "📝 后续步骤:"
    echo ""
    echo "1. 重新加载 shell 配置:"
    echo "   source ~/.zshrc"
    echo ""
    echo "2. 如果不再需要 fzf:"
    echo "   brew uninstall fzf"
    echo ""
    echo "3. 备份文件位置:"
    echo "   ~/.zshrc.backup.*"
    echo "   ~/.config/ghostty/config.backup.*"
    echo "   ~/.config/ghostty/switcher.backup.*"
    echo ""
    echo "4. 如果需要重新安装:"
    echo "   可以从备份中恢复数据"
    echo ""
}

# 主流程
main() {
    backup_zshrc
    backup_ghostty_config
    remove_from_zshrc
    remove_from_ghostty_config
    remove_plugin_files
    remove_data_directory
    cleanup_empty_dirs
    show_cleanup_suggestions
}

main "$@"
