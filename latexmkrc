# 统一用 XeLaTeX；直接运行 latexmk 会依次编译三份文件。
$pdf_mode = 1;
$pdflatex = 'xelatex %O %S';
@default_files = ('affidavit.tex', 'affidavit-of-service.tex', 'main.tex');
