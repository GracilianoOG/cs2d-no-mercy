local colors = require("nm.colors")
local hit_sounds = require("nm.hit_sounds")
local WRENCH_ID = 74

function block_terrorist_player(id, team)
	if team == 1 then
		msg2(id, colors.yellow .. "(!) " .. colors.orange .. "Players cannot spawn as " .. colors.red .. "Terrorists! " .. colors.orange .."Please, choose a ".. colors.blue.."Counter-Terrorist!")
		return 1
	end
end

function create_hit_effect(id, sid, weapon, hpdmg)
	if player(id, "bot") == false then
		if(hpdmg >= 0 and hpdmg < 10) then
			parse("Shake " .. id .. " 2")
		elseif(hpdmg >= 10) then
			parse("Shake " .. id .. " 4")
			parse("sv_sound2 " .. id .. hit_sounds[math.random(1,3)])
		end
	end
end

function no_build(id)
	if not (player(id, "weapontype") == WRENCH_ID) then
		return 0
	else
		msg2(id, colors.yellow .. "(!) " .. colors.orange .. "Wrench is only for " .. colors.red .. "combat!")
		return 1
	end
end

addhook("build", "no_build")
addhook("team", "block_terrorist_player")
addhook("hit", "create_hit_effect")
