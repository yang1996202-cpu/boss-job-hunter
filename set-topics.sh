#!/bin/bash
# 一键设置 GitHub Topics 标签
# 用法: ./set-topics.sh YOUR_GITHUB_TOKEN

TOKEN=$1
REPO="yang1996202-cpu/boss-job-hunter"

if [ -z "$TOKEN" ]; then
    echo "用法: ./set-topics.sh ghp_xxxxxxxx"
    echo "Token 获取: https://github.com/settings/tokens"
    exit 1
fi

curl -X PUT \
  -H "Accept: application/vnd.github.mercy-preview+json" \
  -H "Authorization: token ${TOKEN}" \
  https://api.github.com/repos/${REPO}/topics \
  -d '{"names":["kimi-work","kimi-code","web-bridge","job-hunting","automation","skill","boss-zhipin"]}'

echo ""
echo "✅ Topics 设置完成！"
echo "验证: https://github.com/${REPO}"
