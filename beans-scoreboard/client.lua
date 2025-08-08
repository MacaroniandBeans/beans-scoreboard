local QBCore = exports['qb-core']:GetCoreObject()
local menuVisible = false
local copUpdateThread = nil

CreateThread(function()
    while true do
        Wait(0)
        if IsControlJustReleased(0, 213) then
            menuVisible = not menuVisible
            SetNuiFocus(false, false)

            if menuVisible then
                TriggerServerEvent('beans-scoreboard:getPdConfig')

                local playerId = GetPlayerServerId(PlayerId())
                QBCore.Functions.TriggerCallback('beans-scoreboard:getEmsCount', function(emsCount)
                    SendNUIMessage({
                        type = "showMenu",
                        playerId = playerId,
                        emsCount = emsCount
                    })
                end)
                copUpdateThread = CreateThread(function()
                    while menuVisible do
                        QBCore.Functions.TriggerCallback('beans-scoreboard:getCopCount', function(count)
                            SendNUIMessage({ type = "updatePD", count = count })
                        end)
                        Wait(5000)
                    end
                end)
            else
                SendNUIMessage({ type = "hideMenu" })
                if copUpdateThread then TerminateThread(copUpdateThread) end
            end
        end
    end
end)

RegisterNetEvent('beans-scoreboard:receivePdConfig', function(config)
    SendNUIMessage({
        type = "loadPdConfig",
        config = config
    })
end)

QBCore.Functions.TriggerCallback('beans-scoreboard:getCopCount', function(count)
    SendNUIMessage({ type = "updatePD", count = count })
end)




RegisterNetEvent('beans-scoreboard:client:highlight', function(titles)
    SendNUIMessage({
        type = "highlightDispatch",
        titles = titles
    })
end)

RegisterNetEvent('beans-scoreboard:client:setRed', function(titles)
    SendNUIMessage({
        type = "setRed",
        titles = titles
    })
end)
