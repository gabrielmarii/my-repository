# Boleco FC ⚽

Jogo de bichinho virtual de futebol, no estilo Pou. O Boleco é uma bola de futebol com rosto.
Feito para celular, todo em português, num único arquivo HTML. Versão atual: **v53**.

## O que tem aqui

| Pasta / arquivo | O que é |
|---|---|
| `index.html` | O jogo inteiro. Abra no navegador e jogue. |
| `resumo-v53.html` | Resumo do jogo e das novidades da v53. |
| `android/` | App Android (WebView) que roda o mesmo jogo, offline. |
| `../.github/workflows/boleco-apk.yml` | Gera o APK automaticamente no GitHub. |

## Jogar no navegador (GitHub Pages)

Com o GitHub Pages ligado neste repositório, o jogo fica em:
**https://gabrielmarii.github.io/my-repository/boleco-fc/**

O save fica no próprio navegador (localStorage). Fora do claude.ai não existe a cópia na conta:
use o Código de backup do jogo para levar o save de um lugar para outro.

## Instalar no PC (Windows)

1. Abra **https://gabrielmarii.github.io/my-repository/boleco-fc/** no Chrome ou no Edge.
2. Clique em **Instalar** (botão amarelo no jogo) ou no ícone de instalar no fim da barra de endereço.
3. O Boleco FC abre em janela própria, fica no menu Iniciar e funciona sem internet. As atualizações chegam sozinhas.

Arquivos disso: `manifest.webmanifest`, `sw.js` e os ícones `icon-*.png`.

## Gerar o APK

O APK é gerado pela aba **Actions** do GitHub (workflow "Boleco FC - gerar APK"), sempre que o jogo
ou a pasta `android/` mudam na `main`, ou quando você clica em **Run workflow**. O APK é publicado numa **Release** do GitHub. Link direto, sempre da versão mais nova:
**https://github.com/gabrielmarii/my-repository/releases/latest/download/BolecoFC.apk**
(Ele também fica em Artifacts, dentro de um .zip.)

### A chave de assinatura (importante)

Todo APK precisa ser assinado. As atualizações do app **precisam usar sempre a mesma chave**;
se a chave mudar, o Android pede para desinstalar o app antigo, e isso **apaga o save**.

Como este repositório é público, a chave (`boleco.keystore`) **não** fica aqui. Ela vai guardada
como *secret* do GitHub, que ninguém consegue ver. São dois secrets, em
Settings → Secrets and variables → Actions → New repository secret:

- `BOLECO_KEYSTORE_BASE64`: o arquivo da chave em texto (base64)
- `BOLECO_KEYSTORE_PASSWORD`: a senha da chave

Guarde também uma cópia do `boleco.keystore` num lugar seguro fora do GitHub.

### Gerar no próprio computador (Ubuntu/Debian)

    sudo apt-get install -y aapt apksigner zipalign dalvik-exchange android-sdk-platform-23 openjdk-17-jdk python3
    BOLECO_KEYSTORE=/caminho/boleco.keystore BOLECO_KEYSTORE_PASSWORD=suasenha ./android/build.sh

O APK sai em `android/build/BolecoFC.apk`.

## Nova versão do jogo

1. Troque o `index.html` pelo HTML novo.
2. Em `android/AndroidManifest.xml`, aumente `versionCode` e `versionName` (ex.: 47 → 48).
3. Envie para a `main`. O Pages atualiza o jogo e o Actions gera o APK novo.

## Merge automático

O workflow `boleco-merge.yml` faz o merge sozinho dos PRs do jogo, atualiza o site e gera o APK. Ele só age quando a
branch é deste repositório e começa com `claude/`, o PR é do dono do repositório, não é rascunho, só muda a pasta
`boleco-fc/` e o código passa na checagem. Os outros PRs continuam esperando o merge manual.
Para desligar: **Actions** → "Boleco FC - merge automático" → **...** → **Disable workflow**.
