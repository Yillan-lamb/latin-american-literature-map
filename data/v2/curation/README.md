# V2 Curation Data

本目录保存 V2 策展展示层，规范见 [`docs/data/V2_CURATION_SCHEMA.md`](../../../docs/data/V2_CURATION_SCHEMA.md)。

当前目录保存活动的 V2 策展输入与公众内容输出：`CURATION_ENTRIES.csv` 有 58 行（54 条 `auto_approved`、4 条 `hold`），`CURATION_SELECTIONS.csv` 有 23 行（全部 `auto_approved`），`CURATION_RECOMMENDATIONS.csv` 有 2 行（1 条 `user_review`、1 条 `hold`），`PUBLIC_CONTENT.json` 覆盖 61 位作者、170 部作品/合集和 25 个地点。依据 USER 2026-12-01 指示（公开版 0.1.1），`PUBLIC_CONTENT.json` 的字段批准状态为：`auto_approved` 2136 个字段（作者 592、作品 1445、地点 99，含 `reviewer=USER` 的转正与 10 个已验收 wrapper 正文）、`hold` 21 个字段（作者 7、作品 13、地点 1，保持不动）。WCD-08 的 `CURATION_ANECDOTES.json` 正式登记 133 条趣闻（95 条 USER 批准、38 条 hold），`CURATION_ANECDOTE_SOURCES.json` 登记 119 项来源；其中 95 条批准内容投影至公开作者页。当前 Research 内容仍对应开发主库的 377 个实体、1027 条事实、334 条关系、795 条来源和 261 张内容卡。

`data/v2/qa/V2_CURATION_BATCH_BUILD.json` 保留的是 `V2-S5-002`（2026-08-11）首轮批量草稿的历史 QA 快照（当时 51 条记录），不是当前策展清单；当前范围以本目录中的活动文件、`PUBLIC_CONTENT.json` 及其内容质量/Web Data 验证为准。此目录不回写 `data/master/V1_MASTER.sqlite`，也不承载新的研究事实或正式研究关系。
