# 台科大碩士論文

[主檔](../main.tex) 以繁體中文、機械工程系、碩士學位與 IEEE 引用格式為預設。章節、插圖、表格和引用是排版範例。研究規劃仍以[碩論架構規劃書](../docs/research/碩論架構規劃書.md)為準。

## 本機預覽

在專案根目錄用 PowerShell 7 執行以下指令。

```powershell
./tooling/latex/preview.ps1
```

腳本會從 Windows 字型目錄補齊缺少的[字型](assets/fonts/README.md)，再用 latexmk 執行 LuaLaTeX 與 Biber。通過來源範圍與編譯紀錄檢查後，才會更新 `thesis/out/thesis.pdf`。失敗時請查看 `build/thesis.log`、`build/thesis.blg` 和 `build/qa/log-warnings.txt`，先前的預覽可能仍在原處。

需要 Python 3 和 TeX Live 2025。腳本優先使用 `%LOCALAPPDATA%\MAX-phase\TinyTeX-2025\bin\windows`，也可用 `-TexBin` 指定其他 TeX Live 執行檔目錄，或使用 PATH 上的工具。

本機首編採用 [TinyTeX-1 v2025.12](https://github.com/rstudio/tinytex-releases/releases/tag/v2025.12)。在其他 Windows 電腦重建這個環境時，可將解壓後的 `TinyTeX` 資料夾放在上述 `TinyTeX-2025` 位置，再安裝下列套件。

```powershell
& "$env:LOCALAPPDATA\MAX-phase\TinyTeX-2025\bin\windows\tlmgr.bat" --repository https://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2025/tlnet-final install `
  luatexja haranoaji zhnumber algorithms algorithmicx ragged2e pdfpages titlesec caption pgf `
  tabularray ninecolors siunitx makecell multirow enumitem threeparttable threeparttablex `
  needspace seqsplit biblatex biblatex-ieee biber lua-ul setspace listings environ trimspaces `
  luatexbase ctablestack lualatex-math xpatch pdfmanagement-testphase tagpdf latex-lab pdflscape
```

## 上游正式環境

先備妥五個字型，再於具備 Docker、Bash、Make 和 Python 3 的環境從根目錄執行下列指令。上游透過[映像鎖定檔](../tooling/latex/texlive-image.lock)固定 Linux AMD64 的 TeX Live 2025。Windows 本機預覽未使用這個容器。

```bash
make doctor
make check && mkdir -p thesis/out && cp build/thesis.pdf thesis/out/thesis.pdf
```

確認 `make check` 通過再複製 PDF。編譯暫存、交付檔、授權字型與簽名文件均不提交。上游的 `make overleaf` 封裝會包含字型，請勿公開分享。

## 開始撰稿

- [封面資料](config/metadata.tex)填寫中英文題名、姓名、指導教授、畢業年月及關鍵詞。簽名頁路徑留空時會顯示預留頁。
- [摘要與致謝](content/frontmatter/)、[章節清單](content/chapters/mainmatter.tex)及[附錄](content/appendices/)可分別編輯。
- 正式書目寫入 [refs.bib](refs.bib)。開始撰稿時，移除[第二章](content/chapters/chapter02_literature_review.tex)的示範引用和[書目設定](content/bibliography/bibliography.tex)中載入範例 `references.bib` 的那一行。

## 模板來源

採用 [hank1224/NTUST-Thesis-Template 的 b30e6c9 版本](https://github.com/hank1224/NTUST-Thesis-Template/tree/b30e6c94bfa73adbf0507c654fce52b8a3f0d9be)，保留[原始 MIT 授權](../vendor/NTUST-Thesis-Template/LICENSE)。本專案調整中文預設值與範例、接入既有書目、新增 Windows 預覽，並將本機交付目錄排除於 Overleaf 封裝之外。
