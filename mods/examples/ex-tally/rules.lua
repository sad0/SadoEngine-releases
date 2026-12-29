-- The rules' half: it counts, and publishes what the window shows.
local function show()
  local list = {}
  for _, who in ipairs(party()) do
    local n = stat(who, "kills")
    if n > 0 then list[#list + 1] = { name = who.name, n = n } end
  end
  publish("tally", list)
end

on("died", function(e)
  if e.killer and e.killer.party and not e.creature.party then
    add_stat(e.killer, "kills", 1)
    show()
  end
end)
on("game_loaded", show)
on("joined", show)
on("left", show)

on("key", function(e)
  if e.key == "k" and e.alt then
    e.cancel = true
    open_window("ex_tally")
  end
end)

-- the window's button
on_message("clear", function()
  for _, who in ipairs(party()) do set_stat(who, "kills", 0) end
  show()
end)
