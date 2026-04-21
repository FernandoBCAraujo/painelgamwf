# Painel Gerenciador GAM

O Painel de Ações GAM é um projeto simples de uma interface gráfica (GUI) para realizar ações corriqueiras em lote com e-mails educacionais gerenciados pelo Google Workspace for Education. Este projeto utiliza o Windows Form para ter uma visão mais amigável para o usuário. 

Essas ações incluem a redefinição de senha de vários e-mails, desarquivar vários e-mails, atualizar a unidade organizacional de e-mails e verificar existência de vários e-mails educacionais.

## Funcionalidades

* **Redefinir Senhas:** Atualização em massa com exigência de troca no primeiro login.
* **Mover OUs:** Organização rápida de usuários entre unidades organizacionais.
* **Desarquivar Contas:** Reativação imediata de e-mails suspensos.
* **Verificar Existência:** Checagem rápida se contas estão ativas no Workspace.
* **Botão Parar:** Interrupção segura de processos longos em tempo real.

## Como funciona?

### Pré-requisitos

Para utilizar o Painel de Ações GAM, é necessário que você esteja usando Windows 10 ou superior, tenha instalado em sua máquina o [GAM](https://github.com/GAM-team/GAM) (Google Apps Manager) e o Windows PowerShell 5.1 ou superior.

### Configuração Inicial
Antes de rodar o script pela primeira vez:

- Na pasta raiz do projeto, crie um arquivo chamado config.ini.

- Insira o seguinte conteúdo (substituindo pela sua senha padrão):

```ini
DefaultPassword=sua_senha_aqui
```

### Como usar?

Para usar o Painel de Ações GAM, basta:
- Fazer o download ou o git clone deste projeto;
- Abrir o Powershell e navegar até a pasta onde se encontra o projeto;
- Rodar o projeto com: 

```powershell
./Painel_GAM_WF_v3.ps1
```
### Como realizar as ações?

Para cada ação que você deseja realizar, o projeto irá ler um arquivo no formato .csv com apenas uma coluna e cabeçalho de nome email com os respectivos e-mails abaixo.

Exemplo:
```csv
email
email.exemplo1@dominio.com
email.exemplo2@dominio.com
email.exemplo3@dominio.com
email.exemplo4@dominio.com
email.exemplo5@dominio.com
email.exemplo6@dominio.com
email.exemplo7@dominio.com
```
#### Redefinindo senha de e-mails

Para redefinir senhas de vários e-mails educacionais, na aba <b>Redefinir Senha</b>, no campo "Redefinir senha para: " escolha qual será a senha padrão para os e-mails. Em seguida, escolha o arquivo que será processado ou arraste e solte no campo "Caminho CSV". Para iniciar, clique em "EXECUTAR REDEFINIÇÃO DE SENHA".

![Redefinir senha](img/redefinir_senha.png)

### Atualizando OU de e-mails

Para atualizar unidades organizacionais de vários e-mails, basta ir na aba <b>Atualizar OU</b>, inserir a unidade organizacional (OU) de destino dos e-mails, escolher ou arrastar o arquivo a ser processado e clicar em "EXECUTAR MUDANÇA DE OU".

![Atualizar OU](img/atualizar_ou.png)

### Desarquivando e-mails

Para desarquivar e-mails, basta selecionar a aba <b>Desarquivar</b>, escolher ou arrastar o arquivo a ser processado e clicar em "EXECUTAR DESARQUIVAMENTO".

![Desarquivar](img/desarquivar_emails.png)

### Verificando Existência de e-mails

Para verificar a existência de vários e-mails, basta ir na aba <b>Verificar Existência</b>, escolher ou arrastar o arquivo a ser processado e clicar em "INICIAR VERIFICAÇÃO DE E-MAILS".

![Verificar existência](img/verificar_existencia.png)

### Log de Processamento
Após cada execução, um arquivo .txt é gerado automaticamente na pasta do script (ex: Log_SENHA_20260418.txt). Ele detalha o sucesso ou o motivo da falha para cada e-mail processado.

### Parando a ação

Para parar uma ação que foi executada, basta, a qualquer momento, clicar no botão "PARA AÇÃO" para que o processamento atual seja interrompido.