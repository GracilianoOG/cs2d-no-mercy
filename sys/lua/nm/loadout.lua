local TMP = 21
local USP = 1
local GRENADE = 51
local NIGHT_VISION = 59

local MAIN_WPN = TMP
local SIDE_ARM = USP

local main_loadout = { MAIN_WPN, SIDE_ARM, GRENADE, NIGHT_VISION }
local death_loadout = { MAIN_WPN, SIDE_ARM }

function getDefaultStats(id)
  parse("setmaxhealth " .. id .. " 100")
  parse("sethealth " .. id .. " 100")
  parse("speedmod " .. id .. " 2")
end

function getMainLoadout(id)
  parse("setarmor " .. id .. " 100")
  return table.concat(main_loadout, ",")
end

function getDeathLoadout(id)
  parse("setarmor " .. id .. " 50")
  parse("setammo " .. id .. " " .. MAIN_WPN .. " 30 " .. "30")
  parse("setammo " .. id .. " " .. SIDE_ARM .. " 12 " .. "24")
  return table.concat(death_loadout, ",")
end

function chooseLoadout(id)
	if (player(id, "team") == 2) then
    getDefaultStats(id)

		if (player(id, "deaths") <= 0) then
			return getMainLoadout(id)
    elseif (player(id, "deaths") > 0) then
			return getDeathLoadout(id)
		end
	end
end

addhook("spawn", "chooseLoadout")
