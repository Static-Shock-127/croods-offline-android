
-- The Croods Offline: one-time correction. Takes 50 Rovios once, the first time the loaded game reads its Rovio count.
do
  local rawget, rawset, pairs, type, pcall = _G.rawget, _G.rawset, _G.pairs, _G.type, _G.pcall
  local env = _G.getfenv(1)
  local done = false
  local function hook(t)
    local get = rawget(t, "getResourceCount")
    if type(get) == "function" and not rawget(t, "__croodsGem") and type(rawget(t, "mangleResource")) == "function" then
      rawset(t, "__croodsGem", true)
      rawset(t, "getResourceCount", function(self, name, ...)
        local n = get(self, name, ...)
        if not done and name == "Rovios" and type(n) == "number" and n >= 50 then
          done = true
          local ok = pcall(function() self.resources.Rovios = self:mangleResource("Rovios", n - 50) end)
          if ok then n = n - 50 end
        end
        return n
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
