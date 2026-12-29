-- The window's half: it shows what the rules published, and tells them what was clicked.
local MOD = "ex-tally"
local function T(name, with) return game.mod_text(MOD, name, with) end

shared.window "ex_tally" {
  title = function() return T"title" end,
  width = 300, height = 260,
  body = function()
    local w, h = shared.body("ex_tally")
    local list = column { name = "ex_tally_list", scroll = true, x = 0, y = 0, width = w, height = h - 34, gap = 4 }
    for _, one in ipairs(game.mod_data(MOD, "tally") or {}) do
      list[#list + 1] = text { T("line", { name = one.name, n = one.n }), style = "fact", width = w - 14 }
    end
    if #list == 0 then list[1] = text { T"none", style = "fact_dim", width = w - 14 } end
    return column {
      width = w, height = h, gap = 0,
      list,
      shared.flat { T"clear", name = "ex_tally_clear", x = 0, y = h - 26, width = w, height = 24, on_click = function() game.tell_mod(MOD, "clear") end },
    }
  end,
}
