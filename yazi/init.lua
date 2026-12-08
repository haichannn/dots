-- Load zoxide plugin
-- https://yazi-rs.github.io/docs/plugins/builtins#zoxide
require("zoxide"):setup({
	update_db = true,
})

-- Load starship plugin
-- https://github.com/Rolv-Apneseth/starship.yazi
require("starship"):setup({
	hide_flags = false,
	flags_after_prompt = true,
	show_right_prompt = false,
	hide_count = false,
	count_separator = " ",
})
