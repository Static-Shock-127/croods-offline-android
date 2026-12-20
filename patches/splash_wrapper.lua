-- The Croods Offline: launch page.  This file REPLACES scripts/UI/LoginScreen.lua in the APK;
-- the game's original compiled script is shipped next to it as LoginScreen_orig.lua and is
-- loaded first, exactly the way the game loads its own sub-scripts.  Then the Rovio account
-- buttons (Connect, Register, Sign In, Privacy Policy, guest text) are hidden.
gamelua.loadLuaFileToObject(gamelua.scriptPath .. "/UI/LoginScreen_orig.lua", this, "")

do
  local rawget, rawset, pairs, type, pcall = _G.rawget, _G.rawset, _G.pairs, _G.type, _G.pcall
  local env = _G.getfenv(1)
  local HIDE = { "privacyButton", "rovio_id_button", "register_button", "signin_button", "guest_text",
                 "welcome_text", "user_email", "signout_button", "erase_box", "erase_tick", "erase_label" }
  local sp = rawget(env, "SplashScreen")
  if type(sp) == "table" and type(rawget(sp, "update")) == "function" and not rawget(sp, "__croodsSplash") then
    rawset(sp, "__croodsSplash", true)
    local upd = rawget(sp, "update")
    rawset(sp, "update", function(self, ...)
      local r1, r2 = upd(self, ...)
      pcall(function()
        for _, nm in pairs(HIDE) do
          local c = self:getChild(nm)
          if c then c.visible = false; c.enabled = false; c.active = false end
        end
      end)
      return r1, r2
    end)
  end
end
