@echo off
setlocal

set LOG=Projeto\log_geral.txt

echo =============================== >> %LOG%
echo Inicio do script: %date% %time% >> %LOG%
echo =============================== >> %LOG%

mkdir Projeto
echo Pasta Projeto criada >> %LOG%

mkdir Projeto\Documentos
mkdir Projeto\Imagens
mkdir Projeto\Backup
mkdir Projeto\Temporario
echo Subpastas criadas >> %LOG%

echo Este é o arquivo leia-me do projeto > Projeto\leia-me.txt
echo Arquivo leia-me.txt criado >> %LOG%

echo Log iniciado > Projeto\Temporario\arquivo.log
echo Arquivo .log criado >> %LOG%

copy Projeto\leia-me.txt Projeto\Backup >nul
echo leia-me.txt copiado para Backup >> %LOG%

move Projeto\Temporario\arquivo.log Projeto\Backup >nul
echo arquivo.log movido para Backup >> %LOG%

del /q Projeto\Temporario\*.log
echo Logs da pasta Temporario excluidos >> %LOG%

powershell -Command "Compress-Archive -Path 'Projeto\Backup\*' -DestinationPath 'Projeto\Backup.zip' -Force"
echo Pasta Backup compactada em Backup.zip >> %LOG%

echo Fim do script: %date% %time% >> %LOG%
echo.
echo Processo concluido! Verifique o log em Projeto\log_geral.txt
pause