locals {
  # Create a map of categories, each containing a map of channels
  category_channel_map = {
    for category_name, category_data in module.yaml.data.categories :
    category_name => {
      for channel_name in category_data.spec.channels :
      channel_name => category_data
    }
  }

  # Flatten the nested map into a single map of channel_name to category_data
  channel_to_category = merge(values(local.category_channel_map)...)

  # Discord user snowflake IDs for private channel access control
  user_ids = {
    crowlex  = "1028665851588657263"
    euphoria = "1510342663701004318"
    hermes   = "1504207550097260716"
    jazzlyn  = "777140685118898176"
    moira    = "1512927492577689620"
    nova     = "1513218263885287584"
    techinik = "1381694540964040714"
    titan-ai = "1513107170533703730"
    tyriis   = "713481031768080388"
  }

  # Discord role snowflake IDs for private channel access control
  role_ids = {
    admin                = "829004846152941648"
    techtales-automation = "1107402875816128657"
    euphoria             = "1510417332365824203"
    family               = "1110219523363184763"
    hermes-agent         = "1504215440531132418"
    moira                = "1512930140341014578"
    musicbot             = "1166855250758615063"
    nova                 = "1513219994979139698"
    octocat              = "1369751387105263728"
    titan-ai             = "1513110002624233555"
  }

  # @everyone role ID is always the server/guild ID in Discord
  everyone_role_id = module.server["techtales.io"].data.id

  # Permission bitmasks used:
  # VIEW_CHANNEL (0x400)        = 1024
  # SEND_MESSAGES (0x800)       = 2048
  # READ_MESSAGE_HISTORY (0x10000) = 65536
  # read + write + history = 1024 + 2048 + 65536 = 68608
  perms_read_write_history = "68608"
  perms_view_channel       = "1024"

  # Targets with spec.permissions.private set to true
  private_targets = merge(
    {
      for channel_name, channel_data in module.yaml.data.channels :
      "channel:${channel_name}" => {
        id = module.channel[channel_name].data[0].id
      }
      if try(channel_data.spec.permissions.private, false)
    },
    {
      for category_name, category_data in module.yaml.data.categories :
      "category:${category_name}" => {
        id = module.category[category_name].data.id
      }
      if try(category_data.spec.permissions.private, false)
    },
  )

  # User overwrites for targets with spec.permissions.private set to true
  user_overwrites = {
    for entry in flatten([
      for target, users in merge(
        {
          for channel_name, channel_data in module.yaml.data.channels :
          "channel:${channel_name}" => try(channel_data.spec.permissions.users, [])
          if try(channel_data.spec.permissions.private, false)
        },
        {
          for category_name, category_data in module.yaml.data.categories :
          "category:${category_name}" => try(category_data.spec.permissions.users, [])
          if try(category_data.spec.permissions.private, false)
        },
        ) : [
        for user in users : {
          key  = "${target},user:${user}"
          id   = local.private_targets[target].id
          user = user
        }
      ]
      ]) : entry.key => {
      id   = entry.id
      user = entry.user
    }
  }

  # Role overwrites for targets with spec.permissions.private set to true
  role_overwrites = {
    for entry in flatten([
      for target, roles in merge(
        {
          for channel_name, channel_data in module.yaml.data.channels :
          "channel:${channel_name}" => try(channel_data.spec.permissions.roles, [])
          if try(channel_data.spec.permissions.private, false)
        },
        {
          for category_name, category_data in module.yaml.data.categories :
          "category:${category_name}" => try(category_data.spec.permissions.roles, [])
          if try(category_data.spec.permissions.private, false)
        },
        ) : [
        for role in roles : {
          key  = "${target},role:${role}"
          id   = local.private_targets[target].id
          role = role
        }
      ]
      ]) : entry.key => {
      id   = entry.id
      role = entry.role
    }
  }
}
