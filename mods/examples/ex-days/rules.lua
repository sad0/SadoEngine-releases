-- a timer kept with the save, by its name: it goes on after a load
timer("purse", function(data)
  local coins = roll(2, 6)
  run("GiveGoldForce(" .. coins .. ")")
  saved.found = (saved.found or 0) + coins
  message(("Somebody finds %d gold. %d so far, for the %s time."):format(coins, saved.found, data.nth))
  start_timer("purse", 8 * HOUR, false, { nth = "next" })
end)

on("new_game", function()
  settings.games = (settings.games or 0) + 1      -- for the player, in every game
end)

on("game_loaded", function()
  if not saved.started then                       -- with this save only
    saved.started = true
    start_timer("purse", HOUR, false, { nth = "first" })
  end
end)

-- a timer of this session only
local tired = every(TURN, function()
  for _, who in ipairs(party()) do
    if who.fatigue > 6 and stat(who, "told") ~= game.day then
      set_stat(who, "told", game.day)             -- on the creature, once a day
      who:say("I could sleep where I stand.")
    end
  end
end)

on("rested", function() print("rested; the timer is", tired) end)
