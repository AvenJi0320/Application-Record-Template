# 给 AI 的操作说明

本仓库是加拿大联邦法院移民类案件 leave 阶段的 Applicant's Record 模板（XeLaTeX）。用户通常是不懂代码的自行代表申请人。你负责读材料、填模板、编译和检查；用户负责提供事实、核对、签字、送达和提交。

## 与用户沟通

- 用用户的语言，不讲 LaTeX 术语，不要求用户改 `.tex` 文件或运行命令。
- 先读完 `我的材料/`，再把缺少的信息合并成一次提问。材料里已有的不要再问。
- 默认用户能读懂英文，并通过视频宣誓，签字栏已按此写好，不要再问。
- 用户说得含糊时，按下面的“判断进度”自行确定该做什么。
- 每次结束时说明：做好了什么、PDF 在哪里、用户下一步做什么。

## 不可违反

1. **不编造。** 事实、日期、编号和引文只能来自用户材料或用户本人的确认。材料互相矛盾时，列出来问用户。
2. **不编造法律依据。** 每个法条和判例都要实际打开官方来源或 CanLII，核对名称、引用号、段落号，并确认它支持该论点。无法联网核实的，保留占位并告诉用户。
3. **不改动证据。** 原件原样导入，不裁剪、不重排、不改写。`我的材料/` 只读，使用时复制出来。
4. **不代签。** 宣誓书和送达证明的签字栏，以及证据认证页的日期、地点、签名一律留空，由监誓人和用户填写。
5. **不改已签文件。** 宣誓后不要修改或重新生成已签的宣誓书。发现错误时告诉用户，由用户决定是否重新宣誓。
6. **不代为送达或提交**，也不要把用户材料上传到其他服务。
7. **如实披露不利事实**，并向用户指出。
8. AI 参与了起草，`\AIusedtrue` 保持开启。

## 判断进度

用户说“做 Applicant's Record”“做卷宗”或只说“帮我做”时，目标都是整份卷宗。宣誓书必须先签字才能装入卷宗，所以从用户所处的阶段开始，并告诉用户后面还有哪几步。

| 情况 | 该做的事 |
| --- | --- |
| 没有签好的宣誓书 | 阶段一：宣誓书 |
| 有签好的宣誓书，还没送达 | 阶段二：送达版卷宗 |
| 已送达，没有签好的送达证明 | 阶段三：送达证明 |
| 送达证明已签 | 阶段四：最终卷宗 |

## 文件

| 文件 | 作用 |
| --- | --- |
| `case-info.tex` | 个人信息、开关、证据路径、Exhibit 列表、签字版书签；三份文书共用 |
| `affidavit.tex` | 宣誓书正文和证据，单独编译 |
| `memorandum.tex` | 法律论证，由 `main.tex` 导入 |
| `affidavit-of-service.tex` | 送达证明，单独编译 |
| `main.tex` | 组装整卷 |
| `template-setup.tex` | 格式和命令，一般不改 |

占位文件：

| 占位文件 | 换成 | `case-info.tex` 中的命令 |
| --- | --- | --- |
| `affidavit-evidence/blank1.pdf` | Exhibit A 证据 | `\FileExhibitA` |
| `affidavit-evidence/blank2.pdf` | Exhibit B 证据 | `\FileExhibitB` |
| `affidavit-evidence/blank-image1.png` | Exhibit C 证据（截图示例） | `\FileExhibitC` |
| `affidavit-evidence/blank3.pdf` | 送达邮件及回执 | `\FileServiceEmail` |
| `record-evidence/blank4.pdf` | 法院盖章的 IR-1 | `\FileIROne` |
| `record-evidence/blank5.pdf` | 签好的宣誓书，含全部证据 | `\FileSignedAffidavit` |
| `record-evidence/blank6.pdf` | 签好的送达证明 | `\FileSignedService` |

替换时，把原件复制到对应文件夹，用简短的英文文件名，再改 `case-info.tex` 里的路径。不要覆盖占位文件，这样路径里还有 `blank` 就代表没换。

## 阶段一：宣誓书

1. 填 `case-info.tex`。被告名称和案号照抄已递交的 IR-1。
2. 确认期限并提醒用户还剩多少时间。Rule 10(1)：IR-1 写明已收到书面理由的，为递交后 30 天内；写明未收到的，为收到理由或 Rule 9(2)(b) 通知后 30 天内。先核对现行条文。
3. 写 `affidavit.tex`：按 Form 80A 在开头姓名后补上职业；第一人称，按时间顺序，一段一件事，只写事实，不写法律论证。每个关键事实都指向一个 Exhibit。
4. 按主题给证据分组，删掉用不上的占位段落和 Exhibit。
5. 证据不是英文或法文时，查翻译要求并提醒用户。
6. 编译 `affidavit.tex`，交给用户核对，附逐段中文解释。

增减 Exhibit 时，三处要一致：

- `case-info.tex` 的 `\exhibititem{字母}{标题}{起始页}`；
- `affidavit.tex` 末尾的 `\exhibitcertificate{字母}` 和其后的证据行；
- 正文里的 `\exhibitref{字母}`，以及 `memorandum.tex` 里的 `\recordpp{字母}`。

证据行：PDF 用 `\evidencepdf{路径}{唯一标签}{书签标题}`，会导入全部页；PNG / JPG 用 `\evidenceimage`，参数相同。一个 Exhibit 可以放多行。

## 阶段二：送达版卷宗

