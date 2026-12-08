local RULE_STYLE = "single"
local RULE_SIZE = 8       -- Eighths of a point.
local RULE_SPACE = 4      -- Points from the paragraph to the border.
local RULE_COLOR = "auto" -- Let Word choose the border color.

local RULE_XML = string.format([[
<w:p>
  <w:pPr>
    <w:pBdr>
      <w:bottom w:val="%s" w:sz="%d" w:space="%d" w:color="%s"/>
    </w:pBdr>
  </w:pPr>
</w:p>
]], RULE_STYLE, RULE_SIZE, RULE_SPACE, RULE_COLOR)

function HorizontalRule()
  return pandoc.RawBlock("openxml", RULE_XML)
end
