@echo off

echo list disk > "%temp%\dp.txt"
echo exit >> "%temp%\dp.txt"

diskpart /s "%temp%\dp.txt"
set /p dysk=select the boot device number (CHOOSE THE DEVICE EXACTLY TO AVOID MISTAKES):
echo select disk %dysk% >> "%temp%\dp1.txt"
echo clean >> "%temp%\dp1.txt"
echo create partition primary >> "%temp%\dp1.txt"
echo select partition 1 >> "%temp%\dp1.txt"
echo format fs=ntfs quick >> "%temp%\dp1.txt"
echo active >> "%temp%\dp1.txt"
echo exit >> "%temp%\dp1.txt"
diskpart /s "%temp%\dp1.txt"


del "%temp%\dp.txt"
del "%temp%\dp1.txt"

pause
