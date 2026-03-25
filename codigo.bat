@echo off

mkdir Projeto

mkdir Projeto\Documentos
mkdir Projeto\Imagens
mkdir Projeto\Backup
mkdir Projeto\Temporario

echo Este é o arquivo leia-me do projeto > Projeto\leia-me.txt

echo Log iniciado > Projeto\Temporario\arquivo.log

copy Projeto\leia-me.txt Projeto\Backup

move Projeto\Temporario\arquivo.log Projeto\Backup

del /q Projeto\Temporario\*.log

echo.
echo Processo concluido!
pause