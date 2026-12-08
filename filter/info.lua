local INFO_MARKER = "{{info}}"
local INFO_TABLE_STYLE = "Borderless"
local VALUE_PADDING = "\u{00A0}\u{00A0}"

local function cell(label, inlines, colspan)
  -- Word skips underlining ordinary spaces at the end of a line.
  local value = pandoc.List({ pandoc.Str(VALUE_PADDING) })
  value:extend(inlines or {})
  value:insert(pandoc.Str(VALUE_PADDING))

  return pandoc.Cell({
    pandoc.Plain({
      pandoc.Strong(label),
      pandoc.Underline(value),
    }),
  }, pandoc.AlignLeft, 1, colspan or 1)
end

local function build_info_table(meta)
  local rows = {
    pandoc.Row({
      cell("课程名称：", meta.courseName, 2),
      cell("实验日期：", meta.experimentDate),
    }),
    pandoc.Row({
      cell("班级：", meta.class),
      cell("姓名：", meta.name),
      cell("学号：", meta.studentID),
    }),
  }

  local columns = {
    { pandoc.AlignLeft, 1 / 3 },
    { pandoc.AlignLeft, 1 / 3 },
    { pandoc.AlignLeft, 1 / 3 },
  }

  return pandoc.Table(
    pandoc.Caption(),
    columns,
    pandoc.TableHead({}),
    { { attr = pandoc.Attr(), head = {}, body = rows, row_head_columns = 0 } },
    pandoc.TableFoot({}),
    pandoc.Attr("", {}, { ["custom-style"] = INFO_TABLE_STYLE })
  )
end

function Pandoc(doc)
  return doc:walk({
    Para = function(para)
      if pandoc.utils.stringify(para) ~= INFO_MARKER then
        return
      end

      return build_info_table(doc.meta)
    end,
  })
end
