# 浙江大学大学物理实验报告模板（新版）

本文件夹包含与新版 Word 模板结构完全对齐的 **LaTeX 模板** 与 **Word 官方模板**，可直接打包分享使用。

## 目录结构

- `LaTeX模板/`
  - `Phyport.cls`：实验报告文档类（已配置中文宋体/黑体/楷体/仿宋、封面、页边距与图片路径）
  - `Preport.cls`：预习报告文档类
  - `Phyport底板.tex`：新版实验报告空白模板（一、预习报告 10分；二、实验操作与原始数据 50分；三、结果与分析 30分；四、实验探讨与思考题 10分）
  - `Preport底板.tex`：新版预习报告空白模板（含预习报告注意事项）
  - `选用宏.tex`：常用数学公式、表格、子图宏包与快捷命令
  - `注意事项.tex`：实验报告文末注意事项
  - `预习注意事项.tex`：预习报告文末注意事项
  - `figures/浙江大学.pdf`：封面校徽（请勿删除）
  - `实验报告模板样例.pdf` / `预习报告模板样例.pdf`：新版模板直接编译出的排版预览
- `Word模板/`
  - `物理实验报告-模板.docx`
  - `物理实验预习报告-模板.docx`

## LaTeX 编译方法

需使用 **XeLaTeX** 编译（TeX Live / Overleaf 均可，Overleaf 请在菜单中将 Compiler 设为 `XeLaTeX`）：

```bash
# 编译实验报告（建议编译两遍以更新交叉引用）
xelatex Phyport底板.tex
xelatex Phyport底板.tex

# 编译预习报告
xelatex Preport底板.tex
xelatex Preport底板.tex
```

## 填写说明

1. 在 `.tex` 文件开头的 `\exname{}`、`\extable{}`、`\instructor{}`、`\class{}`、`\name{}`、`\stuid{}`、`\nyear{}`、`\nmonth{}`、`\nday{}`、`\nweekday{}`、`\daypart{}` 中填入实验与个人信息。
2. 所有图片放入 `figures/` 目录后，可直接使用 `\includegraphics[width=0.7\textwidth]{图片名.jpg}` 插入。
