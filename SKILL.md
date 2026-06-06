---
name: boss-job-hunter
description: |
  在 Boss 直聘（zhipin.com）上高效搜索岗位、筛选职位并批量打招呼投递。
  当用户说"帮我投简历"、"在 Boss 上找工作"、"批量打招呼"、"投递岗位"时触发。
  封装了页面元素定位模板，避免每次重新探索 DOM 结构。
---

# Boss 直聘岗位投递助手

> 一个 Kimi Work / Kimi Code 的 Skill，用于自动化 Boss 直聘岗位投递流程。
> 
> **标签**: `kimi-work` `kimi-code` `web-bridge` `job-hunting` `automation`

## 前置检查

1. 先检查 WebBridge 状态：`curl -s http://127.0.0.1:10086/status`
2. 使用 session: `"boss-job"` 保持操作连贯

## 最优投递流程（已验证）

**核心原则：列表页提取 URL → 详情页逐个投递**

### Step 1: 打开搜索列表页（URL 直接导航）

```
https://www.zhipin.com/web/geek/job?query=<关键词>&city=101010100
```
- `city=101010100` 是北京
- 关键词直接 URL encode
- **不要**填搜索框再点按钮

### Step 2: 提取岗位详情页 URL

在列表页用 evaluate 提取所有 `job_detail` 链接：

```javascript
(() => {
  const cards = document.querySelectorAll('.job-card-wrapper, [class*="job-card"]');
  let jobs = [];
  for (let i = 0; i < cards.length; i++) {
    const link = cards[i].querySelector('a');
    if (link && link.href && link.href.includes('job_detail')) {
      // 去重
      if (!jobs.find(j => j.href === link.href)) {
        const titleEl = cards[i].querySelector('.job-name, [class*="job-name"], h3');
        const salaryEl = cards[i].querySelector('.job-salary, [class*="salary"]');
        jobs.push({
          index: jobs.length,
          title: titleEl ? titleEl.textContent.trim() : 'unknown',
          salary: salaryEl ? titleEl.textContent.trim() : 'unknown',
          href: link.href
        });
      }
    }
  }
  return JSON.stringify({count: jobs.length, jobs: jobs});
})()
```

**注意去重**：列表页中同一个岗位可能在多个嵌套元素中出现。

### Step 3: 逐个导航到详情页投递

对每个提取的 URL：

```bash
curl -s -X POST http://127.0.0.1:10086/command \
  -H 'Content-Type: application/json' \
  -d '{"action":"navigate","args":{"url":"<job_detail_url>"},"session":"boss-job"}'
```

等 2 秒加载，然后点击详情页的"立即沟通"：

```javascript
(() => {
  // 详情页按钮 class 是 btn-startchat（不是 op-btn-chat）
  const btn = document.querySelector('.btn-startchat');
  if (btn) {
    btn.click();
    return 'clicked .btn-startchat';
  }
  // fallback: 按文本找
  const all = document.querySelectorAll('a, button');
  for (let el of all) {
    if (el.textContent && el.textContent.trim() === '立即沟通') {
      el.click();
      return 'clicked by text fallback';
    }
  }
  return 'chat button not found';
})()
```

### Step 4: 验证弹窗并关闭

检查是否出现"已向BOSS发送消息"弹窗：

```javascript
(() => {
  const all = document.querySelectorAll('*');
  for (let el of all) {
    if (el.textContent && el.textContent.includes('已向BOSS发送消息')) {
      return JSON.stringify({success: true, text: el.textContent.substring(0,100)});
    }
  }
  return JSON.stringify({success: false});
})()
```

关闭弹窗：

```javascript
(() => {
  const closeBtn = document.querySelector('.dialog-close, .icon-close, [class*="close"]');
  if (closeBtn) { closeBtn.click(); return 'closed'; }
  const mask = document.querySelector('.dialog-mask, [class*="mask"]');
  if (mask) { mask.click(); return 'clicked mask'; }
  return 'no close button';
})()
```

## 页面结构对照表

| 页面 | 立即沟通按钮 | 弹窗关闭按钮 |
|------|-------------|-------------|
| **列表页** | `.op-btn-chat` | `.btn-default`（留在此页） |
| **详情页** | `.btn-startchat` | `.dialog-close` / `.icon-close` |

## 废弃方案（不要再用）

- ❌ **点击左侧卡片切换详情**：不稳定，右侧详情不更新
- ❌ **猜坐标点击**：不可靠，页面滚动后坐标失效
- ❌ **填搜索框+点搜索按钮**：容易触发反爬（请求不合法121错误）

## 常见岗位搜索关键词

- `AI产品经理`
- `Prompt工程师`
- `AI运营`
- `智能体工程师`
- `AIGC`
- `AI应用工程师`
