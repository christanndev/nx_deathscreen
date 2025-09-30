fx_version 'cerulean'
game 'gta5'
lua54 'yes'
author 'Nexus DevWorks'
description 'A simple fivem deathscreen using Vue 3.0 and Tailwind :)'
version '1.0.0'

client_script 'client.lua'

ui_page 'nexus-ui/dist/index.html'
files {
    "nexus-ui/dist/**/**",
}

escrow_ignore {
    'client.lua'
}