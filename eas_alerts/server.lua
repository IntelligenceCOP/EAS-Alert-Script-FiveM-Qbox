local lastSent = {}

local function getAgency(src)
    local player = exports.qbx_core:GetPlayer(src)
    if not player then return nil end
    local job = player.PlayerData.job
    if not job then return nil end

    for _, agency in ipairs(Config.Agencies) do
        local minimumGrade = agency.jobs and agency.jobs[job.name]
        if minimumGrade ~= nil and (job.grade.level or 0) >= minimumGrade then
            return agency
        end
    end
end

lib.callback.register('eas_alerts:server:bootstrap', function(src)
    local agency = getAgency(src)
    if not agency then return nil end
    local areas = {}
    for _, area in ipairs(Config.Areas) do
        areas[#areas + 1] = { id = area.id, label = area.label, labelDe = area.labelDe or area.label }
    end
    return {
        agency = agency.label,
        areas = areas,
        types = Config.AlertTypes,
        menuLanguage = Config.MenuLanguage == 'de' and 'de' or 'en',
        maximumMessageLength = Config.MaximumMessageLength,
    }
end)

RegisterNetEvent('eas_alerts:server:send', function(data)
    local src = source
    local agency = getAgency(src)
    if not agency or type(data) ~= 'table' then return end

    local now = os.time()
    if lastSent[src] and now - lastSent[src] < Config.CooldownSeconds then
        TriggerClientEvent('eas_alerts:client:notify', src, 'Please wait before sending another alert.')
        return
    end

    local title = type(data.title) == 'string' and data.title:gsub('[\r\n]', ' '):sub(1, 80) or ''
    local message = type(data.message) == 'string' and data.message:gsub('[%z\1-\8\11\12\14-\31]', ''):sub(1, Config.MaximumMessageLength) or ''
    if title == '' or message:gsub('%s', '') == '' then return end

    local alertType
    for _, entry in ipairs(Config.AlertTypes) do
        if entry.code == data.type then alertType = entry break end
    end
    if not alertType then return end

    local readAloud = data.readAloud == true or data.readAloud == 'on'
    local voiceLanguage = data.voiceLanguage
    if readAloud and voiceLanguage ~= 'de' and voiceLanguage ~= 'en' then return end

    local area
    if data.scope == 'area' then
        for _, entry in ipairs(Config.Areas) do
            if entry.id == data.area then area = entry break end
        end
        if not area then return end
    elseif data.scope ~= 'all' then
        return
    end

    local expiresAt = now + Config.AlertDurationSeconds
    local payload = {
        id = ('%s-%s-%s'):format(now, src, math.random(1000, 9999)),
        title = title,
        message = message,
        type = alertType.code,
        typeLabel = alertType.label,
        typeLabelDe = alertType.labelDe or alertType.label,
        readAloud = readAloud,
        voiceLanguage = readAloud and voiceLanguage or nil,
        agency = agency.label,
        area = area and area.label or 'All Areas',
        expiresAt = expiresAt,
        issuedAt = now,
    }

    for _, rawId in ipairs(GetPlayers()) do
        local target = tonumber(rawId)
        local send = not area
        if area then
            local ped = GetPlayerPed(target)
            if ped and ped ~= 0 then
                local coords = GetEntityCoords(ped)
                send = #(coords - area.coords) <= area.radius
            end
        end
        if send then TriggerClientEvent('eas_alerts:client:receive', target, payload) end
    end
    lastSent[src] = now
end)

AddEventHandler('playerDropped', function() lastSent[source] = nil end)
