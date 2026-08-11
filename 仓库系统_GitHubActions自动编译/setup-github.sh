#!/bin/bash
set -e

echo "=========================================="
echo "📦 仓库系统 - GitHub 自动上传脚本"
echo "=========================================="
echo ""

# 检查 git
if ! command -v git &> /dev/null; then
    echo "❌ 未检测到 git，请先安装 Git: https://git-scm.com/downloads"
    exit 1
fi

# 提示输入仓库地址
echo "请先在 GitHub 创建一个新仓库（不要初始化 README）"
echo "仓库地址格式如: https://github.com/用户名/仓库名.git"
echo ""
read -p "请输入你的 GitHub 仓库地址: " REPO_URL

if [ -z "$REPO_URL" ]; then
    echo "❌ 仓库地址不能为空"
    exit 1
fi

# 初始化
echo ""
echo "🚀 正在初始化..."
git init
git add .
git commit -m "Initial commit: warehouse app with GitHub Actions"

# 添加远程仓库
git remote add origin "$REPO_URL" 2>/dev/null || git remote set-url origin "$REPO_URL"

# 推送
echo ""
echo "📤 正在推送到 GitHub..."
git branch -M main
git push -u origin main

echo ""
echo "=========================================="
echo "✅ 上传成功！"
echo "=========================================="
echo ""
echo "下一步:"
echo "1. 打开浏览器访问你的 GitHub 仓库"
echo "2. 点击顶部 'Actions' 标签"
echo "3. 等待编译完成（约 3-5 分钟）"
echo "4. 下载 Artifacts 中的 app-debug-apk"
echo ""
