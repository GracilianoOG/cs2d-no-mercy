local colors = require("nm.colors")
local hit_sounds = require("nm.hit_sounds")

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

addhook ("team","blockTerroristPlayer")
addhook ("hit","createHitEffect")
