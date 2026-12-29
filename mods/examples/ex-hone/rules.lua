upgrade("honed", { title = tr"honed", text = tr"honed_text", thac0 = 1, price = 100, fits = { "melee" } })

local PRICE = { gold = 100 }

-- the weapon in hand: what `items` says is equipped, in one of the four weapon slots
local function in_hand(who)
  for _, i in ipairs(who.items) do
    if i.equipped and i.slot >= 35 and i.slot <= 38 then return i end
  end
end

on("key", function(e)
  if e.key ~= "u" or not e.alt then return end
  e.cancel = true
  local who = selected()[1]
  local weapon = who and in_hand(who)
  if not weapon then return end
  local ok, why = can_upgrade(who, weapon.slot, "honed")
  if ok then ok, why = can_pay(PRICE) end
  if not ok then return message(why) end
  pay(PRICE, function(paid, reason)
    if not paid then return message(reason) end
    upgrade_item(who, weapon.slot, "honed")
    message(tr("done", { item = item(weapon.item).name }))
  end)
end)
