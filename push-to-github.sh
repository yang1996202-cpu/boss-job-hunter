#!/bin/bash
# boss-job-hunter 一键推送脚本
# 用法: ./push-to-github.sh YOUR_GITHUB_USERNAME YOUR_GITHUB_TOKEN

set -e

USERNAME=$1
TOKEN=$2
REPO_NAME="boss-job-hunter"

if [ -z "$USERNAME" ] || [ -z "$TOKEN" ]; then
    echo "❌ 用法: ./push-to-github.sh <GitHub用户名> <GitHub Token>"
    echo ""
    echo "获取 Token 步骤:"
    echo "1. 访问 https://github.com/settings/tokens"
    echo "2. 点击 'Generate new token (classic)'"
    echo "3. 勾选 'repo' 权限"
    echo "4. 生成后复制 token"
    echo ""
    echo "示例: ./push-to-github.sh yang xxx_ghp_xxxxxxxx"
    exit 1
fi

echo "🚀 开始推送到 GitHub..."

# 检查是否在正确目录
if [ ! -f "SKILL.md" ]; then
    echo "❌ 错误: 当前目录没有 SKILL.md，请 cd 到 boss-job-hunter 目录"
    exit 1
fi

# 添加远程仓库（如果已存在则先删除）
git remote remove origin 2>/dev/null || true
git remote add origin "https://${USERNAME}:${TOKEN}@github.com/${USERNAME}/${REPO_NAME}.git"

# 推送
git branch -M main
git push -u origin main

echo ""
echo "✅ 推送成功!"
echo "📎 仓库地址: https://github.com/${USERNAME}/${REPO_NAME}"
echo ""
echo "下一步: 去 GitHub 设置 Topics 标签"
echo "1. 打开 https://github.com/${USERNAME}/${REPO_NAME}"
echo "2. 点击右侧 About 旁边的 ⚙️ 齿轮"
echo "3. 添加 Topics: kimi-work, kimi-code, web-bridge, job-hunting, skill"
