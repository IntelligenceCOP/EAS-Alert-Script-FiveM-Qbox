fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'eas_alerts'
author 'Server-Scripts'
description 'Configurable EAS-style emergency alerts for Qbox'
version '1.0.0'

dependencies { 'ox_lib', 'qbx_core' }

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_script 'client.lua'
server_script 'server.lua'

ui_page 'web/index.html'

files {
    'web/index.html',
    'web/style.css',
    'web/app.js',
    'web/assets/*'
}
