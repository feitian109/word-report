local CODE_TABLE_STYLE = "Code Block"

local function build_code_table(code, style)
  local row = pandoc.Row({ pandoc.Cell({ code }) })
  return pandoc.Table(
    pandoc.Caption(),
    { { pandoc.AlignDefault, 1.0 } },
    pandoc.TableHead({}),
    { { attr = pandoc.Attr(), head = {}, body = { row }, row_head_columns = 0 } },
    pandoc.TableFoot({}),
    pandoc.Attr("", {}, { ["custom-style"] = style })
  )
end

function Pandoc(doc)
  return doc:walk({
    CodeBlock = function(code)
      return build_code_table(code, CODE_TABLE_STYLE)
    end,
  })
end
