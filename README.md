O que aconteceria se o arquivo leia-me.txt já existisse?
Como podemos modificar o script para não sobrescrever arquivos existentes?
Como adicionar um comando para compactar a pasta Backup automaticamente?

O código não seria executado ou daria erro, já que como manda ele criar, se já existisse um ele daria um erro.
Devemos incrementar a função de verificar os arquivos que já existem e ignora-los, criando novos, ou perguntando se ele pode sobrescrever eles
Devemos incrementar uma função de comprimir a pasta que queremos e apenas ela, comando que utilizei no powershell
