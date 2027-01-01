-- ----------------------------------------------------------------
-- Custom update of this fork: no version guard and no db_version row,
-- since a number of its own would make the upstream update with the
-- same number be skipped. Safe to run again with every updates run.
-- ----------------------------------------------------------------

-- Ravaged Cadaver (10381): creature_ai_scripts has its death event twice,
-- 1038102 and 1038103, with the same event and actions (only event_flags
-- differs, which has no effect here). Both summon a Broken Cadaver
-- (16324), so two rise instead of one, and the emote text shows twice.
-- Keep 1038102.
DELETE FROM `creature_ai_scripts` WHERE `id` = 1038103 AND `creature_id` = 10381 AND `event_type` = 6 AND `action1_param1` = 16324;
