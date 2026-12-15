local function notify(message)
    lib.notify({ title = 'EAS', description = message, type = 'error' })
end

RegisterNetEvent('eas_alerts:client:notify', notify)

RegisterCommand(Config.Command, function()
    local bootstrap = lib.callback.await('eas_alerts:server:bootstrap', false)
    if not bootstrap then
        notify('You are not authorized to issue alerts.')
        return
    end
    SetNuiFocus(true, true)
    SendNUIMessage({ action = 'open', config = bootstrap })
end, false)

RegisterNUICallback('close', function(_, cb)
    SetNuiFocus(false, false)
    cb({ ok = true })
end)

RegisterNUICallback('send', function(data, cb)
    SetNuiFocus(false, false)
    TriggerServerEvent('eas_alerts:server:send', data)
    cb({ ok = true })
end)

RegisterNetEvent('eas_alerts:client:receive', function(alert)
    SendNUIMessage({
        action = 'alert',
        alert = alert,
        audio = Config.Audio,
        voice = Config.Voice,
        overlay = Config.Overlay,
    })
end)
