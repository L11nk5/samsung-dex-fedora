# Samsung DeX no Fedora com Wine

Este projeto organiza um prefixo Wine para executar o aplicativo **Samsung DeX para Windows** no Fedora. Não é uma versão Linux oficial do DeX: ele usa o instalador Windows da Samsung dentro do Wine.

## Ícones

| Ação | Script | Ícone |
| --- | --- | --- |
| Abrir o DeX | `abrir.sh` | <img src="assets/icons/samsung-dex.png" alt="Samsung DeX" width="48"> |
| Abrir o menu | `menu.sh` | <img src="assets/icons/menu.svg" alt="Menu" width="48"> |
| Instalar ou reparar | `instalar.sh` | <img src="assets/icons/install.svg" alt="Instalação" width="48"> |

Os ícones usados nesta tabela estão em `assets/icons/`. Créditos e licenças estão em [`assets/icons/ATTRIBUTION.md`](assets/icons/ATTRIBUTION.md).

## Situação testada

- O Samsung DeX para Windows foi instalado e iniciado pelo prefixo Wine deste projeto.
- A conexão sem fio ao DeX para PC foi estabelecida e a navegação na Internet foi confirmada.
- Em testes posteriores, a conexão nem sempre se estabeleceu ou permaneceu estável; o resultado pode variar entre tentativas e redes.
- Fedora Linux 45 x86_64
- Wine Staging 11.23
- Winetricks 20260125
- Samsung DeX para Windows 2.4.1.27
- Galaxy Note20 Ultra 5G (SM-N986B), Android 13 / One UI 5.1
- Conexão sem fio ao DeX para PC estabelecida; navegação na Internet confirmada

