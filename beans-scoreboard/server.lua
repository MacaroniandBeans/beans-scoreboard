local QBCore = exports['qb-core']:GetCoreObject()

local HighlightableDispatchTitles = {
    ["dispatch_bobcat_title"] = true,
    ["dispatch_paleto_title"] = true,
    ["dispatch_pacific_title"] = true,
    ["dispatch_fleeca_title"] = true,
    ["dispatch_artasylum_title"] = true,
    ["dispatch_laundromat_title"] = true,
    ["dispatch_cashexchange_title"] = true,
    ["dispatch_cargo_title"] = true,
    ["dispatch_mazebank_title"] = true,
    ["dispatch_casino_title"] = true,
}


RegisterNetEvent('beans-scoreboard:highlightDispatch', function(dispatchTitle)
    if not HighlightableDispatchTitles[dispatchTitle] then return end

    local highlights = {}

    for _, entry in ipairs(Config.PoliceRequirements) do
        if entry.key == dispatchTitle and entry.key ~= "" then
            table.insert(highlights, entry.key)
        end
    end

    if #highlights > 0 then
    TriggerClientEvent('beans-scoreboard:client:highlight', -1, highlights)
    end
end)



RegisterNetEvent('beans-scoreboard:getPdConfig', function()
    local src = source
    TriggerClientEvent('beans-scoreboard:receivePdConfig', src, Config.PoliceRequirements)
end)


function GetCopsOnline()
    local cops = 0
    for _, player in pairs(QBCore.Functions.GetPlayers()) do
        local Player = QBCore.Functions.GetPlayer(player)
        if Player and Player.PlayerData.job and Player.PlayerData.job.name == "sasp" and Player.PlayerData.job.onduty then
            cops += 1
        end
    end
    return cops
end

QBCore.Functions.CreateCallback('beans-scoreboard:getCopCount', function(source, cb)
    local cops = 0
    for _, playerId in pairs(QBCore.Functions.GetPlayers()) do
        local Player = QBCore.Functions.GetPlayer(playerId)
        if Player and Player.PlayerData.job.name == "sasp" and Player.PlayerData.job.onduty then
            cops += 1
        end
    end
    cb(cops)
end)



QBCore.Functions.CreateCallback('beans-scoreboard:getEmsCount', function(source, cb)
    local ems = 0
    for _, playerId in pairs(QBCore.Functions.GetPlayers()) do
        local Player = QBCore.Functions.GetPlayer(playerId)
        if Player and Player.PlayerData.job and Player.PlayerData.job.name == "ambulance" and Player.PlayerData.job.onduty then
            ems += 1
        end
    end
    cb(ems)
end)




RegisterNetEvent("projectx-robberyutility:server:ActivateUtilityCooldown", function()
    local listenKeys = {}

    for i = 1, #Config.PoliceRequirements do
        local entry = Config.PoliceRequirements[i]
        if entry.listen then
            table.insert(listenKeys, entry.label) -- label now acts as the identifier
        end
    end

    if #listenKeys > 0 then
        TriggerClientEvent("beans-scoreboard:client:setRed", -1, listenKeys)
    end
end)
