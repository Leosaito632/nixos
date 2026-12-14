hl.workspace_rule({
	workspace = "special:magic",
	gaps_out = 100,
})

hl.workspace_rule({
	workspace = "special:quicknote",
	gaps_out = 100,
})

for i = 1, 10 do
	if i <= 5 then
		hl.workspace_rule({
			workspace = tostring(i),
			monitor = "DP-1",
			persistent = true,
			default = true,
		})
	else
		hl.workspace_rule({
			workspace = tostring(i),
			monitor = "HDMI-A-1",
			persistent = true,
			default = true,
			layout = "scrolling",
			layout_opts = { direction = "down" },
		})
	end
end
