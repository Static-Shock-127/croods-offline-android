
-- The Croods Offline: fix for "Tame" quests that were saved before cameraTarget existed in the data.
-- Such a quest has no cameraTarget, so the quest list dies on "attempt to index a nil value".
-- (The game's script environment only reliably offers _G, so everything is taken from there.)
do
  local rawget, rawset, pairs, type, pcall = _G.rawget, _G.rawset, _G.pairs, _G.type, _G.pcall
  local env = _G.getfenv(1)
  local HAB = { BunnyBeast = "BUNNY_BEAST", WalkingWhale = "WALKING_WHALE" }
  local TRAP = { BunnyBeast = "Bunny_Beast" }
  local function fix(t)
    local f = rawget(t, "getCameraTargetDef")
    if type(f) == "function" and not rawget(t, "__croodsFix") then
      rawset(t, "__croodsFix", true)
      rawset(t, "getCameraTargetDef", function(self, ...)
        if self.cameraTarget == nil or self.cameraTarget == "" then
          local q, id = self.questType, self.itemDefinition
          if q == "Tame" then self.cameraTarget = id
          elseif q == "Plant" then self.cameraTarget = id
          elseif q == "FeedCreature" then self.cameraTarget = "HABITAT_" .. _G.string.upper(HAB[id] or id)
          elseif q == "Trap" then self.cameraTarget = "Trap_" .. (TRAP[id] or id)
          end
        end
        return f(self, ...)
      end)
    end
    -- "Build Now" opens the build menu on this item; the rebuilt data leaves it empty.
    local g = rawget(t, "getBuildMenuTargetDefinitionID")
    if type(g) == "function" and not rawget(t, "__croodsBuild") then
      rawset(t, "__croodsBuild", true)
      rawset(t, "getBuildMenuTargetDefinitionID", function(self, ...)
        local v = g(self, ...)
        if v ~= nil and v ~= "" then return v end
        if self.questType == "Plant" then return self.itemDefinition end
        if self.questType == "Trap" then return "Trap_" .. (TRAP[self.itemDefinition] or self.itemDefinition) end
        return v
      end)
    end
  end
  local seen = {}
  local function scan(t, depth)
    if seen[t] or depth > 2 then return end
    seen[t] = true
    fix(t)
    for k, v in pairs(t) do
      if type(k) == "string" and type(v) == "table" and k ~= "_G" then scan(v, depth + 1) end
    end
  end
  pcall(scan, env, 0)
end

-- The Croods Offline: upgrade/build cost tables carry a "-" placeholder (an unused cost slot, amount 0).
-- Paying it makes ResourceManager:modifyResource fail with "COULD NOT FIND RESOURCE", and because the
-- upgrade itself already happened by then, upgrades were applied but the real cost was never charged.
-- Ignore the placeholder so the whole cost is paid normally.
do
  local rawget, rawset, pairs, type, pcall = _G.rawget, _G.rawset, _G.pairs, _G.type, _G.pcall
  local env = _G.getfenv(1)
  local function fixRM(t)
    if rawget(t, "__croodsPlaceholder") then return end
    if type(rawget(t, "modifyResource")) ~= "function" or type(rawget(t, "useResources")) ~= "function" then return end
    rawset(t, "__croodsPlaceholder", true)
    for _, name in pairs({ "modifyResource", "gainResource" }) do
      local f = rawget(t, name)
      if type(f) == "function" then
        rawset(t, name, function(self, res, ...)
          if res == "-" then return end
          return f(self, res, ...)
        end)
      end
    end
  end
  local seen = {}
  local function scan(t, depth)
    if seen[t] or depth > 2 then return end
    seen[t] = true
    fixRM(t)
    for k, v in pairs(t) do
      if type(k) == "string" and type(v) == "table" and k ~= "_G" then scan(v, depth + 1) end
    end
  end
  pcall(scan, env, 0)
end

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
    add(label("New erases that slot and starts over.", 0, 0.34 * h, 0.9 * w, 0.45))
    add(button(copyDef(base, "Export log", -20, 70), "CROODS_SLOT:export:" .. S.current, 0, 0.44 * h))
  end

  local function newDialogClass()
    local PopUp = G("PopUp")
    local C = PopUp:new()
    C.init = function(self)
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
    return C
  end

  local function buildClass()
    if not Slots then Slots = newDialogClass() end
    return Slots
  end

  -- ------------------------------------------------------------------ guide pages
  -- { title, {picture, caption}..., text }. Lines are broken by hand and kept short.
  local PAGES = {
    { "Welcome, caveman!", { {"RESOURCE_XP","Level up"}, {"BUILDING_MENU_TRAP","New trap"}, {"BUILDING_MENU_HABITAT","New home"} },
      "Every 2 levels brings a new beast.\nGran's chores pay coins and XP!" },
    { "Catch a beast!", { {"BUILDING_MENU_TRAP","Build"}, {"RESOURCE_LEAVES","Upgrade"}, {"RESOURCE_STICK","+ sticks"} },
      "Luck grows: 25%, 50%, 75%, 100%.\nA trap costs the food its beast loves." },
    { "Feed them well", { {"RESOURCE_BERRIES","Berries"}, {"RESOURCE_ROOTS","Carrots"}, {"RESOURCE_LEAVES","Leaves"} },
      "Berries feed the Molarbear. It digs carrots\nfor the Girelephant, who gathers leaves!" },
    { "Keep them happy", { {"UI_BUTTON_CREATURE_CLEAN_01","Clean +5%"}, {"UI_BUTTON_CREATURE_PLAY_01","Play +5%"} },
      "Scrub them and play with them!\nFaster work for about 2 hours." },
    { "Spoil them", { {"RESOURCE_COIN","Buy"}, {"BUILDING_MENU_HABITAT","Place nearby"} },
      "Each beast loves 3 decorations.\nEach one near its home: +5% speed!" },
    { "Trade and earn", { {"RESOURCE_COIN","Coins"}, {"RESOURCE_SOUP","Super-soup"} },
      "Give Ugga your spare goods.\nReward waiting? Tap the chest!" },
    { "More room!", { {"RESOURCE_ROCK","Clear"}, {"RESOURCE_ROVIO","Gems"}, {"RESOURCE_XP","XP"} },
      "Tap a rock or a tree to clear it\nand make space for your village." },
  }
  local Guide = nil
  local guidePage = 1

  local function picture(name, x, y, size)
    local ok, img = pcall(function()
      local i = G("gamelua").ui.Image:new()
      i.name = "slotPicture"
      i:setImage(name)
      local bw, bh = _G.res.getSpriteBounds(i.image)
      local k = size / _G.math.max(bw, bh)
      i.scaleX, i.scaleY = k, k
      i.x, i.y = x, y
      return i
    end)
    return ok and img or nil
  end

  local function renderGuide(self)
    for _, c in pairs(self.slotRows or {}) do pcall(self.removeChild, self, c) end
    self.slotRows = {}
    local w, h = self.dw, self.dh
    local base = G("ButtonsDefinitions").TEXT_BUTTON_INVENTORY_BUTTON_BUILD_01
    local function add(c) if c then self:addChild(c); self.slotRows[#self.slotRows + 1] = c end end
    local pg = PAGES[guidePage]
    add(label(pg[1], 0, -0.36 * h, 0.8 * w, 1.0))
    local n = #pg[2]
    for i, p in _G.ipairs(pg[2]) do
      local x = (i - (n + 1) / 2) * 0.24 * w
      add(picture(p[1], x, -0.12 * h, 0.2 * h))
      add(label(p[2], x, 0.05 * h, 0.23 * w, 0.55))
    end
    add(label(pg[3], 0, 0.23 * h, 0.9 * w, 0.68))
    add(label(guidePage .. " / " .. #PAGES, 0, 0.42 * h, 0.2 * w, 0.55))
    if guidePage > 1 then
      add(button(copyDef(base, "Back", -2, 51), "CROODS_GUIDE:go:" .. (guidePage - 1), -0.25 * w, 0.42 * h))
    end
    if guidePage < #PAGES then
      add(button(copyDef(base, "Next", -2, 51), "CROODS_GUIDE:go:" .. (guidePage + 1), 0.25 * w, 0.42 * h))
    end
  end

  local function openGuide(frame)
    local p = frame:getChild("croodsGuide")
    if not p then
      if not Guide then Guide = newDialogClass() end
      p = Guide:new()
      p.name = "croodsGuide"
      frame:addChild(p)
      p.visible = false
      p.active = false
    end
    guidePage = 1
    renderGuide(p)
    frame:openPopUp(p)
  end

  local function onGuideEvent(frame, ev)
    local kind, n = _G.string.match(ev, "^CROODS_GUIDE:(%a+):(%d)$")
    n = _G.tonumber(n)
    if kind == "open" then
      pcall(function() frame:closeAllPopUps() end)
      openGuide(frame)
      return
    end
    if kind ~= "go" or not n or not PAGES[n] then return end
    guidePage = n
    local p = frame:getChild("croodsGuide")
    if p then renderGuide(p) end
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
    elseif kind == "export" then
      doSwitch(frame, "export", S.current)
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
    -- a Guide button on the right of the save slots button, on both tabs
    local ge = G("GameEvents")
    -- mirrored from wherever this page really puts its account button (the Profile and Settings tabs differ)
    local ref = self:getChild("logoutButton") or self:getChild("loginButton")
    local px, py
    if ref and ref.x and ref.y and (ref.x ~= 0 or ref.y ~= 0) then
      px, py = ref.x, ref.y
    elseif self.LOGOUT_BUTTON_POS ~= nil then
      px, py = self.LOGOUT_BUTTON_POS.x, self.LOGOUT_BUTTON_POS.y
    end
    if px and not self:getChild("croodsGuideButton") then
      local g = G("GameTextButton"):new()
      g.name = "croodsGuideButton"
      local gs, gv = G("getSound"), G("getVolume")
      if gs and gv then local snd = gs("cancel"); g:setSound(snd, gv(snd)) end
      g.activateOnRelease = true
      g.enabled = true
      g.returnValue = "CROODS_GUIDE:open:0"   -- our own event: the popup frame hook below opens the guide
      local gd = copyDef(base, "Guide", -95, 105)
      g:setup(gd[1], gd[2], gd[3], gd[4], gd[5])
      g.x, g.y = -px, py
      self:addChild(g)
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
        if type(ev) == "string" and _G.string.sub(ev, 1, 13) == "CROODS_GUIDE:" then
          local ok, e = pcall(onGuideEvent, self, ev)
          if not ok then _G.print("<croods> guide event error: " .. tostring(e)) end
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

-- A tap on Play while the creature is still in its play state was silently dropped: keep one and run it after.
do
  local rawget, rawset, pairs, type, pcall = _G.rawget, _G.rawset, _G.pairs, _G.type, _G.pcall
  local env = _G.getfenv(1)
  local function busy(c)
    for _, s in pairs(c:getStateStack()) do if s.name == "STATE_PLAY" then return true end end
    return false
  end
  local function hook(t)
    local play, upd = rawget(t, "playWithCreature"), rawget(t, "update")
    if type(play) ~= "function" or type(upd) ~= "function" or rawget(t, "__croodsTap") then return end
    rawset(t, "__croodsTap", true)
    rawset(t, "playWithCreature", function(self, ...)
      local ok, b = pcall(busy, self)
      if ok and b then self.__croodsQueued = 0; return end
      self.__croodsQueued = nil
      return play(self, ...)
    end)
    rawset(t, "update", function(self, ...)
      local r1, r2 = upd(self, ...)
      local q = self.__croodsQueued
      if q then
        local ok, b = pcall(busy, self)
        if q > 360 then
          self.__croodsQueued = nil          -- stale: forget it
        elseif ok and b then
          self.__croodsQueued = q + 1
        elseif ok then
          self.__croodsQueued = nil
          pcall(play, self)
        end
      end
      return r1, r2
    end)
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
-- Debug aid appended to the IAP asset (runs in the game's global environment).
-- Wraps global functions and functions in global tables (two levels deep) so a
-- Lua error message carries the chain of calls that led to it (no debug info).
local pairs, pcall, unpack, type, tostring, error, maxn = _G.pairs, _G.pcall, _G.unpack, _G.type, _G.tostring, _G.error, _G.table.maxn
local skip = { _G = true, string = true, table = true, math = true, os = true, io = true,
  debug = true, coroutine = true, package = true, res = true, Tilemap = true }
local seen = {}
local function wrap(path, f)
  return function(...)
    local r = { pcall(f, ...) }
    if r[1] then return unpack(r, 2, maxn(r)) end
    local msg = tostring(r[2])
    if #msg < 1500 then msg = path .. " > " .. msg end
    error(msg)
  end
end
local function wrapTable(prefix, t, depth)
  if seen[t] then return end
  seen[t] = true
  for k, v in pairs(t) do
    if type(k) == "string" and not skip[k] then
      if type(v) == "function" and depth > 0 then  -- top level holds builtins (getfenv...)
        t[k] = wrap(prefix .. k, v)
      elseif type(v) == "table" and depth < 2 then
        wrapTable(prefix .. k .. ".", v, depth + 1)
      end
    end
  end
end
wrapTable("", _G, 0)
-- game classes live in the environment this chunk runs in (the GameManager object)
local env = _G.getfenv(1)
if env ~= _G then wrapTable("GM.", env, 1) end

do
  local rawget, rawset, pairs, type, pcall = _G.rawget, _G.rawset, _G.pairs, _G.type, _G.pcall
  local env = _G.getfenv(1)
  local function G(n) local v = rawget(env, n); if v == nil then v = env[n] or _G[n] end; return v end

  -- which quest givers still have a reward waiting
  local function waiting()
    local set = {}
    local list = G("QuestSystem"):getSingleton():getQuestsPendingCollection()
    for _, q in pairs(list or {}) do set[q:getQuestGiverType()] = true end
    return set
  end

  -- "Feed a X" missions: feeding at the habitat must count, not only soup
  local C = G("CreatureObject")
  local feed = C and C.feedFromHabitat
  if feed and not rawget(C, "__croodsFeed") then
    rawset(C, "__croodsFeed", true)
    C.feedFromHabitat = function(self, ...)
      feed(self, ...)
      pcall(function()
        local qs = self.service:getGameManager():getQuestSystem()
        qs:eventOccurred(G("GameEvents").EID_QUEST_EVENT_CREATURE_FED, self:getStaticDataReference())
      end)
    end
  end

  -- chest icon: clear it for every giver that has nothing left to claim
  local T = G("TilemapScene")
  local claimed = T and T.questRewardClaimed
  if claimed and not rawget(T, "__croodsChest") then
    rawset(T, "__croodsChest", true)
    T.questRewardClaimed = function(self, quest, ...)
      claimed(self, quest, ...)
      pcall(function()
        local set = waiting()
        for _, c in pairs(self:getObjectsFromBin("QUESTGIVER")) do
          local s = c.attentionStates
          if s and s.QUESTS_COMPLETED and not set[c:getStaticDataReference()] then
            c:hideQuestGiverAttentionState("QUESTS_COMPLETED")
          end
        end
      end)
    end
  end


  -- Ugga with a finished quest: tapping her brings the game's own reward card back (30 s), else the trade window
  local U = G("QuestCharacterUgga")
  local sel = U and U.selected
  if sel and not rawget(U, "__croodsUggaReward") then
    rawset(U, "__croodsUggaReward", true)
    U.selected = function(self, ...)
      local ok, shown = pcall(function()
        local now = _G.os.time()
        if self.__croodsShownAt and now - self.__croodsShownAt < 35 then return false end
        local mine = self:getStaticDataReference()
        for _, q in pairs(G("QuestSystem"):getSingleton():getQuestsPendingCollection()) do
          if q:getQuestGiverType() == mine then
            local d = G("QuestCompletedDialog"):new()
            d:setup(q)
            G("QuestNotification"):new():initialize(d, 30, q.questID)
            self.__croodsShownAt = now
            return true
          end
        end
        return false
      end)
      if ok and shown then return end
      return sel(self, ...)
    end
  end

  -- the cave table has 6 levels but the game only has 5 cave pictures: reuse the last one
  local Cv = G("CaveObject")
  local function pad(t)
    local a = type(t) == "table" and t.levelAnimations
    if type(a) ~= "table" or #a == 0 then return end
    while #a < 8 do a[#a + 1] = a[#a] end
  end
  if Cv and not rawget(Cv, "__croodsCave") then
    rawset(Cv, "__croodsCave", true)
    for _, name in _G.ipairs({ "initialize", "getAnimationForLevel", "upgraded" }) do
      local orig = Cv[name]
      if orig then
        Cv[name] = function(self, a1, ...)
          pad(self); pad(a1)
          return orig(self, a1, ...)
        end
      end
    end
  end
end
