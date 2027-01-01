fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'nd-pvp-consumables'
author 'openlewa'
description 'Food heals, drinks fill stamina/focus, alcohol uses ND_Status. Focus slow-mo is key-activated.'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
}

client_script 'client.lua'
server_script 'server.lua'

dependencies {
    'ox_inventory',
    'ox_lib',
    'ND_Status',
}
