
-- The Croods Offline: in-game save slots.
-- Profile -> Settings (and Profile) get a "Save slots" button in place of the Rovio account button.
-- It opens a dialog built like the game's own popups: pick a slot to play, or start a new game in it.
-- Switching saves the running game, then uses the game's own sign-out / sign-in path to reload,
-- so the app does not need to be closed.  The server is told which slot to load next by a
-- command in the "hash" of that final save upload (see LocalServer.handleCmd).
do
  local rawget, rawset, pairs, type, pcall, tostring = _G.rawget, _G.rawset, _G.pairs, _G.type, _G.pcall, _G.tostring
  local env = _G.getfenv(1)
  local COUNT = 3
  local function G(n) local v = rawget(env, n); if v == nil then v = _G[n] end; return v end

  local function info()
    local s = _G.CROODS_SLOTS
    if type(s) ~= "table" then s = { current = 1, info = { false, false, false } }; _G.CROODS_SLOTS = s end
    if type(s.info) ~= "table" then s.info = { false, false, false } end
    return s
  end

  local function copyDef(def, text, left, right)
    local t0, t = def[5][1], {}
    for k, v in pairs(t0) do t[k] = v end
    t.text = text
    if left then t.limitLeft = left end
    if right then t.limitRight = right end
    return { def[1], def[2], def[3], def[4], { t } }
  end

  local function button(def, ev, x, y)
    local b = G("GameTextButton"):new()
    b.name = "slotButton"
    local gs, gv = G("getSound"), G("getVolume")
    if gs and gv then
      local snd = gs("cancel")
      b:setSound(snd, gv(snd))
    end
    b.activateOnRelease = true
    b.enabled = true
    b.returnValue = ev
    b:setup(def[1], def[2], def[3], def[4], def[5])
    b.x, b.y = x, y
    return b
  end

  local function label(text, x, y, boxW, scale)
    local t = G("gamelua").ui.Text:new()
    t.name = "slotLabel"
    t.text = text
    t.textBoxSize = boxW
    t.scaleX, t.scaleY = scale, scale
    t.hanchor = G("HCENTER") or "HCENTER"
    t.vanchor = G("VCENTER") or "VCENTER"
    t.x, t.y = x, y
    t:clip()
    return t
  end

  local armed = nil      -- slot whose "New" button was tapped once ("Sure?")
  local Slots = nil

  local function render(self)
    for _, c in pairs(self.slotRows or {}) do pcall(self.removeChild, self, c) end
    self.slotRows = {}
    local w, h = self.dw, self.dh
    local S = info()
    local base = G("ButtonsDefinitions").TEXT_BUTTON_INVENTORY_BUTTON_BUILD_01
    local function add(c) self:addChild(c); self.slotRows[#self.slotRows + 1] = c end
    add(label("Save slots", 0, -0.36 * h, 0.8 * w, 1.0))
    for i = 1, COUNT do
      local y = -0.16 * h + (i - 1) * 0.2 * h
      local cur = (S.current == i)
      local when = S.info[i]
      local line2 = cur and "Playing now" or (when and ("Last played " .. when) or "Empty")
      add(label("Slot " .. i .. "\n" .. line2, -0.2 * w, y, 0.46 * w, 0.62))
      if not cur then
        add(button(copyDef(base, when and "Play" or "Start", -2, 51), "CROODS_SLOT:play:" .. i, 0.17 * w, y))
      end
      if when or cur then
        add(button(copyDef(base, armed == i and "Sure?" or "New", -2, 51), "CROODS_SLOT:new:" .. i, 0.33 * w, y))
      end
    end
    add(label("New erases that slot and starts over.", 0, 0.4 * h, 0.9 * w, 0.5))
  end

  local function buildClass()
    if Slots then return Slots end
    local PopUp = G("PopUp")
    Slots = PopUp:new()
    Slots.init = function(self)
      local bg = G("DialogFrame"):new()
      local sd = G("SpriteDefinitions").GENERIC_DIALOG_BACKGROUND_PIECES_01
      bg:setImage(sd[1], sd[2], sd[3], sd[4])
      bg.name = "background"
      self:addChild(bg)
      local w, h = _G.res.getSpriteBounds(bg.image)
      self.dw, self.dh = w, h
      local x = G("gamelua").ui.ImageButton:new()
      x.name = "noButton"
      x.returnValue = G("GameEvents").EID_GENERAL_CLOSE_POPUP
      x:setImage("BUTTON_DECLINE")
      self:addChild(x)
      x.activateOnRelease = true
      local gs, gv = G("getSound"), G("getVolume")
      if gs and gv then local snd = gs("cancel"); x:setSound(snd, gv(snd)) end
      x.x, x.y = 0.45 * w, -0.45 * h
      self.slotRows = {}
    end
    return Slots
  end

  local function openMenu(frame)
    local p = frame:getChild("croodsSlots")
    if not p then
      p = buildClass():new()
      p.name = "croodsSlots"
      frame:addChild(p)
      p.visible = false
      p.active = false
    end
    armed = nil
    render(p)
    frame:openPopUp(p)
  end

  local function frameOf(self)
    local gm = self.service:getGameManager()
    return gm:getTilemapScene():getPopUpFrame()
  end

  local function doSwitch(frame, kind, n)
    local S = info()
    local cmd = "croods-cmd:" .. kind .. ":" .. n
    local logout = G("gamelua").Cloud.ingameLogoutClicked
    local fe = _G.getfenv(logout)
    local ok = pcall(function() fe.g_syncHash = cmd end)
    if not ok or fe.g_syncHash ~= cmd then
      frame:openNotificationDialog("Could not switch save slots.", G("GameEvents").EID_GENERAL_CLOSE_POPUP)
      return
    end
    if S.current and S.info[S.current] ~= nil then S.info[S.current] = "just now" end
    S.current = n
    if kind == "new" then S.info[n] = false end
    pcall(function() frame:closeAllPopUps() end)
    pcall(function() _G.Audio.stopAllPlayingAudio() end)
    logout()
  end

  local function onSlotEvent(frame, ev)
    local kind, n = _G.string.match(ev, "^CROODS_SLOT:(%a+):(%d)$")
    n = _G.tonumber(n)
    if not kind or not n then return end
    local S = info()
    if kind == "play" then
      if n ~= S.current then doSwitch(frame, S.info[n] and "switch" or "new", n) end
    elseif kind == "new" then
      if armed == n then
        armed = nil
        doSwitch(frame, "new", n)
      else
        armed = n
        local p = frame:getChild("croodsSlots")
        if p then render(p) end
      end
    end
  end

  local HIDE = { "eula", "facebookDisconnectButton", "facebookX", "privacyPolicy", "noSign", "redeem", "redeemText", "promoButton" }

  local function relabel(self)
    for _, nm in pairs(HIDE) do
      local c = self:getChild(nm)
      if c then c.visible = false; c.enabled = false; c.active = false end
    end
    local base = G("ButtonsDefinitions").TEXT_BUTTON_PROFILE_CONNECT_ROVIO_BUTTON
    local def = copyDef(base, "Save slots", -95, 105)
    for _, nm in pairs({ "loginButton", "logoutButton" }) do
      local b = self:getChild(nm)
      if b then b:setup(def[1], def[2], def[3], def[4], def[5]) end
    end
  end


  local function hook(t)
    if rawget(t, "__croodsSlots") then return end
    -- the popup frame: routes button events
    if type(rawget(t, "openNotificationDialog")) == "function" and type(rawget(t, "handleUIEvent")) == "function" then
      rawset(t, "__croodsSlots", true)
      local orig = rawget(t, "handleUIEvent")
      rawset(t, "handleUIEvent", function(self, ev, a, b)
        if type(ev) == "string" and _G.string.sub(ev, 1, 12) == "CROODS_SLOT:" then
          local ok, e = pcall(onSlotEvent, self, ev)
          if not ok then _G.print("<croods> slot event error: " .. tostring(e)) end
          return ev, a, b
        end
        return orig(self, ev, a, b)
      end)
    -- the profile dialog: login / logout buttons open the slot menu instead
    elseif type(rawget(t, "setupFriends")) == "function" and type(rawget(t, "handleUIEvent")) == "function" then
      rawset(t, "__croodsSlots", true)
      local orig = rawget(t, "handleUIEvent")
      rawset(t, "handleUIEvent", function(self, ev, ...)
        local ge = G("GameEvents")
        if ge and (ev == ge.EID_PROFILE_LOGIN_BUTTON or ev == ge.EID_PROFILE_LOGOUT_BUTTON) then
          local ok, e = pcall(function() openMenu(frameOf(self)) end)
          if ok then return -1 end
          _G.print("<croods> slot menu error: " .. tostring(e))
        end
        return orig(self, ev, ...)
      end)
    -- the two profile pages that carry the account button
    elseif type(rawget(t, "updateButtons")) == "function"
        and (rawget(t, "LOGOUT_BUTTON_POS") ~= nil or rawget(t, "PORTAITS_NAMES") ~= nil) then
      rawset(t, "__croodsSlots", true)
      local orig = rawget(t, "updateButtons")
      rawset(t, "updateButtons", function(self, ...)
        local r1, r2 = orig(self, ...)
        pcall(relabel, self)
        return r1, r2
      end)
    end
  end

  local seen = {}
  local function scan(t, depth)
    if seen[t] or depth > 2 then return end
    seen[t] = true
    hook(t)
    for k, v in pairs(t) do
      if type(k) == "string" and type(v) == "table" and k ~= "_G" then scan(v, depth + 1) end
    end
  end
  pcall(scan, env, 0)
end
