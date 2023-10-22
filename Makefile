InstallDependency:
	sudo apt update && sudo apt install texlive-latex-extra

InstallExtension:
	@echo "You need manually open VS Code, Then Press CTRL + P, Then copy and paste this 'ext install ChrisChinchilla.vscode-pandoc' into the Quick Open "

buildManualBook:
	pandoc -V geometry:a4paper -V geometry:margin=2.5cm -V geometry:nohead ./cover.md ./Home.md  ./userManualWeb.md ./userManualAndroid.md ./adminManual.md -o ManualBook.pdf

buildDocumentation:
	pandoc -V geometry:a4paper -V geometry:margin=2.5cm -V geometry:nohead ./cover.md ./Home.md ./docSystem.md ./docAndroid.md -o Documentation.pdf

build:
	pandoc -V geometry:a4paper -V geometry:margin=2.5cm -V geometry:nohead ./cover.md ./Home.md  ./userManualWeb.md ./userManualAndroid.md ./adminManual.md ./docSystem.md ./docAndroid.md -o "Manual Book And Documentation - Rekomendasin Web and app.pdf"

buildAll:
	pandoc -V geometry:a4paper -V geometry:margin=2.5cm -V geometry:nohead ./*.md -o all.pdf