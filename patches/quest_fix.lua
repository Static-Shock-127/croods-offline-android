
-- The Croods Offline: fix for "Tame" quests that were saved before cameraTarget existed in the data.
-- Such a quest has no cameraTarget, so the quest list dies on "attempt to index a nil value".
-- (The game's script environment only reliably offers _G, so everything is taken from there.)
do
  local rawget, rawset, pairs, type, pcall = _G.rawget, _G.rawset, _G.pairs, _G.type, _G.pcall
  local env = _G.getfenv(1)
  local function fix(t)
    local f = rawget(t, "getCameraTargetDef")
    if type(f) == "function" and not rawget(t, "__croodsFix") then
      rawset(t, "__croodsFix", true)
      rawset(t, "getCameraTargetDef", function(self, ...)
        if self.cameraTarget == nil and self.questType == "Tame" then self.cameraTarget = self.itemDefinition end
        return f(self, ...)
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
