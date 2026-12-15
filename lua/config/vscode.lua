local overrides = {
  DiagnosticUnnecessary = { fg = "#898989" },
}

local function c_family(color, groups)
  for _, group in ipairs(groups) do
    for _, lang in ipairs({ "c", "cpp" }) do
      overrides[group .. "." .. lang] = { fg = color }
    end
  end
end

c_family("#9CDCFE", { "@variable", "@lsp.type.variable" })
c_family("#82AAFF", { "@property", "@variable.member", "@lsp.type.property" })
c_family("#B8CCFF", { "@variable.parameter", "@lsp.type.parameter" })
c_family("#4FC1FF", {
  "@constant",
  "@lsp.type.enumMember",
  "@lsp.typemod.variable.readonly",
  "@lsp.typemod.property.readonly",
  "@lsp.typemod.parameter.readonly",
})
c_family("#A78BFA", { "@constant.macro", "@function.macro", "@lsp.type.macro" })

return overrides
