on("died", function(e)
  if e.killer and e.killer.party then e.killer:heal(2); e.killer:say("Next!") end
end)
