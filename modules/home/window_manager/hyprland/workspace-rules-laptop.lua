hl.workspace_rule({
	workspace = "special:magic",
	gaps_out = 100,
})

hl.workspace_rule({
	workspace = "special:quicknote",
	gaps_out = 100,
})

for i = 1, 10 do
	hl.workspace_rule({
		workspace = tostring(i),
		monitor = "eDP-1",
		persistent = true,
		default = true,
	})
end
