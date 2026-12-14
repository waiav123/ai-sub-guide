# 订阅手记 — 海外 AI 订阅付款与报错资料站

Published site: <https://waiav123.github.io/ai-sub-guide/>

一个只讲「怎么付、付不过怎么办、额度到底怎么算」的中文资料站，覆盖 ChatGPT、Claude、Gemini、Perplexity、Cursor、Copilot、Midjourney、Grok、Notion AI 等订阅。

## 页面怎么组织

- **总纲**：四种付款路径横向对比（海外卡直付、App Store 内购、礼品卡兑换码、第三方代付）
- **怎么付**：代充报价的构成、代充靠谱吗的八条硬指标、支付宝三条路、外区 Apple ID、USDT
- **买什么形态**：档位选型、共享号的风险、团队版席位、API 与 Plus、年付月付、退款通道
- **出了事怎么办**：自动续费失败、扣款失败重试、卡被拒、扣款未生效、设备上限、会话过期、Codex 额度、身份验证、账号申诉
- **按产品查**：区域价差、Gemini 家庭组、Claude Max 与 Ultra、Perplexity Pro 与 Max 的区分

## 写作口径

1. 先给官方原文，再给第三方说法，两者分开写。
2. 官方没给的数字一律标「未公布」，不用第三方推算补位。
3. 每页至少两张表：一张回答「是什么」，一张回答「怎么核」。
4. 结构与结构化数据：每页 `FAQPage` JSON-LD、canonical、sitemap 收录。

## 站点文件

- `*.html` — 页面本体，纯静态、无脚本依赖
- `style.css` — 全站样式
- `sitemap.xml` / `robots.txt` — 收录配置
- `gen-sitemap.ps1` — 由页面清单生成 sitemap

内容依据公开文档与实测整理，价格与政策以官方页面为准。