O resultado pode variar com outras versões do Fedora, Wine, aplicativo Samsung e celulares. A Samsung documenta DeX para PC em dispositivos compatíveis e não oferece suporte a DeX para PC em aparelhos com One UI 7 ou posterior. Consulte a [página de compatibilidade da Samsung](https://www.samsung.com/us/support/answer/ANS10001955/) e o [guia de resolução de problemas](https://www.samsung.com/us/support/troubleshoot/TSG10004626/).

## O que fica nesta pasta

- `instalar.sh`: inicializa o prefixo, instala .NET Framework 4.8 e Arial pelo Winetricks e executa o instalador Samsung em modo silencioso.
- `abrir.sh`: inicia o DeX já instalado.
- `menu.sh`: abre uma pequena janela com as opções de instalar/reparar ou abrir.
- `prefix/`: ambiente Wine local com Windows simulado, runtimes e o aplicativo instalado. Não deve ser enviado ao Git.
- `SamsungDeXSetupWin.exe`: instalador oficial baixado pelo usuário. Não está incluído no repositório.

Os scripts usam caminhos relativos à própria pasta, então o projeto pode ser movido depois de instalado. O prefixo fica gravável porque o DeX e seus componentes podem atualizar arquivos e configurações.

## Requisitos

No Fedora, instale Wine, Winetricks e Zenity pelo aplicativo **Software** ou pelo terminal:

```bash
sudo dnf install wine winetricks zenity
```

O Wine e o Winetricks precisam estar no `PATH`. Na primeira instalação, o Winetricks baixa os instaladores Microsoft para .NET 4.8 e Arial; isso pode levar alguns minutos e precisa de Internet. Para detalhes do Winetricks, consulte o [projeto oficial](https://github.com/Winetricks/winetricks).

## Instalação inicial

1. Baixe o instalador do **Samsung DeX para Windows** pelo site oficial da Samsung.
2. Salve-o nesta pasta com o nome exato `SamsungDeXSetupWin.exe`.
3. No Nautilus, clique com o botão direito em `instalar.sh` e escolha **Executar como programa** ou **Executar no terminal**. Se o Fedora abrir um editor de texto, feche-o e use a opção de executar no menu de contexto.
4. Aguarde a conclusão. A primeira execução prepara o Wine, adiciona .NET 4.8 e Arial ao prefixo e executa o instalador Samsung sem a interface gráfica, que fica preta no Wine.

Também é possível instalar pelo terminal, dentro da pasta do projeto:

```bash
./instalar.sh
```

Os scripts já têm permissão de execução no checkout. Caso isso se perca ao copiar os arquivos, use:

```bash
chmod +x instalar.sh abrir.sh menu.sh
```

## Abrir o DeX

No Nautilus, clique com o botão direito em `abrir.sh` e selecione **Executar como programa**. Essa é a opção direta para iniciar o aplicativo.

Para abrir o menu gráfico, execute `menu.sh` da mesma forma. O menu oferece **Instalar ou reparar o DeX** e **Abrir o DeX**. Também é possível executar qualquer um desses scripts em um terminal dentro da pasta:

```bash
./abrir.sh
./menu.sh
```

## Conectar o celular

Para a conexão sem fio testada:

1. Abra o aplicativo Samsung DeX no Fedora usando `abrir.sh`.
2. No Galaxy, abra o painel de Configurações rápidas e selecione DeX.
3. Escolha **DeX no PC**, selecione o computador e toque em **Iniciar agora**.
4. Se o computador mostrar uma solicitação, aceite-a.

A conexão do teste funcionou com o computador na rede local por Ethernet e o telefone no Wi‑Fi. Se o dispositivo não aparecer, confirme que o DeX está aberto e que os dois estão na mesma rede local; a Samsung recomenda a mesma rede Wi‑Fi, preferencialmente 5 GHz.

O modo USB não funcionou neste teste. O Fedora detectou o Note20 como MTP, mas o instalador do driver USB da Samsung depende de componentes de driver do Windows que o Wine não instalou. Selecionar “Transferência de arquivos / Android Auto” no telefone não resolve essa limitação do Wine. A conexão Wi‑Fi foi estabelecida e usada, mas pode falhar ou oscilar em outras tentativas.

## Solução de problemas

### A tela do instalador fica preta

Não abra o instalador manualmente. `instalar.sh` usa `/quiet /norestart` para contornar a interface gráfica preta do instalador Samsung no Wine.

### Aparece erro de .NET

Execute `instalar.sh`; ele prepara .NET 4.8 e Arial no prefixo com Winetricks antes de iniciar o instalador Samsung. Não interrompa a primeira execução, que pode demorar.

### `abrir.sh` diz que não encontrou o executável

Execute `instalar.sh` primeiro. Se o problema continuar, consulte `registro.log` (quando a instalação foi iniciada pelo menu) e os logs Samsung em `prefix/drive_c/users/<seu-usuário>/AppData/Local/Temp/`.

### A opção “Executar como programa” não aparece

No Nautilus, abra as preferências de comportamento para arquivos executáveis ou execute o script pelo terminal com `./abrir.sh`. Não abra `abrir.sh` em um editor de texto.

### A conexão sem fio falha ou cai

Mantenha o aplicativo Samsung DeX aberto no computador, selecione **DeX no PC** no telefone e aceite a solicitação no computador se ela aparecer. A descoberta do computador não garante que cada tentativa complete a conexão. Confirme que os dois dispositivos estão na mesma rede local; para reduzir variáveis, conecte ambos ao mesmo ponto de acesso Wi‑Fi e tente a banda de 5 GHz. Feche e reabra o DeX no computador e tente novamente.

## Git e arquivos locais

O `.gitignore` exclui o prefixo Wine, o instalador Samsung e registros de execução. Não publique `prefix/`: ele é grande, contém uma instalação específica desta máquina e pode conter dados locais do Wine. Baixe o instalador Windows diretamente da Samsung em cada máquina; o projeto não o redistribui.

Este projeto não é afiliado nem oficialmente suportado pela Samsung. O aplicativo e as marcas Samsung pertencem aos seus respectivos titulares. Este repositório documenta apenas scripts e instruções de execução via Wine. Os scripts deste repositório são distribuídos sob a licença MIT; isso não inclui o aplicativo ou instalador Samsung.
