# Links para o Rhapsody

Navegador de internet para o **Rhapsody Developer Release 2 (Intel)**, o sistema
de 1998 que ligou o NeXTSTEP ao Mac OS X. É o [Links](http://links.twibright.com/)
2.30 com janela, menus e barra nativos (AppKit) e HTTPS atual.

![Artigo da Wikipédia sobre o NeXT Computer, com foto](docs/wikipedia.png)

*Wikipédia, por HTTPS. Na foto, o NeXTcube que foi o primeiro servidor da Web.*

| | |
|---|---|
| ![Primeira página da Web](docs/cern.png) | ![Site do NetBSD](docs/netbsd.png) |
| A primeira página da Web, no CERN | NetBSD |
| ![Resultados do DuckDuckGo](docs/busca.png) | ![Página inicial](docs/inicio.png) |
| Busca no DuckDuckGo Lite | Página inicial |

## O que faz

- Abre sites que funcionem sem JavaScript, com imagens PNG, JPEG e GIF.
- HTTPS com TLS 1.2 e verificação de certificados.
- Campo único para endereço e busca.
- Formulários, downloads, favoritos, copiar e colar, busca na página.

## Instalar

Precisa do Rhapsody DR2 para Intel com as ferramentas de desenvolvimento.

1. No computador atual: `./pacote.sh /tmp/pacote`. Ele baixa e confere os
   códigos-fonte e cria `links-rhapsody.tar`.
2. Leve o arquivo para o Rhapsody e, como root:

```sh
date -u 202612231200        # a hora UTC certa: AAAAMMDDhhmm
cd /usr/local/src
tar xf /caminho/links-rhapsody.tar
sh links-rhapsody/instalar.sh
```

3. Cada usuário roda uma vez `/usr/local/bin/rhrand-init` no Terminal.

O programa fica em `/Local/Applications/Links.app`. Com o relógio errado, nenhum
site HTTPS abre.

## Teclas

| Tecla | Ação |
|---|---|
| Command-L | ir ao campo de endereço (Esc desiste) |
| Command-[ e Command-] | voltar e avançar |
| Command-R | recarregar |
| Command-F | procurar na página |
| Command-= e Command-- | tamanho do texto |
| Command-B | favoritos |
| Command-Shift-H | página inicial |
| Esc | menu do Links |

Control com clique abre o menu do link. Os downloads vão para a pasta do usuário.

## Limites

- Sem JavaScript, quase sem CSS e sem TLS 1.3.
- Certificado vencido, de outro site ou desconhecido bloqueia a página, sem
  opção de ignorar. A revogação de certificados não é verificada.
- Uma janela só, e sem roda do mouse.

Testado no emulador 86Box, em dezembro de 2026. Ainda não testado em computador real.

## Como é feito

| Pasta | Conteúdo |
|---|---|
| `src/` | driver gráfico do Links em AppKit e HTTPS com BearSSL |
| `patches/` | mudanças no código do Links |
| `tls/` | [biblioteca TLS](tls) para a DR2, que serve a outros programas |
| `app/` | página inicial, ícone e dados do pacote |

O desenvolvimento acontece no
[rhapsody-cf27](https://github.com/eliel9012/rhapsody-cf27), que tem também
drivers de vídeo, som, rede e USB para a DR2.

## English

A web browser for Apple's **Rhapsody Developer Release 2 for Intel** (1998):
Links 2.30 with a native AppKit window, toolbar and menus, and TLS 1.2 through
BearSSL. Run `./pacote.sh DIR` on a modern computer to download and check the
sources, copy `links-rhapsody.tar` to Rhapsody, unpack it, set the clock and run
`sh links-rhapsody/instalar.sh` as root. The menus are in Portuguese. Tested in
86Box only.

## Licença

GPL 2 ou posterior, como o Links; veja [COPYING](COPYING). BearSSL, zlib, libpng
e libjpeg têm licenças próprias, permissivas, e são baixados de seus sites, não
distribuídos aqui. As páginas nas capturas pertencem aos seus autores; o texto da
Wikipédia é CC BY-SA 4.0.
