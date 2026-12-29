-- H: the selected character heals 5 points, once in the game. Only names of EEex's public documentation.
EEex_Key_AddPressedListener(function(key)
  if key ~= EEex_Key_GetFromName("h") then return end
  local sprite = EEex_Sprite_GetSelected()
  if not sprite or sprite:getLocalInt("EX_KEYS_USED") == 1 then return end
  sprite:setLocalInt("EX_KEYS_USED", 1)
  sprite:applyEffect({ effectID = 17, effectAmount = 5, durationType = 1, sourceID = sprite.m_id, sourceTarget = sprite.m_id })
end)
