local uiOn = false
-- Usage Example!
-- AddEventHandler('gameEventTriggered', function(ev, args)
--   if ev == "CEventNetworkEntityDamage" then
--     local p_victim = args[1]
--     if not uiOn then
--       if p_victim == PlayerPedId() and GetEntityHealth(p_victim) <= 5 then
--         uiOn = true;
--         local killerId = Player(NetworkGetPlayerIndexFromPed(args[2])).uid or 0
--         SendNUIMessage({
--           action = "open",
--           from = (GetPlayerName(NetworkGetPlayerIndexFromPed(args[2])) == "**Invalid**") and "Sinucis" or
--               GetPlayerName(NetworkGetPlayerIndexFromPed(args[2])) .. "(" .. killerId .. ")",
--           msg = "..."
--         })
--         SetNuiFocus(1, 1)
--       end;
--     end;
--   end
-- end)

RegisterNetEvent('Nexus:TogUi', function(who)
  if not uiOn then
    uiOn = true
    SendNUIMessage({
      action = "open",
      from = who,
      msg = "..."
    })
  end
end)

RegisterNetEvent('Nexus:CloseNui', function()
  if uiOn then
    uiOn = false
    SendNUIMessage({ action = "close" })
    SetNuiFocus(0, 0)
  end
end)
