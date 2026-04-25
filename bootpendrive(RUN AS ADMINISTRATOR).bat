@echo off

echo list disk > "%temp%\dp.txt"
echo exit >> "%temp%\dp.txt"

diskpart /s "%temp%\dp.txt"
set /p dysk=wybierz numerek urzadenia do bootowania(WYBIERZ DOKŁADNIE URZADZENIE ZEBY SIE NIE POMYLIC):
echo select disk %dysk% >> "%temp%\dp1.txt"
echo clean >> "%temp%\dp1.txt"
echo create partition primary >> "%temp%\dp1.txt"
echo select partition 1 >> "%temp%\dp1.txt"
echo format fs=ntfs >> "%temp%\dp1.txt"
diskpart /s "%temp%\dp1.txt"


del "%temp%\dp.txt"
del "%temp%\dp1.txt"

pause