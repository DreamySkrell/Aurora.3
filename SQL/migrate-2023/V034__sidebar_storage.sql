-- Sidebar storage tree preferences: whether containers open in the sidebar or in windows,
-- and which worn slots start pinned (a list2params list of slot labels).
ALTER TABLE `ss13_player_preferences`
  ADD COLUMN `storage_in_sidebar` TINYINT(1) NOT NULL DEFAULT 1 AFTER `cursor_theme`,
  ADD COLUMN `sidebar_storage_pins` VARCHAR(512) DEFAULT NULL AFTER `storage_in_sidebar`;
