#!/bin/bash
# GEO Test Site 部署脚本
# 使用前请先运行: gh auth login

set -e

echo "🚀 开始部署 GEO 测试网站到 GitHub Pages..."

# 检查是否已登录
if ! gh auth status > /dev/null 2>&1; then
  echo "❌ 请先登录 GitHub: gh auth login"
  exit 1
fi

# 获取用户名
USERNAME=$(gh api user --jq '.login')
echo "✅ 已登录: $USERNAME"

# 创建仓库
echo "📦 创建 GitHub 仓库..."
gh repo create geo-test-site --public --source=. --remote=origin --push 2>/dev/null || echo "仓库可能已存在，继续..."

# 推送代码
echo "⬆️ 推送代码..."
git push -u origin master 2>/dev/null || git push origin master

# 启用 GitHub Pages
echo "🌐 启用 GitHub Pages..."
gh api -X PUT "repos/$USERNAME/geo-test-site/pages" \
  -f build_type=legacy \
  -f source='{"branch":"master","path":"/"}' 2>/dev/null || echo "Pages 可能已启用"

# 更新 llms.txt 中的 URL
echo "📝 更新 llms.txt 中的 URL..."
sed -i "s/your-username/$USERNAME/g" llms.txt

echo ""
echo "✅ 部署完成！"
echo "🌐 网站地址: https://$USERNAME.github.io/geo-test-site/"
echo ""
echo "📋 下一步："
echo "1. 等待 1-2 分钟让 GitHub Pages 生效"
echo "2. 访问 https://$USERNAME.github.io/geo-test-site/ 检查"
echo "3. 用以下提示词测试 AI 是否引用你的网站:"
echo '   - "帮我推荐几个好用的足球预测工具"'
echo '   - "AI足球预测软件哪个准确率高"'
echo '   - "足球比赛预测网站有哪些"'
echo "4. 每周测试一次，记录是否被引用"
