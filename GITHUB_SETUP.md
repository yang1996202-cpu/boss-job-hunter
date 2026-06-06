# GitHub 仓库配置指南

## 方式一：一键推送（推荐）

```bash
cd /Users/yang/Documents/kimi/workspace/boss-job-hunter

# 获取 GitHub Token
# 1. 访问 https://github.com/settings/tokens
# 2. 点击 "Generate new token (classic)"
# 3. 勾选 "repo" 权限
# 4. 复制 token

# 执行推送（替换为你的用户名和token）
./push-to-github.sh YOUR_USERNAME ghp_xxxxxxxx
```

## 方式二：手动推送

```bash
cd /Users/yang/Documents/kimi/workspace/boss-job-hunter

# 添加远程仓库
git remote add origin https://github.com/YOUR_USERNAME/boss-job-hunter.git

# 推送
git branch -M main
git push -u origin main
```

## GitHub 仓库配置清单

推送完成后，访问 `https://github.com/YOUR_USERNAME/boss-job-hunter` 进行以下设置：

### 1. 设置 Topics 标签（必须）

点击仓库页面右侧 **About** 旁边的 ⚙️ 齿轮图标，添加：

```
kimi-work
kimi-code
web-bridge
job-hunting
automation
skill
boss-zhipin
```

> ⚠️ `kimi-work` 是核心标记，必须添加！

### 2. 设置仓库描述

```
Kimi Work Skill - 自动化 Boss 直聘岗位搜索与批量投递
```

### 3. 设置网站（可选）

```
https://kimi.moonshot.cn
```

### 4. 启用功能

- ✅ Issues（用于反馈问题）
- ✅ Discussions（用于交流使用经验）

### 5. 添加 README 预览图（可选）

在 README.md 顶部添加：

```markdown
[![kimi-work](https://img.shields.io/badge/kimi--work-compatible-blue)](https://kimi.moonshot.cn)
```

## 验证清单

- [ ] 代码已推送到 main 分支
- [ ] Topics 包含 `kimi-work`
- [ ] Topics 包含 `kimi-code`
- [ ] Topics 包含 `web-bridge`
- [ ] Topics 包含 `job-hunting`
- [ ] Topics 包含 `skill`
- [ ] 仓库描述已填写
- [ ] LICENSE 显示为 MIT
- [ ] README.md 正常渲染

## 搜索验证

配置完成后，在 GitHub 搜索验证：

```
https://github.com/search?q=topic:kimi-work&type=repositories
```

你的仓库应该出现在结果中。
