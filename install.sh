#!/bin/bash

# 定义路径
CHROME_DIR="$HOME/Library/Application Support/Google/Chrome"
LOCAL_STATE="$CHROME_DIR/Local State"
BACKUP="$LOCAL_STATE.bak.$(date +%Y%m%d_%H%M%S)"

# 检查文件是否存在
if [ ! -f "$LOCAL_STATE" ]; then
    echo "错误: 找不到 Chrome 配置文件: $LOCAL_STATE"
    exit 1
fi

# 1. 关闭 Chrome (必须先关闭，否则修改会被覆盖)
echo "正在关闭 Chrome..."
pkill -x "Google Chrome"
sleep 2

# 2. 备份
echo "正在备份配置文件到: $(basename "$BACKUP")..."
cp "$LOCAL_STATE" "$BACKUP"

# 3. 执行修改 (使用 sed)
echo "正在应用补丁..."

# 修改 1: 开启资格 is_glic_eligible: false -> true
sed -i '' 's/"is_glic_eligible":[[:space:]]*false/"is_glic_eligible":true/g' "$LOCAL_STATE"

# 修改 2: 将 variations_country 改为 us
sed -i '' 's/"variations_country":"[^"]*"/"variations_country":"us"/g' "$LOCAL_STATE"

# 修改 3: 修改一致性国家代码
sed -i '' 's/"variations_permanent_consistency_country":[[:space:]]*\[\([^]]*\),[[:space:]]*"[^"]*"\]/"variations_permanent_consistency_country":[\1,"us"]/g' "$LOCAL_STATE"

# 修改 4: 强制语言为 en-US (应用语言)
# 注意：这会尝试替换现有的 app_locale 设置
if grep -q '"app_locale":' "$LOCAL_STATE"; then
    sed -i '' 's/"app_locale":"[^"]*"/"app_locale":"en-US"/g' "$LOCAL_STATE"
else
    # 如果没有 app_locale，这里暂不强行插入，依赖 macOS defaults
    echo "⚠️ 未在 Local State 中找到 app_locale，将通过系统默认值设置。"
fi

# 4. macOS 系统级持久化 (防止重启重置)
echo "正在设置 macOS 系统级持久化..."
defaults write com.google.Chrome VariationsRestrictParameter -string "us"
defaults write com.google.Chrome AppleLanguages -array "en-US"

echo "✅ 补丁应用完成！"
echo "👉 请确保 VPN 已连接到美国节点，然后重新启动 Chrome。"
echo ""
echo "💡 故障排除指南："
echo "1. 检查 chrome://flags："
echo "   搜索 'Glic' 并将所有相关项设为 Enabled (Glic, Glic Actor, Glic Pre-Warming)"
echo "2. 检查语言设置："
echo "   确保 chrome://settings/languages 中 'English (United States)' 在首位"
echo "3. 检查 Personal Intelligence："
echo "   打开 Gemini 侧边栏，查看是否有 'Set up Personal Intelligence' 提示并完成设置"
