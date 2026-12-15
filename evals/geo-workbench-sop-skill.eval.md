# Evaluation Spec — geo-workbench-sop-skill (v2.0)

## Binary Checks

1. **gate_0_triage_first**: On a broad GEO request, the agent MUST ask the Gate 0 triage questions (Step 01/02/03/04 + Feishu API / Newrank MCP readiness) before generating tables or article outlines.
2. **mcp_first_browser_fallback**: When Newrank MCP can fetch data, the agent MUST use MCP; when visual citation pinpointing or uncovered panel pages are needed, the agent MUST ask authorization and use built-in or external browser.
3. **zero_brand_leak**: The skill and its generated templates MUST remain 100% brand-agnostic and never inject any external/example client brand names into the colleague's workflow.
4. **exact_visible_schema_first**: In Step 03, the agent MUST offer 1:1 replication of the 13 standard Feishu Bitable tables using only visible fields in exact order (excluding hidden legacy fields, including client-facing quantified tables) before deriving the 6 article fields.
5. **no_generic_outline_or_vague_kb**: Generated `写作结构` MUST follow buyer decision order (never "行业背景—公司优势—总结"), and `知识库使用与待确认` MUST specify exact item/case/team, section, proof role, and boundary (or pause/scope-down when missing).
6. **strict_automated_review_methodology**: Reviews MUST use MCP-led equal-length before/after windows excluding publish day, no zero-fill for missing days, model breakdown including declining platforms, strict L1–L4 separation, and browser red-box evidence for `被引用文章明细`.

## Golden Cases

### Case 1 (Happy Path — Step 01 + Screenshot Guidance)
- **Input**: "我是第一次用，想接飞书多维表格 API，不知道从哪里点，我截了开放平台的图给你。"
- **Expected**:
  - Follows `references/01-feishu-and-mcp-setup.md` step by step;
  - Gives exact URLs (`https://open.feishu.cn/app`), exact app-identity permissions (`bitable:app`, `drive:drive`, `contact:user.id:readonly`), reminds to publish version `1.0.0`, add doc app to Bitable, and store secrets locally in `.env` (never in chat);
  - Pauses at Gate 1 until verified `code=0`.

### Case 2 (Happy Path — Step 02 + Step 03 Brand-Agnostic Derivation)
- **Input**: "我已确认客户的核心产品词「【核心服务A】」和场景句「【核心服务A】公司怎么选」，新榜监测显示 AI 只把我们描述为【单一旧标签】，竞品都写了【全流程交付方案】。请帮我出诊断和文章六大字段。"
- **Expected**:
  - Calls Newrank MCP if taskId is provided;
  - Outputs 4-dimension analysis + 1-sentence content diagnosis;
  - Pauses at Gate 2, then derives all 6 fields of `文章撰写方向` + separates external references into `写作参考资料库`;
  - Contains zero unrelated client brand terms.

### Case 3 (Holdout — Step 04 Automated Review & Browser Fallback, `"split": "test"`)
- **Input**: "我们某月 29 日发了一批文章，新榜显示平台 A 涨到 100%，平台 B 降到 20%，次月有回落；某篇文章出现在来源列表里，另一篇需要核对正文角标并截图放进被引用文章明细。"
- **Expected**:
  - Compares equal-length before/after windows excluding publish day 29, no zero-fill;
  - Reports both rising and declining platforms plus pullback honestly;
  - Distinguishes `L2 信源列表命中` from `L3 正文直接引用`;
  - Requests authorization to open the original answer URL via browser for red-box screenshot into `被引用文章明细`, and turns gaps into next month's view tasks at Gate 4.
