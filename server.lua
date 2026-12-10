local webhook = GetConvar('discord_logs_webhook', '')

local function send(title, description, color)
    if webhook == '' then return end
    PerformHttpRequest(webhook, function() end, 'POST', json.encode({
        username = 'Server Logs',
        embeds = { {
            title = title,
            description = description,
            color = color,
            footer = { text = os.date('%Y-%m-%d %H:%M:%S') },
        } },
    }), { ['Content-Type'] = 'application/json' })
end

local function identifier(source, kind)
    return GetPlayerIdentifierByType(source, kind) or 'none'
end

AddEventHandler('playerJoining', function()
    local src = source
    send('Player Joined', ('**%s** (ID %s)\n%s\n%s'):format(
        GetPlayerName(src), src, identifier(src, 'license'), identifier(src, 'discord')
    ), 3066993)
end)

AddEventHandler('playerDropped', function(reason)
    local src = source
    send('Player Left', ('**%s** (ID %s)\nReason: %s'):format(
        GetPlayerName(src), src, reason
    ), 15158332)
end)

AddEventHandler('chatMessage', function(src, name, message)
    send('Chat', ('**%s** (ID %s): %s'):format(name, src, message), 3447003)
end)

AddEventHandler('onResourceStart', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    send('Server', 'Logs started', 10181046)
end)
