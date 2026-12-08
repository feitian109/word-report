local TOC_MARKER = "{{toc}}"
local TOC_HEADING_STYLE = "TOC Heading"
local TOC_START_LEVEL = 1
local TOC_STOP_LEVEL = 3

local TOC_FIELD_XML = string.format([[
<w:p>
  <w:r>
    <w:fldChar w:fldCharType="begin" w:dirty="true"/>
  </w:r>
  <w:r>
    <w:instrText xml:space="preserve"> TOC \o "%d-%d" \h \z \u </w:instrText>
  </w:r>
  <w:r>
    <w:fldChar w:fldCharType="separate"/>
  </w:r>
  <w:r>
    <w:t>目录域，等待更新</w:t>
  </w:r>
  <w:r>
    <w:fldChar w:fldCharType="end"/>
  </w:r>
</w:p>
]], TOC_START_LEVEL, TOC_STOP_LEVEL)

function Pandoc(doc)
  return doc:walk({
    Para = function(para)
      if pandoc.utils.stringify(para) ~= TOC_MARKER then
        return
      end

      return {
        pandoc.Div(
          { pandoc.Para("目录") },
          pandoc.Attr("", {}, { ["custom-style"] = TOC_HEADING_STYLE })
        ),
        pandoc.RawBlock("openxml", TOC_FIELD_XML),
      }
    end,
  })
end
