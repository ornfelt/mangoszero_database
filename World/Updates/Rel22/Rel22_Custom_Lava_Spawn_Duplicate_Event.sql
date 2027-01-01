-- ----------------------------------------------------------------
-- Custom update of this fork: no version guard and no db_version row,
-- since a number of its own would make the upstream update with the
-- same number be skipped. Safe to run again with every updates run.
-- ----------------------------------------------------------------

-- Lava Spawn (12265): creature_ai_scripts has its summon event twice,
-- 1226503 and 1226504, with the same event and actions (only event_flags
-- differs, which has no effect here). Both cast Split (19570), so one
-- Lava Spawn becomes three new ones instead of two. Keep 1226503.
DELETE FROM `creature_ai_scripts` WHERE `id` = 1226504 AND `creature_id` = 12265 AND `event_type` = 17 AND `action1_param1` = 19570;
