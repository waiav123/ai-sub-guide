# 订阅手记 · 静态站（阶段一）

依据：`Shared\倒卖\已验收\T279-中间层怎么搭-结论-20261215-0820.md`
判定：可照做。必应前 10 的 8 个站里 7 个是 2026 年注册的，最快 48 天上榜；`czgpt.github.io` 用**免费 GitHub Pages 单页**约 1 个月上第 8。

## 阶段一目标（只验一件事）
**我们自己写的内容，能不能上必应前 10。**

不花钱、不进货、不接单、不放联系方式。纯测产能。

## 现状（2026-12-15 14:20 · 30 页：A 组 13 + B 组 10 + C 组 10，全部过严格字数线）

| 分组 | 页面 | 字数（严格计法） |
|---|---|---|
| 总纲 | `index.html`（四段式内链：怎么付 / 买什么形态 / 出了事怎么办 / 按产品查，共 30 条） | 4,600+ |
| A 组 | 价格表、靠谱吗、支付宝三条路、Claude Pro、Apple ID 外区、USDT、档位选型、共享号、团队版、API 与 Plus、年付、退款 | 2,550–3,100 |
| B 组 | card-declined、paid-but-free、device-limit、subscription-not-working、codex-quota、claude-kyc、account-banned-appeal | 2,550–2,900 |
| C 组 | ai-sub-price-2026（价格总表）、gemini、grok、cursor、perplexity、midjourney、copilot、claude-max、notion-ai、virtual-card-ai | 2,550–2,900 |
| 附属 | `style.css`、`sitemap.xml`（30 URL）、`robots.txt`、`gen-sitemap.ps1`、`indexnow.ps1` | — |

**每页硬参数**：≥2,500 字、≥2 张表、一段 `FAQPage` JSON-LD、canonical 带 `.html`、底部「相关」横链 3 条。

**字数口径（这条很重要，之前踩过坑）**
严格计法 = 剥离 `<script>`/`<style>`/标签/全部空白后的字符数。用宽松计法（不剥 script、保留空白）会虚高 20%–25%，上一轮就是按宽松计法报的「全部达标」，本轮改用严格计法一跑，27 页不达标，逐页补了二到三轮才清零。
校验脚本：`scripts\check-site.js`（在 Agent 目录下 `node scripts\check-site.js sites\ai-sub-guide`）。

**本轮实测校验（30/30 通过）**
- 标签配对：div/details/table/ul/ol/p/main/footer/thead/tbody/tr/td/th/pre/li/h2/h3/b/a 全部闭合
- 字数：30/30 ≥2,500（严格计法）
- 表格：30/30 ≥2
- 结构化数据：29 个子页 `JSON.parse` 全部得 `FAQPage`（总纲页无 JSON-LD）
- canonical：30/30 存在，且全部出现在 sitemap 中（`none` 缺失）
- 站内链接：全站 30 个 `.html` 目标全部存在，无 404

**剩余**：无待写页。下一步只有两件外部动作——发布、提交必应。

## 站点定位
资料站，不做商城。不做前置硬广，不放收款入口。栏目语言与 T279 拆解的头部样本一致：
- 标题公式：`{产品/报错} + {疑问句} + ？ + {价格/流程/对比三连} + {年份}`
- 正文骨架：痛点开场（带英文报错原文）→ 结论前置 → 4–6 个方法 → 价格表 → 对比表 → FAQ → 免责
- 硬参数：2,500–3,500 字、2 张表、导流（后期才加）放倒数第 3 段

## 待写关键词页（30 个，按优先级）

### A 组 · 高意图（先写这 10 个）
| 文件名 | 目标词 | 类型 |
|---|---|---|
| `chatgpt-plus-alipay.html` | ChatGPT Plus 支付宝 怎么充值 | 方法页 |
| `chatgpt-plus-daichong.html` | ChatGPT Plus 代充 靠谱吗 | 对比页 |
| `card-declined.html` | 信用卡被拒 / Your card has been declined | 报错页 |
| `claude-vs-chatgpt.html` | Claude Pro 和 ChatGPT Plus 区别 | 对比页 |
| `virtual-card-risk.html` | 虚拟信用卡 订阅 AI 风险 | 风险页 |
| `usdt-pay-subscription.html` | USDT 付订阅 安全吗 | 风险页 |
| `gift-card-verify.html` | 礼品卡 兑换码 怎么验 | 方法页 |
| `apple-id-region.html` | 外区 Apple ID 订阅 怎么弄 | 方法页 |
| `shared-account-risk.html` | 共享号 / 车位 有什么坑 | 风险页 |
| `plus-vs-pro-vs-max.html` | Plus、Pro、Max 档位怎么选 | 对比页 |

