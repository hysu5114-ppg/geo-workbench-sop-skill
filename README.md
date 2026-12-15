# GEO 工作台 SOP · v2.1.0

核心词和场景句确定后，如何把 AI 回答里的问题转成运营能执行的文章计划？这套中文 Agent Skill 由 Bomin GEO Team 整理，面向负责 B2B 项目的项目经理、内容运营和监测人员。

| 阶段 | 操作与交付 |
| --- | --- |
| [01 配置工具](references/01-feishu-and-mcp-setup.md) | 配置飞书多维表格 API 和新榜智汇 MCP，验证账户可读取目标项目 |
| [02 诊断回答](references/02-liyong-xinbang-zuo-zhenduan.md) | 对照原始回答、竞品与引用页面，逐题记录品牌缺失或信息错误 |
| [03 搭建工作台](references/03-geo-workbench-and-six-fields.md) | 按 13 张表的结构组织问句、内容与证据，用[六字段模板](assets/templates/article-plan-template.md)制定写作方向 |
| [04 发布与复盘](references/04-check-publish-sync-review.md) | 检查成稿，登记发布链接，按固定周期复核品牌提及和直接引用 |

## 安装

下载并解压发布包。只用 Codex 时，把含有 SKILL.md 的文件夹复制到 ~/.codex/skills/geo-workbench-sop-skill，重新打开客户端。其他客户端请按各自的技能目录安装。

需要安装到多个客户端时，在解压目录打开终端。Windows PowerShell 运行 ` .\install.ps1 `，macOS 或 Linux 运行 `bash ./install.sh`。脚本写入通用 .agents 目录和检测到的客户端目录。遇到同名目录会跳过。升级前请将旧目录备份到技能目录之外。

## 第一次使用

> 请使用 geo-workbench-sop-skill。核心词是“企业官网定制”，场景句是“苏州网站建设公司有哪些？”。先检查飞书和新榜智汇连接，再读取已有报告，列出推荐理由和缺失的证据。先给我预览，暂不写入飞书。

仓库提供操作指引、模板和安装脚本。实际读写依赖 AI 客户端的工具能力、飞书应用权限及新榜智汇报告访问权。安装脚本只复制文件。请在本机配置凭证，别把密钥、客户数据或报告链接提交到仓库或公开 Issue。

[技能入口](SKILL.md) · [评估用例](evals/geo-workbench-sop-skill.eval.md) · [历史验证记录](VERIFICATION.md) · [MIT 许可](LICENSE)