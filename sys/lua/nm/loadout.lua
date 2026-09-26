local TMP = 21
local USP = 1
local GRENADE = 51
local NIGHT_VISION = 59

local MAIN_WPN = {
  id = TMP,
  ammo = 30,
  spare = 30,
}

local SIDE_ARM = {
  id = USP,
  ammo = 12,
  spare = 24,
}

local main_loadout = { MAIN_WPN.id, SIDE_ARM.id, GRENADE, NIGHT_VISION }
local death_loadout = { MAIN_WPN.id, SIDE_ARM.id }

local function getDefaultStats(id)
  parse("setmaxhealth " .. id .. " 100")
  parse("sethealth " .. id .. " 100")
  parse("speedmod " .. id .. " 2")
end

local function getMainLoadout(id)
  parse("setarmor " .. id .. " 100")
  return table.concat(main_loadout, ",")
end

local function getDeathLoadout(id)
  parse("setarmor " .. id .. " 50")
  parse("setammo " .. id .. " " .. MAIN_WPN.id .. " " .. MAIN_WPN.ammo .. " " .. MAIN_WPN.spare)
  parse("setammo " .. id .. " " .. SIDE_ARM.id .. " " .. SIDE_ARM.ammo .. " " .. SIDE_ARM.spare)
  return table.concat(death_loadout, ",")
end

function chooseLoadout(id)
	if (player(id, "team") == 2) then
    getDefaultStats(id)

		if (player(id, "deaths") <= 0) then
			return getMainLoadout(id)
    else
			return getDeathLoadout(id)
		end
	end
end

addhook("spawn", "chooseLoadout")