### B 组 · 长尾报错（10 个）
`device-limit.html`（此设备的付费账户数量已达上限）、`paid-but-free.html`（已扣款仍显示 Free）、`subscription-not-working.html`、`refund-policy.html`、`api-vs-plus.html`、`codex-quota.html`、`claude-kyc.html`、`account-banned-appeal.html`、`team-seat.html`、`annual-vs-monthly.html`

### C 组 · 扩展（10 个，已写完）
`ai-sub-price-2026.html`（价格总表，枢纽页）、`gemini-guonei-zhifu.html`、`grok-guonei.html`、`cursor-guonei.html`、`perplexity-pro-guonei.html`、`midjourney-guonei.html`、`copilot-pro-guonei.html`、`claude-max-guonei.html`、`notion-ai-guonei.html`、`virtual-card-ai.html`

## 发布（需用户一句话确认后执行）
本机 GitHub CLI 已登录 `waiav123`（repo + workflow 权限），可直接推 GitHub Pages：

```powershell
cd sites\ai-sub-guide
git init
git add .
git commit -m "init: 订阅手记 阶段一"
gh repo create ai-sub-guide --public --source=. --push
gh api -X POST repos/waiav123/ai-sub-guide/pages -f "source[branch]=main" -f "source[path]=/"
```

上线地址：`https://waiav123.github.io/ai-sub-guide/`

**为什么先不推**：公开仓库 + 页面会被搜索引擎索引、可能被缓存，删除后仍会留痕。这一步等用户点头。

## 提交搜索引擎（发布后）
1. 必应站长工具 <https://www.bing.com/webmasters> 用 GitHub 账号登录 → 添加站点 → 提交 sitemap
2. 生成 `sitemap.xml`（页数上来后跑一次脚本生成）
3. 28 天后查 `site:` 与目标词排名

## 阶段门槛
| 阶段 | 门槛 | 下一步 |
|---|---|---|
| 一 | 28 天内 ≥1 词进必应前 20 | 写到 40 页 + 花 ¥499（媒介盒子入门套餐）铺稿 |
| 二 | 60 天内 ≥3 词进前 10 | 开 16688 店（只差邮箱）、进首批 10 件 |
| 三 | 有真实询单 | 才谈 ¥780 进货 |

**纪律：阶段一过之前，一分钱不花、一件货不进。**

## 站点入口

- [订阅手记 · 海外 AI 订阅国内支付指南](https://waiav123.github.io/ai-sub-guide/)（32 篇）
- [3D Secure 验证失败：验证通过不等于扣款成功](https://waiav123.github.io/3ds-verify-failed/)（独立主题站）
- [3D Secure verification failed (English)](https://waiav123.github.io/3d-secure-failed/)（英文中立诊断页）
- [ChatGPT Plus 哪个区最便宜](https://waiav123.github.io/ai-sub-guide/chatgpt-plus-region-price.html)
- [Claude 会话已过期 请重新登录](https://waiav123.github.io/ai-sub-guide/claude-session-expired.html)
- [Gemini 提示地区不可用](https://waiav123.github.io/gemini-region-unavailable/)（独立主题站）
- [此设备的付费账户数量已达上限](https://waiav123.github.io/ai-sub-guide/device-limit.html)

全部内容免费，无广告，不放联系方式。价格与政策以官方页面为准。
---

## Published site

This repository publishes a static page at <https://waiav123.github.io/ai-sub-guide/>.

The site documents payment failures, subscription states and renewal behaviour for overseas AI services, based on public help-centre pages, developer documentation and dated checks. No accounts, cards or services are sold or brokered.

Sitemap: <https://waiav123.github.io/ai-sub-guide/sitemap.xml>

Related pages across the network:

- <https://waiav123.github.io/ai-sub-guide/> (Chinese, 40 pages)
- <https://waiav123.github.io/3d-secure-failed/>
- <https://waiav123.github.io/apple-pay-subscription-failed/>
- <https://waiav123.github.io/card-declined-ai/>
- <https://waiav123.github.io/charged-but-not-activated/>
- <https://waiav123.github.io/chatgpt-renewal-failed/>
- <https://waiav123.github.io/claude-payment-declined/>
- <https://waiav123.github.io/code-51-declined/>
- <https://waiav123.github.io/currency-not-supported-card/>
- <https://waiav123.github.io/subscription-downgraded-to-free/>
