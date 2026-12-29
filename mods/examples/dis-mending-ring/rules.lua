effect("mending", {
  every = ROUND,
  start = function(e) e.creature:say("It hums.") end,
  tick = function(e)
    local who = e.creature
    if who.hp < who.hp_max and not game.in_combat then
      who:heal(e.param1)
      add_stat(who, "mended", 1)
    end
  end,
  stop = function(e) e.creature:say("It falls silent.") end,
})
