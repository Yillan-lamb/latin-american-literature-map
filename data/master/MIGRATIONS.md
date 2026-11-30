# 主库迁移记录

V1.0.0 发布快照是不可变历史基线；当前开发主库已在该基线上通过 append-only migration `0001`—`0059` 扩展。迁移文件位于 `migrations/`，可运行 `scripts/validate_migration_replay.py`，从 `data/staging/v1_candidate/V1_CANDIDATE.sqlite` 按序重放并与 `V1_MASTER.sqlite` 的全部表进行比较。

每个后续变更必须：

1. 在本目录的 `migrations/` 生成有序 SQL 文件，例如 `0001_add_source.sql`；
2. 先经过 Reviewer，记录 task ID、范围、来源和版本影响；
3. 用 `scripts/apply_migration.py` 在事务中执行；
4. 通过 `scripts/validate_master.py` 后，再用 `scripts/export_from_sqlite.py` 重建公开导出；
5. 将迁移文件、QA 报告、导出清单和 CHANGELOG 一并交给版本门禁。

迁移 ID 永不复用；实体合并/拆分必须保留映射或重定向，不能静默删除旧 ID。

2026-11-30：`0059_wcd12_rosa_sources`（task `WCD-12`，reviewer `USER`，DEC-093）只对`sources`已有的三行（`SRC-0650`、`SRC-0655`、`SRC-0656`）各执行一条`UPDATE`，把`public_content_scope`改为USER审批单文本（限定为各自对应的WCD-12字段）；不新增行，不改`metadata`、Schema、资料卡、事实或关系。`data/exports/wcd10-type-correction/`未随本次迁移重建。WCD-10冻结检查点oracle（`scripts/qa_wcd10_type_correction.py`、`tests/test_wcd10_ci_oracles.py`与CI的`--expected-migrations 58`）钉在`0058`，含`0059`时预期失败；`0059`的登记须待oracle重定（单独PR）合入后处理。
