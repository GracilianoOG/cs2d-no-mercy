function chooseLoadout(id)
	-- Default loadout
	if (player(id, "team") == 2) then
		if (player(id, "deaths") <= 0) then
			parse ("setmaxhealth " .. id .. " 100")
			parse ("sethealth " .. id .. " 100")
			parse ("setarmor " .. id .. " 100")
			parse ("speedmod " .. id .. " 2")
			return "1,21,51,59"; -- 1 = USP | 21 = TMP | 51 = HE | 59 = NV --
		end
		-- After death loadout
		if (player(id, "deaths") > 0) then
			parse ("setmaxhealth " .. id .. " 100")
			parse ("sethealth " .. id .. " 100")
			parse ("setarmor " .. id .. " 50")
			parse ("setammo " .. id .. " 1 " .. " 12 " .. "24") -- Full USP + 2 Mags --
			parse ("setammo " .. id .. " 21 " .. " 30 " .. "30") -- Full TMP + 1 Mag --
			parse ("speedmod " .. id .. " 2")
			return "1,21"; -- 1 = USP | 21 = TMP --
		end
	end
end

addhook("spawn", "chooseLoadout")
