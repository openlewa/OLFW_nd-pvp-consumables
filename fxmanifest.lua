fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'nd-pvp-consumables'
description 'Food restores health, water restores stamina and focus. No hunger/thirst.'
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
}