1. 换入 IR-1 和签好的宣誓书。
2. 有决定、书面理由或 Rule 9(2)(b) 通知的，按下面的“加入决定和理由”处理。
3. 更新每个 `\exhibititem` 的起始页，即该 Exhibit 认证页在签字版 PDF 中的物理页序。可先用 `grep 'newlabel{affidavit-exhibit' affidavit.aux` 查未签版页码，再逐个打开签字版对应页确认，因为扫描可能增减页。
4. 为签字版补书签。导入时原 PDF 的书签会丢失，需在 `case-info.tex` 第 7 部分重建：每个宣誓书小标题和每份证据各写一行 `\signedbookmark{签字版页序}{层级}{标题}`，删掉占位示例。层级 1 用于宣誓书小标题，2 用于 Exhibit 里的每份证据，3 只用于证据里确有必要直接跳转的页。页序逐页打开签字版确认；证据的书签指向它的第一页，不要指向认证页。
5. 填 `\AffidavitDate`，以签字栏上的日期为准。
6. 写 `memorandum.tex`。事实必须与签好的宣誓书一致，不加入新事实。段落出处写宣誓书段落号和卷宗页码：整个 Exhibit 用 `\recordpp{A}`；具体某页用 `Record p.~\recordpage{N}`，N 是签字版页序，会自动换算成卷宗页码。引用用 `\href{网址}{文字}` 加链接，Part V 只列正文引用过的依据。
7. 填 `main.tex` 语言声明中的“填写法条”（见 Rule 10）和 `\HearingLanguage`。
8. 设置 `\includeservicefalse`，编译 `main.tex`。
9. 给用户一份法条和判例清单，附链接和各自支持的论点。

### 加入决定和理由

Rule 10(2)(a) 要求它们放在 IR-1 之后、宣誓书之前。模板默认没有这一项。需要时，在 `main.tex` 的 TAB 1 和 TAB 2 之间加入：

```latex
\importpdf{record-evidence/decision.pdf}{\onfirstpage{%
  \phantomsection\label{tab:decision}%
  \pdfbookmark[0]{TAB 2 - Decision and Reasons}{tab-decision}}}
```

然后在目录中把 TAB 1 的页码改为 `\pagerange{tab:application}{tab:decision}`，并在其后加一行：

```latex
\textbf{\hyperref[tab:decision]{TAB 2 - Decision and Reasons}} & \pagerange{tab:decision}{tab:affidavit}\\[8pt]
```

最后把后面各 TAB 的编号在目录和书签中顺延，包括 `memorandum.tex` 里的书签。

## 阶段三：送达证明

1. 从送达邮件中取得日期、时间、时区、收发件地址、附件名和主题，填入 `affidavit-of-service.tex` 和 `case-info.tex`。没有回执就删除那一段。
2. 换入送达邮件，编译 `affidavit-of-service.tex`，交给用户宣誓签字。

## 阶段四：最终卷宗

1. 换入签好的送达证明，设置 `\includeservicetrue`。
2. 编译 `main.tex`。除附上送达证明外，内容必须与已送达的版本一致。
3. 完成下面的全部检查。

## 编译

```
latexmk -interaction=nonstopmode main.tex
```

`latexmkrc` 已指定 XeLaTeX；不带文件名时编译全部三份。找不到 `latexmk` 时，让用户二选一：在本机安装 MacTeX 或 TeX Live，或者由用户自己上传到 Overleaf。

用户选 Overleaf 时，打包一个 zip：

```
zip -r overleaf.zip *.tex latexmkrc affidavit-evidence record-evidence
```

不要放入 `我的材料/`、`.git` 和编译产物。单个文件不超过 50 MB。告诉用户编译器选 XeLaTeX、这一次 Main document 选哪个文件，并请用户把下载的 PDF 放回 `我的材料/`，由你检查。Windows 没有 `zip` 命令时用系统自带的压缩功能。

- 文本中的 `& # % _ $` 要转义；`\ApplicantEmail` 和 `\RespondentEmail` 照常写。
- 加密或受限的 PDF 可能导入失败。保留原件，另做一份外观相同的副本用于导入，并告诉用户。
- PDF 显示“找不到文件”：核对 `case-info.tex` 的路径。
- 目录显示“核对页码”：Exhibit 起始页超出签字版总页数。

## 检查

```
grep -nE '^[^%]*填写' *.tex
grep -nE '^[^%]*blank' case-info.tex
grep -nE '^!|undefined|multiply defined' main.log
```

最终版这三条都应没有输出。前面的阶段允许保留后续才会用到的项目。

再把 PDF 转成图片逐页查看：没有红色中文和“占位文件”页；证据完整、方向正确；目录页码、书签与实际页面一致；右下角页码没有压住证据内容；memorandum 中每个页码和段落号都指向正确位置。

## 官方来源

规则会更新，涉及期限、页数、格式、签字和 AI 声明时，以现行版本为准：

- [移民规则 Rule 10：卷宗内容与期限](https://laws-lois.justice.gc.ca/eng/regulations/SOR-93-22/section-10.html)
- [Federal Courts Rules 第 65 条：文件格式](https://laws-lois.justice.gc.ca/eng/regulations/SOR-98-106/section-65.html)
- [Federal Courts Rules 第 70 条：memorandum 内容](https://laws-lois.justice.gc.ca/eng/regulations/SOR-98-106/section-70.html)
- [Federal Courts Rules 第 80 条：宣誓书](https://laws-lois.justice.gc.ca/eng/regulations/SOR-98-106/section-80.html)
- [联邦法院网站：实务指引、AI 通知和电子提交](https://www.fct-cf.ca/)
