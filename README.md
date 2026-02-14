# Chrome Gemini Auto Browse Enabler

[English](#english) | [中文说明](#chinese)

---

<a name="chinese"></a>
## 🇨🇳 中文说明

通过强制开启资格标志和地区设置，解锁 Google Chrome (v144+) 中隐藏的 "Auto Browse" (AI Agent) 功能。

### 🚀 功能特性

- **强制开启 AI 资格**：修改 `Local State` 配置文件，将 `is_glic_eligible` 强制设为 `true`。
- **地区伪装**：将 Chrome 的 variations country 设置为 `us` (美国)。
- **语言强制**：强制将 `app_locale` 设置为 `en-US`。
- **持久化配置**：使用 macOS `defaults` 命令，防止重启后配置被重置。
- **自动备份**：在修改前自动备份您的 `Local State` 文件，安全无忧。

### 🛠 使用方法

1. **下载脚本**：
   ```bash
   git clone https://github.com/SynthThoughts/chrome-gemini-fix.git
   cd chrome-gemini-fix
   ```

2. **运行安装脚本**：
   ```bash
   chmod +x install.sh
   ./install.sh
   ```

3. **安装后步骤**：
   - 将您的 VPN 连接到 **美国 (United States)** 节点。
   - 在浏览器地址栏输入 `chrome://flags`，搜索并启用所有与 **Glic** 相关的选项 (例如 Glic, Glic Actor)。
   - 重启 Chrome。

### ⚠️ 系统要求

- Google Chrome v144 或更高版本。
- macOS (本脚本目前专为 macOS 优化)。
- 拥有 Gemini Pro 订阅的 Google 账号 (推荐，以获得完整体验)。

### 📄 免责声明

本工具会修改您的 Chrome 配置文件。虽然脚本会自动创建备份，但请自行承担使用风险。这是一个非官方补丁，与 Google 无关。

---

<a name="english"></a>
## 🇺🇸 English

Unlock the hidden "Auto Browse" (AI Agent) features in Google Chrome (v144+) by forcing eligibility flags and region settings.

### 🚀 Features

- **Force Enable AI Eligibility**: Patches `Local State` to set `is_glic_eligible` to `true`.
- **Region Spoofing**: Sets Chrome variations country to `us` (United States).
- **Language Enforcer**: Forces `app_locale` to `en-US`.
- **Persistence**: Uses macOS `defaults` to prevent settings from resetting after restart.
- **Backup**: Automatically creates a backup of your `Local State` file before modifying.

### 🛠 Usage

1. **Download the script**:
   ```bash
   git clone https://github.com/SynthThoughts/chrome-gemini-fix.git
   cd chrome-gemini-fix
   ```

2. **Run the installer**:
   ```bash
   chmod +x install.sh
   ./install.sh
   ```

3. **Post-Installation Steps**:
   - Connect your VPN to **United States**.
   - Open `chrome://flags` and enable all flags related to **Glic** (e.g., Glic, Glic Actor).
   - Restart Chrome.

### ⚠️ Requirements

- Google Chrome v144 or higher.
- macOS (This script is currently optimized for macOS).
- A Google Account with Gemini Pro (recommended for full access).

### 📄 Disclaimer

This tool modifies your Chrome configuration files. While it creates a backup, use it at your own risk. This is an unofficial patch and not affiliated with Google.
