moved {
  from = discord_server.techtales
  to   = module.server["techtales.io"].discord_server.main
}

moved {
  from = discord_category_channel.family
  to   = module.category["family"].discord_category_channel.main
}

moved {
  from = discord_category_channel.voice
  to   = module.category["voice-channels"].discord_category_channel.main
}

moved {
  from = discord_category_channel.home_automation
  to   = module.category["home-automation"].discord_category_channel.main
}

moved {
  from = discord_category_channel.home_ops_talos_flux
  to   = module.category["home-ops"].discord_category_channel.main
}

moved {
  from = discord_category_channel.general
  to   = module.category["general"].discord_category_channel.main
}

moved {
  from = discord_text_channel.chat
  to   = module.channel["chat"].discord_text_channel.main[0]
}

moved {
  from = discord_text_channel.configs
  to   = module.channel["configs"].discord_text_channel.main[0]
}

moved {
  from = discord_text_channel.crowlex
  to   = module.channel["crowlex"].discord_text_channel.main[0]
}
# discord_text_channel.floor_heating
moved {
  from = discord_text_channel.floor_heating
  to   = module.channel["floor-heating"].discord_text_channel.main[0]
}
# discord_text_channel.food
moved {
  from = discord_text_channel.food
  to   = module.channel["food"].discord_text_channel.main[0]
}
# discord_text_channel.gametime
moved {
  from = discord_text_channel.gametime
  to   = module.channel["gametime"].discord_text_channel.main[0]
}
# discord_text_channel.holidays
moved {
  from = discord_text_channel.holidays
  to   = module.channel["holidays"].discord_text_channel.main[0]
}
# discord_text_channel.home_automation
moved {
  from = discord_text_channel.home_automation
  to   = module.channel["home-automation"].discord_text_channel.main[0]
}
# discord_text_channel.info
moved {
  from = discord_text_channel.info
  to   = module.channel["info"].discord_text_channel.main[0]
}
# discord_text_channel.links
moved {
  from = discord_text_channel.links
  to   = module.channel["links"].discord_text_channel.main[0]
}
# discord_text_channel.nas
moved {
  from = discord_text_channel.nas
  to   = module.channel["nas"].discord_text_channel.main[0]
}
# discord_text_channel.reviews
moved {
  from = discord_text_channel.reviews
  to   = module.channel["reviews"].discord_text_channel.main[0]
}
# discord_text_channel.service_incidents
moved {
  from = discord_text_channel.service_incidents
  to   = module.channel["service-incidents"].discord_text_channel.main[0]
}
# discord_text_channel.talos_flux_botkube
moved {
  from = discord_text_channel.talos_flux_botkube
  to   = module.channel["botkube"].discord_text_channel.main[0]
}
# discord_text_channel.talos_flux_flux_system
moved {
  from = discord_text_channel.talos_flux_flux_system
  to   = module.channel["flux-system"].discord_text_channel.main[0]
}
# discord_text_channel.talos_flux_prometheus_alertmanager
moved {
  from = discord_text_channel.talos_flux_prometheus_alertmanager
  to   = module.channel["alerts"].discord_text_channel.main[0]
}
# discord_text_channel.techinik
moved {
  from = discord_text_channel.techinik
  to   = module.channel["techinik"].discord_text_channel.main[0]
}
# discord_text_channel.todos
moved {
  from = discord_text_channel.todos
  to   = module.channel["todos"].discord_text_channel.main[0]
}
# discord_text_channel.window_venting
moved {
  from = discord_text_channel.window_venting
  to   = module.channel["window-venting"].discord_text_channel.main[0]
}
# discord_voice_channel.afk
moved {
  from = discord_voice_channel.afk
  to   = module.channel["afk"].discord_voice_channel.main[0]
}
# discord_voice_channel.gaming
moved {
  from = discord_voice_channel.gaming
  to   = module.channel["gaming"].discord_voice_channel.main[0]
}
# discord_voice_channel.minecraft
moved {
  from = discord_voice_channel.minecraft
  to   = module.channel["minecraft"].discord_voice_channel.main[0]
}
# discord_voice_channel.stream
moved {
  from = discord_voice_channel.stream
  to   = module.channel["stream"].discord_voice_channel.main[0]
}
# discord_webhook.talos_flux_prometheus_alertmanager
moved {
  from = discord_webhook.talos_flux_prometheus_alertmanager
  to   = module.webhook["prometheus-alertmanager"].discord_webhook.main
}
# discord_webhook.talos_flux_botkube
moved {
  from = discord_webhook.talos_flux_botkube
  to   = module.webhook["botkube"].discord_webhook.main
}
# discord_webhook.talos_flux_flux_system
moved {
  from = discord_webhook.talos_flux_flux_system
  to   = module.webhook["flux-system"].discord_webhook.main
}

# hermes-tyriis -> euphoria channel rename
moved {
  from = module.channel["hermes-tyriis"].discord_text_channel.main[0]
  to   = module.channel["euphoria"].discord_text_channel.main[0]
}

moved {
  from = discord_channel_permission.deny_everyone["hermes-tyriis"]
  to   = discord_channel_permission.deny_everyone["euphoria"]
}

moved {
  from = discord_channel_permission.allow_owner["hermes-tyriis"]
  to   = discord_channel_permission.allow_owner["euphoria"]
}

moved {
  from = discord_channel_permission.allow_admin["hermes-tyriis"]
  to   = discord_channel_permission.allow_admin["euphoria"]
}

moved {
  from = discord_channel_permission.allow_hermes["hermes-tyriis"]
  to   = discord_channel_permission.allow_hermes["euphoria"]
}

