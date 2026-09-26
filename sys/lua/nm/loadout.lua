local TMP = 21
local USP = 1
local GRENADE = 51
local NIGHT_VISION = 59

local MAIN_WPN = TMP
local SIDE_ARM = USP

local main_loadout = { MAIN_WPN, SIDE_ARM, GRENADE, NIGHT_VISION }
local death_loadout = { MAIN_WPN, SIDE_ARM }

function chooseLoadout(id)
	-- Default loadout
	if (player(id, "team") == 2) then
		if (player(id, "deaths") <= 0) then
			parse ("setmaxhealth " .. id .. " 100")
			parse ("sethealth " .. id .. " 100")
			parse ("setarmor " .. id .. " 100")
			parse ("speedmod " .. id .. " 2")
			return table.concat(main_loadout, ",")
		end
		-- After death loadout
		if (player(id, "deaths") > 0) then
			parse ("setmaxhealth " .. id .. " 100")
			parse ("sethealth " .. id .. " 100")
			parse ("setarmor " .. id .. " 50")
			parse ("setammo " .. id .. " 1 " .. " 12 " .. "24") -- Full USP + 2 Mags --
			parse ("setammo " .. id .. " 21 " .. " 30 " .. "30") -- Full TMP + 1 Mag --
			parse ("speedmod " .. id .. " 2")
			return table.concat(death_loadout, ",")
		end
	end
end

addhook("spawn", "chooseLoadout")
