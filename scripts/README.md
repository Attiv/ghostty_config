# Ghostty Window Switcher

为 Ghostty 终端添加类似 Warp 的窗口搜索和切换功能。

## ✨ 功能特性

- 🔍 **快速搜索** - 使用 fzf 模糊搜索窗口标题
- ⌨️ **快捷键支持** - Cmd+P 快速打开搜索界面
- 📋 **窗口管理** - 列出、创建、切换窗口
- 🏷️ **标题管理** - 为窗口设置有意义的标题
- 🎨 **美观界面** - 精心设计的 fzf 界面

## 🚀 快速开始

### 一键安装

```bash
# 克隆仓库
git clone https://github.com/your-username/ghostty-window-switcher.git
cd ghostty-window-switcher

# 运行安装脚本
bash install.sh
```

### 交互式安装（推荐新手）

```bash
# 运行交互式向导
bash quick-start.sh
```

### 手动安装

```bash
# 1. 安装 fzf
brew install fzf

# 2. 复制插件文件
mkdir -p ~/.config/ghostty/scripts
cp ghostty-switcher.plugin.zsh ~/.config/ghostty/scripts/

# 3. 添加到 .zshrc
echo 'source ~/.config/ghostty/scripts/ghostty-switcher.plugin.zsh' >> ~/.zshrc

# 4. 配置 Ghostty 快捷键
echo 'keybind = super+p=text:gs\n' >> ~/.config/ghostty/config

# 5. 重新加载
source ~/.zshrc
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

| 快捷键 | 功能 |
|--------|------|
| `Cmd+P` | 窗口搜索（推荐） |
| `Ctrl+G S` | 搜索窗口 |
| `Ctrl+G L` | 列出窗口 |
| `Ctrl+G N` | 创建新窗口 |

## 💡 使用示例

### 创建工作环境

```bash
# 创建多个工作窗口
gn "🚀 开发环境"
gn "🧪 测试环境"
gn "📊 日志监控"
gn "📝 文档编辑"

# 按 Cmd+P 快速切换
```

### 按项目组织

```bash
# 项目 A
gn "项目A - 开发"
gn "项目A - 测试"

# 项目 B
gn "项目B - 开发"
gn "项目B - 测试"

# 搜索 "项目A" 只显示相关窗口
```

### 设置窗口标题

```bash
cd ~/projects/my-app
gt "my-app - 修复登录 bug"

# 稍后搜索 "登录" 快速找到
```

## 🔧 依赖要求

- **Ghostty** - 终端模拟器
- **fzf** - 模糊搜索工具
- **zsh** - Shell（macOS 默认）
- **macOS** - 操作系统（使用 AppleScript）

## 📚 文档

| 文档 | 说明 |
|------|------|
| [NEW_USER_GUIDE.md](NEW_USER_GUIDE.md) | 新用户完整指南 |
| [QUICKREF.txt](QUICKREF.txt) | 快速参考卡片 |

## 🛠️ 故障排除

### 命令找不到

```bash
# 重新加载配置
source ~/.zshrc
```

### 快捷键不工作

```bash
# 重启 Ghostty（不是终端）
# 完全退出 Ghostty 后重新打开
```

### 提示 "无法获取窗口信息"

```bash
# 应用修复脚本
bash apply-fix.sh
```

更多问题请查看 [NEW_USER_GUIDE.md](NEW_USER_GUIDE.md) 的故障排除章节。

## 🎨 自定义

### 更改快捷键

编辑 `~/.config/ghostty/config`：

```bash
# 使用 Cmd+Shift+O
keybind = super+shift+o=text:gs\n

# 使用 Ctrl+Space
keybind = ctrl+space=text:gs\n
```

### 自定义 fzf 样式

编辑 `ghostty-switcher.plugin.zsh` 中的 fzf 参数：

```bash
fzf --prompt="🔍 搜索: " \
    --height=60% \
    --border=rounded \
    --color="border:#89b4fa,prompt:#f5c2e7"
```

## 📁 文件结构

```
ghostty-window-switcher/
├── ghostty-switcher.plugin.zsh     # 主插件文件 ⭐
├── install.sh                      # 一键安装脚本
├── quick-start.sh                  # 交互式安装向导
├── uninstall.sh                    # 卸载脚本
├── apply-fix.sh                    # 修复脚本
├── README.md                       # 项目主页
├── NEW_USER_GUIDE.md               # 完整用户指南
└── QUICKREF.txt                    # 快速参考
```

## 🔄 更新

```bash
# 进入项目目录
cd ghostty-window-switcher

# 拉取最新代码
git pull

# 重新安装
bash install.sh
```

## 🗑️ 卸载

```bash
# 运行卸载脚本
bash uninstall.sh
```

## 💡 使用技巧

1. **使用 emoji 标记窗口** - 更容易识别
   ```bash
   gn "🚀 开发"
   gn "🧪 测试"
   gn "📊 监控"
   ```

2. **创建别名简化操作**
   ```bash
   alias dev='gn "🚀 开发环境" && cd ~/projects'
   alias test='gn "🧪 测试环境" && cd ~/projects'
   ```

3. **使用有意义的标题**
   ```bash
   gt "项目A - 修复登录 bug #123"
   ```

4. **与 tmux 结合使用**
   ```bash
   gn "tmux-dev" && tmux new -s dev
   gn "tmux-test" && tmux new -s test
   ```

## 🤝 贡献

欢迎提交问题和改进建议！

## 📄 许可

MIT License

## 🙏 致谢

- [fzf](https://github.com/junegunn/fzf) - 强大的模糊搜索工具
- [Ghostty](https://ghostty.org) - 现代化的终端模拟器
- [Warp](https://www.warp.dev) - 灵感来源

---

**享受高效的终端窗口管理体验！** 🎉

如有问题，请查看 [NEW_USER_GUIDE.md](NEW_USER_GUIDE.md) 或提交 [Issue](https://github.com/your-username/ghostty-window-switcher/issues)。
