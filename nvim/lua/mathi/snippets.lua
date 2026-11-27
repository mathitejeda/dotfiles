-- Snippets propios. Los de friendly-snippets se cargan aparte.
local ls = require("luasnip")
local s, t, i, d, sn = ls.snippet, ls.text_node, ls.insert_node, ls.dynamic_node, ls.snippet_node

ls.add_snippets("perl", {
	s("test", { t("our @TESTS = qw/"), i(1), t("/;") }),
	s("dump", {
		t("warn Data::Dumper->Dump(["),
		i(1),
		t("],[qw/"),
		d(2, function(args) return sn(nil, { i(1, args[1]) }) end, { 1 }),
		t("/]);"),
	}),
})
