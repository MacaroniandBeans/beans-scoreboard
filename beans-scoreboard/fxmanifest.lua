shared_script '@fiveguard/shared_fg-obfuscated.lua'
fx_version 'cerulean'
game 'gta5'
lua54 'yes'

ui_page 'ui/index.html'


client_scripts {
    'config.lua',
    'client.lua'
}

server_scripts {
    'config.lua',
    'server.lua'
}

files {
    'ui/index.html',
    'ui/logo.png'
}


dependency 'qb-core'
