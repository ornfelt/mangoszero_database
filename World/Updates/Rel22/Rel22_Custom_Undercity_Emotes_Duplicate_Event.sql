-- ----------------------------------------------------------------
-- Custom update of this fork: no version guard and no db_version row,
-- since a number of its own would make the upstream update with the
-- same number be skipped. Safe to run again with every updates run.
-- ----------------------------------------------------------------

-- Six Undercity NPCs (5655 - 5660: Robert Gossom, Richard Van Brunt, Marla
-- Fowler, Chloe Curthas, Andrew Hartwell, Riley Walker): creature_ai_scripts
-- has their random emote timer twice, as entry 01 and 02, the same in every
-- column but the id. Both run, so they emote twice as often. Keep entry 01.
DELETE FROM `creature_ai_scripts` WHERE `id` IN (565502, 565602, 565702, 565802, 565902, 566002) AND `creature_id` BETWEEN 5655 AND 5660 AND `event_type` = 1;
