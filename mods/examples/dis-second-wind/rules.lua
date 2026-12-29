-- Once a day each companion who drops below a quarter of their hit points heals a little.
local amount = mod.options.healing == "much" and 12 or 6

on("damaged", function(e)
  local who = e.target
  if e.amount <= 0 or not who.party or who.dead or who.hp * 4 >= who.hp_max then return end
  if stat(who, "day") == game.day then return end
  set_stat(who, "day", game.day)
  saved.times = (saved.times or 0) + 1
  who:heal(amount)
  who:say("Not yet!")
end)

-- Fire hurts a companion one point less: a "before" event may be changed.
on("damage", function(e)
  if e.type == "fire" and e.target.party then e.amount = e.amount - 1 end
end)
