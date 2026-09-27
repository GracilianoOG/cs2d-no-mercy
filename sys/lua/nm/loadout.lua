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

local function get_default_stats(id)
  parse("setmaxhealth " .. id .. " 100")
  parse("sethealth " .. id .. " 100")
  parse("speedmod " .. id .. " 2")
end

local function get_main_loadout(id)
  parse("setarmor " .. id .. " 100")
  return table.concat(main_loadout, ",")
end

local function get_death_loadout(id)
  parse("setarmor " .. id .. " 50")
  parse("setammo " .. id .. " " .. MAIN_WPN.id .. " " .. MAIN_WPN.ammo .. " " .. MAIN_WPN.spare)
  parse("setammo " .. id .. " " .. SIDE_ARM.id .. " " .. SIDE_ARM.ammo .. " " .. SIDE_ARM.spare)
  return table.concat(death_loadout, ",")
end

function choose_loadout(id)
	if(player(id, "team") == 2) then
    get_default_stats(id)

		if(player(id, "deaths") <= 0) then
			return get_main_loadout(id)
    else
			return get_death_loadout(id)
		end
	end
end

addhook("spawn", "choose_loadout")
