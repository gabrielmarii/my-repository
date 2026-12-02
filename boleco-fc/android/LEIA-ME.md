# Boleco FC para Android (APK)

App Android simples que abre o jogo (assets/index.html) dentro de um WebView, sem internet obrigatória.

## Gerar de novo (Ubuntu/Debian, ou a sessão do Claude)
    sudo apt-get install -y aapt apksigner zipalign dalvik-exchange android-sdk-platform-23 openjdk-17-jdk python3
    BOLECO_KEYSTORE=/caminho/boleco.keystore BOLECO_KEYSTORE_PASSWORD=suasenha ./build.sh [caminho/do/jogo.html]
Sem caminho, usa ../index.html (o jogo deste repositório). O APK sai em build/BolecoFC.apk.
Antes, aumente versionCode/versionName no AndroidManifest.xml.
No GitHub, o workflow .github/workflows/boleco-apk.yml faz isso sozinho (veja ../README.md).

IMPORTANTE: a chave boleco.keystore NÃO fica no repositório (ele é público). Guarde-a fora daqui.
Atualizações precisam ser assinadas com a mesma chave, senão o Android pede para desinstalar
o app antigo, e isso apaga o save.

## O que o app faz
- Serve o jogo em https://appassets.androidplatform.net (origem fixa: o save do localStorage fica sempre no mesmo lugar).
- Fontes do jogo embutidas (funciona offline).
- Voltar: fecha o menu aberto, pausa a partida, senão manda o app para segundo plano.
- Salva o jogo quando o app vai para segundo plano.
- Tela cheia, retrato. A cópia na conta do claude.ai não existe no app; vale o save do aparelho + Código de backup.
