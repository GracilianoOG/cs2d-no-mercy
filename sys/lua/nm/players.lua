local colors = require("nm.colors")
local hit_sounds = require("nm.hit_sounds")
local MAX_DEATHS = 3

function blockTerroristPlayer(id, team)
	if (team == 1) then
		msg2(id, colors.yellow .. "(!) " .. colors.orange .. "Players cannot spawn as " .. colors.red .. "Terrorists! " .. colors.orange .."Please, choose a ".. colors.blue.."Counter-Terrorist!")
		return 1
	end
end

function createHitEffect(id, sid, weapon, hpdmg)
	if (player(id, "bot") == false) and (hpdmg >= 0 and hpdmg < 10) then
		parse ("Shake " .. id .. " 2") -- Minor damage --
	elseif (player(id, "bot") == false) and (hpdmg >= 10) then
		parse ("Shake " .. id .. " 4") -- Major damage --
		parse ("sv_sound2 " .. id .. hit_sounds[math.random(1,3)])
	end
end

function dropOnDeath(id, iid, sid)
	-- If player dies three times or more, shows a message about their shenanigans, and can't drop anymore --
	if (player(id, "deaths") > MAX_DEATHS) then
		msg2(id, colors.yellow .. "(!) " .. colors.orange .. "You died a lot! You can no longer drop items!!!")
	end

	-- If (too many deaths) OR (friendly fire) AND [attacker](Is a player) OR (player suicided) THEN drops nothing --
	if (player(id, "deaths") > MAX_DEATHS) or (player(id, "team") == (player(iid,"team")) and (iid >= 1) or (sid == 0)) then
		return 1 -- Cannot drop
	else
		if (player(id,"deaths") <= MAX_DEATHS) then
			msg2(id, colors.yellow .. "(!) " .. colors.orange .. "You died and won't receive full loadout. Go get your trash back, fast!")
		end
		return 0 -- Otherwise, allows drop
	end
end

addhook ("team","blockTerroristPlayer")
addhook ("hit","createHitEffect")
addhook ("die","dropOnDeath")