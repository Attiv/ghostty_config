# Ghostty Window Switcher - 新用户指南

## 🚀 三种安装方式

### 方式 1: 交互式安装（推荐新手）

```bash
bash ~/.config/ghostty/scripts/quick-start.sh
```

这个脚本会：
- ✓ 引导你完成所有设置
- ✓ 自动检查并安装依赖
- ✓ 交互式配置选项
- ✓ 测试功能是否正常

### 方式 2: 一键安装（推荐熟练用户）

```bash
bash ~/.config/ghostty/scripts/install.sh
```

这个脚本会：
- ✓ 自动完成所有配置
- ✓ 无需交互
- ✓ 适合脚本化部署

### 方式 3: 手动安装

如果你想完全控制安装过程：

#### 步骤 1: 安装 fzf

```bash
brew install fzf
```

#### 步骤 2: 配置 .zshrc

在 `~/.zshrc` 中添加：

```bash
# Ghostty Window Switcher
source ~/.config/ghostty/scripts/ghostty-switcher.plugin.zsh
```

#### 步骤 3: 配置 Ghostty

在 `~/.config/ghostty/config` 中添加：

```bash
# Ghostty Window Switcher 快捷键
keybind = super+p=text:gs\n
```

#### 步骤 4: 重新加载

```bash
# 重新加载 zsh 配置
source ~/.zshrc

# 重启 Ghostty（使快捷键生效）
```

## 📖 使用方法

### 基本命令

```bash
gs              # 搜索并切换窗口
gl              # 列出所有窗口
gn "标题"       # 创建新窗口
gt "标题"       # 设置窗口标题
```

### 快捷键

```bash
Cmd+P           # 窗口搜索（推荐）
Ctrl+G S        # 搜索窗口
Ctrl+G L        # 列出窗口
Ctrl+G N        # 创建新窗口
```

## 🎯 快速开始示例

### 示例 1: 创建多个工作窗口

```bash
# 创建开发窗口
gn "🚀 开发环境"
cd ~/projects/my-app
npm run dev

# 创建测试窗口
gn "🧪 测试环境"
cd ~/projects/my-app
npm test

# 创建日志窗口
gn "📊 日志监控"
cd ~/projects/my-app
tail -f logs/app.log

# 使用 Cmd+P 快速切换
```

### 示例 2: 按项目组织窗口

```bash
# 项目 A
gn "项目A - 开发"
gn "项目A - 测试"
gn "项目A - 日志"

# 项目 B
gn "项目B - 开发"
gn "项目B - 测试"
gn "项目B - 日志"

# 搜索时输入 "项目A" 只显示相关窗口
```

### 示例 3: 使用标题标记当前任务

```bash
# 进入项目目录
cd ~/projects/my-app

# 设置窗口标题
gt "my-app - 修复登录 bug"

# 稍后可以通过搜索 "登录" 快速找到这个窗口
```

## 🔧 故障排除

### 问题 1: 命令找不到

```bash
# 检查插件是否加载
cat ~/.zshrc | grep ghostty-switcher

# 如果没有，添加到 .zshrc
echo 'source ~/.config/ghostty/scripts/ghostty-switcher.plugin.zsh' >> ~/.zshrc

# 重新加载
source ~/.zshrc
```

### 问题 2: 快捷键不工作

```bash
# 检查 Ghostty 配置
cat ~/.config/ghostty/config | grep keybind

# 如果没有，添加快捷键
echo 'keybind = super+p=text:gs\n' >> ~/.config/ghostty/config

# 重启 Ghostty（不是终端）
# 完全退出 Ghostty 后重新打开
```

### 问题 3: 提示 "需要安装 fzf"

```bash
# 安装 fzf
brew install fzf

# 测试是否安装成功
fzf --version
```

### 问题 4: 提示 "Ghostty 未运行"

```bash
# 确保 Ghostty 正在运行
ps aux | grep -i ghostty

# 如果没有运行，启动 Ghostty
open -a Ghostty
```

### 问题 5: 提示 "无法获取 Ghostty 窗口信息"

```bash
# 应用修复脚本
source ~/.config/ghostty/scripts/apply-fix.sh

# 如果还是不行，检查系统权限
# 系统设置 > 隐私与安全性 > 自动化
# → 允许终端控制 Ghostty
```

## 📚 文档索引

```bash
# 新用户指南（本文件）
cat ~/.config/ghostty/scripts/NEW_USER_GUIDE.md

# 快速参考
cat ~/.config/ghostty/scripts/QUICKREF.txt

# 完整安装指南
cat ~/.config/ghostty/scripts/INSTALL_GUIDE.md

# 技术细节和修复历史
cat ~/.config/ghostty/scripts/FINAL_FIX_SUMMARY.txt
```

## 💡 使用技巧

### 技巧 1: 使用有意义的窗口标题

```bash
# 不好的标题
gn "窗口1"
gn "窗口2"

# 好的标题
gn "项目A - 开发服务器"
gn "项目A - 数据库日志"
```

