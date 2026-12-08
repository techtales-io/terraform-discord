# Channel permission overrides from spec.permissions on channels and categories.
# private: deny @everyone VIEW_CHANNEL.
# users and roles: allow read, write and history.

resource "discord_channel_permission" "deny_everyone" {
  for_each     = local.private_targets
  channel_id   = each.value.id
  type         = "role"
  overwrite_id = local.everyone_role_id
  deny         = tonumber(local.perms_view_channel)
  allow        = 0
}

resource "discord_channel_permission" "allow_user" {
  for_each     = local.user_overwrites
  channel_id   = each.value.id
  type         = "user"
  overwrite_id = local.user_ids[each.value.user]
  deny         = 0
  allow        = tonumber(local.perms_read_write_history)
}

resource "discord_channel_permission" "allow_role" {
  for_each     = local.role_overwrites
  channel_id   = each.value.id
  type         = "role"
  overwrite_id = local.role_ids[each.value.role]
  deny         = 0
  allow        = tonumber(local.perms_read_write_history)
}
