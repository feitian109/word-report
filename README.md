# word-report

借助 [Pandoc](https://pandoc.org) 及自定义样式的 [reference.docx](reference.docx) 和 Lua filter，将 [Markdown](https://daringfireball.net/projects/markdown/) 转换为 Microsoft Word docx 格式的实验报告文档。

<table>
  <tr>
    <td><img src="docs/images/preview-1.png" alt="预览 1"></td>
    <td><img src="docs/images/preview-2.png" alt="预览 2"></td>
  </tr>
</table>

安装 [pandoc](https://pandoc.org/installing.html) 和 [pandoc-crossref](https://github.com/lierdakil/pandoc-crossref)，在项目根目录下运行 `pandoc example.md -o output.docx --defaults=config/default.yaml` 生成 docx 文档。

## 特性

- 从 Markdown YAML 元数据中生成课程信息
- 包含一个简单的目录
- 默认使用三线表表格
- 段落默认拥有两格缩进
- 使用 [pandoc-crossref](https://github.com/lierdakil/pandoc-crossref) 提供符合中文习惯的图片、表格、公式编号，如 2.1（第 2 章的第 1 次引用）

## 提示

- 如果你只需要 PDF 格式的实验报告，可以试试我的另一个项目：[report](https://github.com/feitian109/report)
- 理论上该项目也支持其他 Pandoc 输入格式转换为 docx，但把 Markdown 作为优先支持

## TODO

- [ ] 支持页眉和页码
- [ ] 提供 `AGENTS.md` 方便 Agent 快速掌握该项目
- [ ] 实现代码块编号？