### 技巧 2: 使用 emoji 快速识别

```bash
gn "🚀 开发"
gn "🧪 测试"
gn "📊 监控"
gn "📝 文档"
gn "🐛 调试"
```

### 技巧 3: 创建别名简化操作

在 `~/.zshrc` 中添加：

```bash
# 快速创建常用窗口
alias dev='gn "🚀 开发环境" && cd ~/projects'
alias test='gn "🧪 测试环境" && cd ~/projects'
alias logs='gn "📊 日志监控"'
alias docs='gn "📝 文档编辑"'
```

### 技巧 4: 与 tmux 结合使用

```bash
# 在不同窗口中运行不同的 tmux 会话
gn "tmux-dev" && tmux new -s dev
gn "tmux-test" && tmux new -s test
gn "tmux-logs" && tmux new -s logs

# 使用 gs 快速切换窗口
# 使用 tmux 在窗口内管理多个面板
```

## 🎨 自定义配置

### 自定义快捷键

编辑 `~/.config/ghostty/config`：

```bash
# 使用 Cmd+P（默认）
keybind = super+p=text:gs\n

# 或使用 Cmd+Shift+O
keybind = super+shift+o=text:gs\n

# 或使用 Ctrl+Space
keybind = ctrl+space=text:gs\n

# 或使用 Alt+Tab
keybind = alt+tab=text:gs\n
```

### 自定义 fzf 样式

编辑 `~/.config/ghostty/scripts/ghostty-switcher.plugin.zsh`，找到 fzf 命令并修改：

```bash
fzf --prompt="🔍 搜索窗口: " \
    --height=50% \
    --border=rounded \
    --color="border:#89b4fa,prompt:#f5c2e7,pointer:#f38ba8"
```

可用的颜色主题：
- Catppuccin: `border:#89b4fa,prompt:#f5c2e7,pointer:#f38ba8`
- Dracula: `border:#bd93f9,prompt:#ff79c6,pointer:#50fa7b`
- Nord: `border:#88c0d0,prompt:#b48ead,pointer:#a3be8c`
- Gruvbox: `border:#83a598,prompt:#d3869b,pointer:#b8bb26`

## 🔄 更新和维护

### 更新插件

```bash
# 备份当前配置
cp ~/.config/ghostty/scripts/ghostty-switcher.plugin.zsh \
   ~/.config/ghostty/scripts/ghostty-switcher.plugin.zsh.backup

# 下载最新版本（如果有远程仓库）
# curl -o ~/.config/ghostty/scripts/ghostty-switcher.plugin.zsh \
#   https://raw.githubusercontent.com/your-repo/ghostty-switcher/main/ghostty-switcher.plugin.zsh

# 重新加载
source ~/.config/ghostty/scripts/ghostty-switcher.plugin.zsh
```

### 卸载

```bash
# 1. 从 .zshrc 中移除
sed -i '' '/ghostty-switcher.plugin.zsh/d' ~/.zshrc

# 2. 删除插件文件
rm -rf ~/.config/ghostty/scripts

# 3. 从 Ghostty 配置中移除快捷键
sed -i '' '/keybind.*gs/d' ~/.config/ghostty/config

# 4. 重新加载
exec zsh
```

## 🤝 获取帮助

### 常见问题

**Q: 为什么 Cmd+P 不工作？**
A: 需要重启 Ghostty（不是终端）使快捷键生效。

**Q: 可以自定义快捷键吗？**
A: 可以，编辑 `~/.config/ghostty/config` 文件。

**Q: 支持多显示器吗？**
A: 支持，可以切换到任何显示器上的 Ghostty 窗口。

**Q: 可以搜索标签页吗？**
A: 目前只支持窗口级别的搜索，不支持标签页。

**Q: 如何查看所有可用命令？**
A: 运行 `cat ~/.config/ghostty/scripts/QUICKREF.txt`

### 报告问题

如果遇到问题，请提供以下信息：

```bash
# 1. 系统信息
uname -a

# 2. Ghostty 版本
ghostty --version

# 3. fzf 版本
fzf --version

# 4. 测试进程检测
ps aux | grep -i ghostty

# 5. 测试 AppleScript
osascript -e 'tell application "System Events" to tell process "ghostty" to return name of window 1'

# 6. 检查配置
cat ~/.config/ghostty/config | grep keybind
cat ~/.zshrc | grep ghostty-switcher
```

## ✨ 总结

安装完成后，你将拥有：

- ✅ 快速窗口搜索（Cmd+P）
- ✅ 窗口列表查看（gl）
- ✅ 窗口标题管理（gt）
- ✅ 新窗口创建（gn）
- ✅ 多种快捷键支持
- ✅ 完整的文档和故障排除指南

**下一步：**

1. 运行 `bash ~/.config/ghostty/scripts/quick-start.sh` 开始安装
2. 或查看 `INSTALL_GUIDE.md` 了解详细信息
3. 或直接运行 `source ~/.zshrc` 如果已经安装

享受高效的终端窗口管理体验！🎉
