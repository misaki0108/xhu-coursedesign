@echo off
chcp 65001 >nul
echo === 第一次编译 (XeLaTeX) ===
xelatex -interaction=nonstopmode -halt-on-error main.tex
if errorlevel 1 goto :error
echo === 第二次编译 (生成目录与交叉引用) ===
xelatex -interaction=nonstopmode -halt-on-error main.tex
if errorlevel 1 goto :error
echo.
echo 编译完成，输出文件：main.pdf
goto :end
:error
echo.
echo 编译失败，请查看上方日志。
:end
pause
