local ls = require 'luasnip'

local i = ls.insert_node
local s = ls.snippet
local t = ls.text_node

return {
  s({ trig = 'main', dscr = 'C main function with command-line arguments' }, {
    t { 'int main(int argc, char *argv[]) {', '\t' },
    i(1),
    t { '', '\treturn 0;', '}' },
    i(0),
  }),
}
