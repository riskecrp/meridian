-- 028_comms_failed_route.sql
-- Comms sends are no longer copied to Discord on success (Send History holds
-- them). A send with any failed delivery is reported here instead, in the
-- Meridian Database channel. Announcements still post to FM Announcements when
-- "Also post in FM Discord" is ticked; the IC Memo Archive copy is retired.
INSERT OR IGNORE INTO ping_routes
  (key, group_key, label, description, source_hint, kind, channel_id, alt_channel_id, alt_label, mention_roles, dynamic_mentions, sort)
VALUES
  ('comms.failed','comms','Comms send failed','An announcement or IC communication did not reach every selected faction channel; lists what was delivered and what failed.','communications/actions.js','channel','1457201300583485491','','','[]','',30);
DELETE FROM ping_routes WHERE key = 'comms.ic.fm';
