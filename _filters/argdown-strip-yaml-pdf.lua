-- Removes the leading `===` ... `===` YAML front matter from `argdown` code
-- blocks marked with the class `remove-yaml-for-pdf`, in LaTeX/PDF output only.
-- List this filter after argdown-sandbox-link-enhanced.lua (both at `pre-ast`)
-- so the sandbox link still contains the complete snippet.

local CLASS = "remove-yaml-for-pdf"

function CodeBlock(block)
  if not (FORMAT:match("latex") and block.classes:includes("argdown")
      and block.classes:includes(CLASS)) then
    return nil
  end
  local rest = block.text:match("^%s*===[ \t]*\n.-\n[ \t]*===[ \t]*\n+(.*)$")
    or block.text:match("^%s*===[ \t]*\n.-\n[ \t]*===[ \t]*$") and ""
  if rest == nil then
    return nil
  end
  block.text = rest
  return block
end
