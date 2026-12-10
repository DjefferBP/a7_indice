# a7_indice_djeffer

INSTRUÇÕES PARA TESTAR O PROJETO.

## API
*Para a API funcionar, e você conseguir testar o app, você deverá rodar a api localmente. Então segue as instruções para rodar*

### 1 ETAPA
    - Tenha a pasta **D_DataPack** em seu PC, nela está localizada a API
    - Vá até o diretorio que a pasta está localizada, EX: C:\Users\Aluno\Desktop\D_DataPack.
    - Entre no Terminal (aperte Windows e depois escreve **cmd** ou Windows + R e digite **cmd** e clique *Enter* ao terminar de escrever) depois acesse o diretorio da pasta com o comando: cd o_diretorio_que_voce_copiou
    - Ao conseguir acessar a pasta pelo Terminal, voce deve rodar "node --version". Se a versão atual do seu **Node for +18**, pode seguir para a etapa 3, se não, leia a **ETAPA 2**

### 2 ETAPA
    Se você está nessa etapa, provavelmente não tem o Node instalado em seu PC, nessa etapa irei intruir-lhe para a instalação.

    - Entre no site [Node](https://nodejs.org/pt-br "Node Js instalador")
    - No site, clique no botão de download. 
    - Deixe a versão padrão que está configurada (26+ LTS) se não, abra o seletor, e escolha uma versão 18+ LTS
    - Clique no "Instalador do windows (msi)" e aguarde o download. 
    - Ao finalizar, abra o instalador, aceite os termos, e prossiga com todas as opções padrão e instale.
    - Quando a instalação estiver concluída, abra um novo terminal. Digite novamente *node --version*. Agora deve retornar a versão atual do Node.
    - Nesse novo terminal, acesse novamente o diretório da pasta copiada, e prossiga para a próxima etapa.

### 3 ETAPA
    - Com o terminal aberto na pasta, você deve digitar o comando *npm start*
    - A API deve começar a rodar
    - Para realizar testes, abra os seguintes endereços no seu navegador:
    http://localhost:3100/api/d/health
    http://localhost:3100/api/d/categorias
    - Estes são endereços que retonam dados. A API possui uma função de *Admnistrador*, você pode acessa-la pela seguinte url
    http://localhost:3100/admin

    - Se tudo isso funcionou normalmente, parabéns, você configurou a API. Agora prossiga com a leitura.

## TESTE
*Para rodar o teste, você deve abrir o projeto no seu PC, pode ser no VSCode ou no Android Studio.*

    - Você deve conferir se possui o emulador. Inice o emulador indicado pela prova (de preferência Pixel tablet) e espere o editor ou a IDE reconhecer o emulador.
    - Você deve abrir um terminal dentro do local que você abriu a pasta. Atalhos: VSCode (Ctrl + ') | Android Studio (Alt + F12)
    - Com o emulador já selecionado, no terminal, digite **flutter test integration_test/app_test.dart**
    - A compilação do teste deve iniciar, aguarde para começar a avaliação.
