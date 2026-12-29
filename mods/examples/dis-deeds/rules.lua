on("died", function(e)
  if e.killer and e.killer.party and not e.creature.party then add_stat(e.killer, "kills", 1) end
end)

-- Deeds(O:Object*,I:Count*): that creature killed so many at least
condition("Deeds", function(c) return c.object and stat(c.object, "kills") >= c.number end)

object("Bravest", function()
  local best
  for _, who in ipairs(party()) do
    if stat(who, "kills") > (best and stat(best, "kills") or 0) then best = who end
  end
  return best
end)

action("Praise", function(c)
  if not c.object then return end
  set_stat(c.object, "praised", 1)
  c.object:add_xp(c.number)
  message(c.object.name .. " is praised.")
end)
