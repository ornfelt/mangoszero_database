-- ----------------------------------------------------------------
-- Custom update of this fork: no version guard and no db_version row,
-- since a number of its own would make the upstream update with the
-- same number be skipped. Safe to run again with every updates run.
-- ----------------------------------------------------------------

-- Ancient Core Hound (11673): creature_ai_scripts has its Lava Breath
-- (19272) timer twice, 1167304 and 1167326, with the same times and action
-- (only event_flags differs, which has no effect here). Both run, so it
-- casts Lava Breath about twice as often as intended. Keep 1167304.
DELETE FROM `creature_ai_scripts` WHERE `id` = 1167326 AND `creature_id` = 11673 AND `event_type` = 0 AND `action1_param1` = 19272;
