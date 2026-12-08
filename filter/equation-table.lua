local EQUATION_TABLE_STYLE = "Borderless"

function Pandoc(doc)
  if doc.meta.tableEqns ~= true then
    return
  end

  return doc:walk({
    Div = function(div)
      -- crossref wraps each numbered equation table in a Div with its eq: ID.
      if not div.identifier:match("^eq:") or #div.content ~= 1 then
        return
      end

      local equation_table = div.content[1]
      if equation_table.t ~= "Table" then
        return
      end

      equation_table.attributes["custom-style"] = EQUATION_TABLE_STYLE
      div.content[1] = equation_table
      return div
    end,
  })
end
