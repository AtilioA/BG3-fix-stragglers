local TeleportPartyToYouChannel = Ext.Net.CreateChannel(ModuleUUID, "FS_TeleportPartyToYou")

---@param skipChecks boolean|nil
---@return nil
local function FS_SendTeleportPartyToYou(skipChecks)
    skipChecks = skipChecks or MCM.Get("always_force_teleport")

    TeleportPartyToYouChannel:SendToServer({ skipChecks = skipChecks })
end

-- Register event button callbacks
if MCM.EventButton and MCM.EventButton.RegisterCallback then
    MCM.EventButton.RegisterCallback("btn_teleport_party_to_you", function()
        FS_SendTeleportPartyToYou(false)
    end)
    MCM.EventButton.RegisterCallback("btn_teleport_party_to_you_force", function()
        FS_SendTeleportPartyToYou(true)
    end)
end

-- Register keybinding callback
if MCM.Keybinding and MCM.Keybinding.SetCallback then
    MCM.Keybinding.SetCallback('key_teleport_party_to_you', function()
        FS_SendTeleportPartyToYou(nil)
    end)
end
