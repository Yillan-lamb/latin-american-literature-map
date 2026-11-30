-- WCD-12: formal admission of three curation-citation sources for the Rosa pages
-- (V1-ENT-0217 / V1-ENT-0218 / V1-ENT-0219). Scope-only migration on the main baseline.
-- Approved by USER event e125 (2026-11-29T13:16:35.902+08:00): source admission only;
-- registered as DEC-093; approval packet SHA-256 d92433af78326c81096577a0e2bcbe567a866fa51058a82086ea111448082806.
-- Rebuilt per DEC-093 subsection PM-WCD12-ROSA-ESC02-20261130-01 on main 15adb0e:
-- migrations 0036-0058 are already part of the root chain, and SRC-0655, SRC-0656 and
-- SRC-0650 already exist in the master database (added by 0043_wcd10_b08_author_works
-- with their WCD-10 research scope). This migration therefore only sets
-- public_content_scope to the approval packet text verbatim. No rows are inserted and
-- no other column, card, fact, relationship or metadata value is changed.
-- The ESC-01 revision of the tests/test_migration_chain.py contiguity check is withdrawn.
UPDATE sources SET public_content_scope = 'Curation citation only for WCD-12 fields 522, 524, 525, 528, 530. Public release requires separate USER approval.' WHERE source_id = 'SRC-0655';
UPDATE sources SET public_content_scope = 'Curation citation only for WCD-12 fields 531, 533, 534, 537, 539. Public release requires separate USER approval.' WHERE source_id = 'SRC-0656';
UPDATE sources SET public_content_scope = 'Curation citation only for WCD-12 fields 541, 547, 549. Public release requires separate USER approval.' WHERE source_id = 'SRC-0650';