# hermes-jazzlyn -> moira channel rename
moved {
  from = module.channel["hermes-jazzlyn"].discord_text_channel.main[0]
  to   = module.channel["moira"].discord_text_channel.main[0]
}

moved {
  from = discord_channel_permission.deny_everyone["hermes-jazzlyn"]
  to   = discord_channel_permission.deny_everyone["moira"]
}

moved {
  from = discord_channel_permission.allow_owner["hermes-jazzlyn"]
  to   = discord_channel_permission.allow_owner["moira"]
}

moved {
  from = discord_channel_permission.allow_admin["hermes-jazzlyn"]
  to   = discord_channel_permission.allow_admin["moira"]
}

moved {
  from = discord_channel_permission.allow_hermes["hermes-jazzlyn"]
  to   = discord_channel_permission.allow_hermes["moira"]
}

# hermes-crowlex -> titan-ai channel rename
moved {
  from = module.channel["hermes-crowlex"].discord_text_channel.main[0]
  to   = module.channel["titan-ai"].discord_text_channel.main[0]
}

moved {
  from = discord_channel_permission.deny_everyone["hermes-crowlex"]
  to   = discord_channel_permission.deny_everyone["titan-ai"]
}

moved {
  from = discord_channel_permission.allow_owner["hermes-crowlex"]
  to   = discord_channel_permission.allow_owner["titan-ai"]
}

moved {
  from = discord_channel_permission.allow_admin["hermes-crowlex"]
  to   = discord_channel_permission.allow_admin["titan-ai"]
}

moved {
  from = discord_channel_permission.allow_hermes["hermes-crowlex"]
  to   = discord_channel_permission.allow_hermes["titan-ai"]
}

# hermes-techninik -> nova channel rename
moved {
  from = module.channel["hermes-techninik"].discord_text_channel.main[0]
  to   = module.channel["nova"].discord_text_channel.main[0]
}

moved {
  from = discord_channel_permission.deny_everyone["hermes-techninik"]
  to   = discord_channel_permission.deny_everyone["nova"]
}

moved {
  from = discord_channel_permission.allow_owner["hermes-techninik"]
  to   = discord_channel_permission.allow_owner["nova"]
}

moved {
  from = discord_channel_permission.allow_admin["hermes-techninik"]
  to   = discord_channel_permission.allow_admin["nova"]
}

moved {
  from = discord_channel_permission.allow_hermes["hermes-techninik"]
  to   = discord_channel_permission.allow_hermes["nova"]
}

# owner channels -> spec.permissions

# euphoria
moved {
  from = discord_channel_permission.deny_everyone["euphoria"]
  to   = discord_channel_permission.deny_everyone["channel:euphoria"]
}

moved {
  from = discord_channel_permission.allow_owner["euphoria"]
  to   = discord_channel_permission.allow_user["channel:euphoria,user:tyriis"]
}

moved {
  from = discord_channel_permission.allow_hermes["euphoria"]
  to   = discord_channel_permission.allow_user["channel:euphoria,user:hermes"]
}

moved {
  from = discord_channel_permission.allow_admin["euphoria"]
  to   = discord_channel_permission.allow_role["channel:euphoria,role:admin"]
}

moved {
  from = discord_channel_permission.allow_euphoria
  to   = discord_channel_permission.allow_user["channel:euphoria,user:euphoria"]
}

# moira
moved {
  from = discord_channel_permission.deny_everyone["moira"]
  to   = discord_channel_permission.deny_everyone["channel:moira"]
}

moved {
  from = discord_channel_permission.allow_owner["moira"]
  to   = discord_channel_permission.allow_user["channel:moira,user:jazzlyn"]
}

moved {
  from = discord_channel_permission.allow_hermes["moira"]
  to   = discord_channel_permission.allow_user["channel:moira,user:hermes"]
}

moved {
  from = discord_channel_permission.allow_admin["moira"]
  to   = discord_channel_permission.allow_role["channel:moira,role:admin"]
}

moved {
  from = discord_channel_permission.allow_moira
  to   = discord_channel_permission.allow_user["channel:moira,user:moira"]
}

# titan-ai
moved {
  from = discord_channel_permission.deny_everyone["titan-ai"]
  to   = discord_channel_permission.deny_everyone["channel:titan-ai"]
}

moved {
  from = discord_channel_permission.allow_owner["titan-ai"]
  to   = discord_channel_permission.allow_user["channel:titan-ai,user:crowlex"]
}

moved {
  from = discord_channel_permission.allow_hermes["titan-ai"]
  to   = discord_channel_permission.allow_user["channel:titan-ai,user:hermes"]
}

moved {
  from = discord_channel_permission.allow_admin["titan-ai"]
  to   = discord_channel_permission.allow_role["channel:titan-ai,role:admin"]
}

moved {
  from = discord_channel_permission.allow_titan_ai
  to   = discord_channel_permission.allow_user["channel:titan-ai,user:titan-ai"]
}

# nova
moved {
  from = discord_channel_permission.deny_everyone["nova"]
  to   = discord_channel_permission.deny_everyone["channel:nova"]
}

moved {
  from = discord_channel_permission.allow_owner["nova"]
  to   = discord_channel_permission.allow_user["channel:nova,user:techinik"]
}

moved {
  from = discord_channel_permission.allow_hermes["nova"]
  to   = discord_channel_permission.allow_user["channel:nova,user:hermes"]
}

moved {
  from = discord_channel_permission.allow_admin["nova"]
  to   = discord_channel_permission.allow_role["channel:nova,role:admin"]
}

moved {
  from = discord_channel_permission.allow_nova
  to   = discord_channel_permission.allow_user["channel:nova,user:nova"]
}
