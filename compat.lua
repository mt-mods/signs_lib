if core.get_modpath("default") then
	local default_fences = {
		"default:fence_wood",
		"default:fence_acacia_wood",
		"default:fence_aspen_wood",
		"default:fence_junglewood",
		"default:fence_pine_wood"
	}

	for _, n in ipairs(default_fences) do
		core.override_item(n, {
			check_for_pole = true
		})
	end
end

if core.get_modpath("cottages") then
	local cbox = table.copy(core.registered_items["cottages:table"].node_box)
	core.override_item("cottages:table", {
		check_for_pole = true,
		selection_box = cbox
	})
end

if core.get_modpath("prefab_redo") then
	core.override_item("prefab_redo:concrete_railing", {
		check_for_pole = true,
		selection_box = {
			type = "connected",
			connect_right = { -0.125, -0.5, -0.125, 0.5,   0.375, 0.125 },
			connect_left  = { -0.5,   -0.5, -0.125, 0.125, 0.375, 0.125 },
			connect_back  = { -0.125, -0.5, -0.125, 0.125, 0.375, 0.5   },
			connect_front = { -0.125, -0.5, -0.5,   0.125, 0.375, 0.125 },
			disconnected  = { -0.125, -0.5, -0.125, 0.125, 0.25,  0.125 },
			fixed = {}
		}
	})
end

if core.get_modpath("streetspoles") then

	local htj_north = {
		[1] = true,
		[3] = true,
		[9] = true,
		[11] = true,
		[21] = true,
		[23] = true
	}

	local htj_east = {
		[0] = true,
		[2] = true,
		[16] = true,
		[18] = true,
		[20] = true,
		[22] = true
	}

	local htj_south = {
		[1] = true,
		[3] = true,
		[5] = true,
		[7] = true,
		[21] = true,
		[23] = true
	}

	local htj_west = {
		[0] = true,
		[2] = true,
		[12] = true,
		[14] = true,
		[20] = true,
		[22] = true
	}

	local vtj_north = {
		[8] = true,
		[10] = true,
		[13] = true,
		[15] = true,
		[17] = true,
		[19] = true
	}

	local vtj_east = {
		[4] = true,
		[6] = true,
		[8] = true,
		[10] = true,
		[17] = true,
		[19] = true
	}

	local vtj_south = {
		[4] = true,
		[6] = true,
		[13] = true,
		[15] = true,
		[17] = true,
		[10] = true
	}

	local vtj_west = {
		[4] = true,
		[6] = true,
		[8] = true,
		[10] = true,
		[13] = true,
		[15] = true
	}

	local htj_by_facedir = { [0] = htj_north, htj_east, htj_south, htj_west }
	local vtj_by_facedir = { [0] = vtj_north, vtj_east, vtj_south, vtj_west }

	core.override_item("streets:bigpole", {
		check_for_pole = function(pos, _node, _def, ppos, pnode, _pdef)
			if pnode.param2 < 4
			  or (pnode.param2 > 19 and pnode.param2 < 24)
			  and (pos.x ~= ppos.x or pos.z ~= ppos.z) then
				return true
			end
		end,

		check_for_horiz_pole = function(_pos, node, def, _ppos, pnode, _pdef)
			local fdir = signs_lib.get_horizontal_facedir(node, def)
			if pnode.param2 > 3 and pnode.param2 < 12 then
				return fdir == 1 or fdir == 3 -- E/W
			elseif pnode.param2 > 11 and pnode.param2 < 20 then
				return fdir == 0 or fdir == 2 -- N/S
			end
		end
	})

	core.override_item("streets:bigpole_tjunction", {
		check_for_pole = function(_pos, node, def, _ppos, pnode, _pdef)
			local joints = vtj_by_facedir[signs_lib.get_horizontal_facedir(node, def)]
			return joints and joints[pnode.param2]
		end,

		check_for_horiz_pole = function(_pos, node, def, _ppos, pnode, _pdef)
			local joints = htj_by_facedir[signs_lib.get_horizontal_facedir(node, def)]
			return joints and joints[pnode.param2]
		end
	})

end

if core.get_modpath("streetlamps") then
	core.override_item("streets:streetlamp_basic_top_on", {
		selection_box = {
			type = "fixed",
			fixed = {
				{-0.3,-0.4,-0.3,0.3,0.5,0.3},
				{-0.15,-0.4,-0.15,0.15,-1.55,0.15},
				{-0.18,-1.55,-0.18,0.18,-2.5,0.18},
			}
		},
		check_for_pole = true
	})
end
