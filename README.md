# Boss Job Hunter 🎯

> 一个 **Kimi Work** Skill，用于在 [Boss 直聘](https://www.zhipin.com) 上自动化搜索岗位、筛选职位并批量打招呼投递。

[![kimi-work](https://img.shields.io/badge/kimi--work-compatible-blue)](https://kimi.moonshot.cn)
[![skill](https://img.shields.io/badge/type-skill-green)](https://github.com/topics/kimi-skill)
[![license](https://img.shields.io/badge/license-MIT-yellow)](LICENSE)

## 背景

在 Kimi Work 中使用 WebBridge 控制浏览器投递简历时，每次都需要重新探索页面 DOM 结构——猜搜索框坐标、猜卡片位置、猜按钮位置，效率极低且不稳定。

这个 Skill 封装了经过实战验证的页面元素定位模板，让 Kimi 可以直接按标准化流程执行，**投递速度提升 2-3 倍**。

## 核心流程

```
URL 导航搜索页 → 提取岗位详情 URL → 逐个导航详情页 → 点击立即沟通 → 验证弹窗 → 关闭继续
```

## 安装

将 `SKILL.md` 放入你的 Kimi Work skills 目录：

```bash
# 用户级 skills 目录
~/.config/agents/skills/boss-job-hunter/SKILL.md

# 或项目级
./.agents/skills/boss-job-hunter/SKILL.md
```

## 使用示例

### 1. 搜索并提取岗位

```bash
# 导航到搜索页
curl -s -X POST http://127.0.0.1:10086/command \
  -H 'Content-Type: application/json' \
  -d '{"action":"navigate","args":{"url":"https://www.zhipin.com/web/geek/job?query=AI产品经理&city=101010100"},"session":"boss-job"}'
```

### 2. 提取详情页 URL

使用 SKILL.md 中提供的 JavaScript 代码提取 `job_detail` 链接。

### 3. 批量投递

对每个 URL 执行：导航 → 点击 `.btn-startchat` → 验证弹窗 → 关闭。

## 关键发现

| 页面类型 | 立即沟通按钮 class | 弹窗关闭方式 |
|---------|-------------------|-------------|
| 列表页 | `.op-btn-chat` | `.btn-default` |
| **详情页** | `.btn-startchat` | `.dialog-close` |

**最优策略**：列表页提取 URL → 详情页逐个投递（比点击左侧卡片稳定 100%）

## 废弃方案

- ❌ 点击左侧卡片切换详情（不稳定）
- ❌ 猜坐标点击（页面滚动后失效）
- ❌ 填搜索框+点搜索（触发反爬 121 错误）

## 实战记录

使用本 Skill 成功投递的岗位示例：

| 公司 | 岗位 | 薪资 | 详情页 URL |
|------|------|------|-----------|
| 图灵文化 | AI应用工程师/AI产品经理 | 11-18K | [链接](https://www.zhipin.com/job_detail/835e276c9ae1c73e0nZ53ti7GVFX.html) |
| 广志信息 | AI产品经理 | 21-31K | [链接](https://www.zhipin.com/job_detail/00b658b5e21d4fb10nB_2tq4FVVR.html) |
| 猎户星空 | AI产品经理（AI Native） | 26-41K | [链接](https://www.zhipin.com/job_detail/3d72d70290da61920nd839S1EFBW.html) |
| 金云智联 | AI产品经理 | 11-18K | [链接](https://www.zhipin.com/job_detail/d2cbaad3ffb615e30nd439q8F1ZW.html) |

## 依赖

- [Kimi Work](https://kimi.moonshot.cn) / Kimi Code
- [Kimi WebBridge](https://kimi.com/features/webbridge)（本地浏览器控制）
- Boss 直聘账号（已登录状态）

## 标签

`kimi-work` `kimi-code` `web-bridge` `job-hunting` `automation` `boss-zhipin` `skill`

## License

MIT © 2025
