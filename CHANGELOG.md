# Changelog

Todas as alterações relevantes deste projeto. Formato baseado em [Keep a Changelog](https://keepachangelog.com/pt-PT/1.1.0/).

## [2.0.0] - 2026-12-11

### Adicionado
- **Ecrã de autenticação (SDDM)**: temas com pré-visualização, "Obter novos…", "Instalar de ficheiro…" e aplicar (passo de administrador pelo helper com `pkexec`).
- **Pré-visualizações como nas Definições do Sistema do KDE**: esquemas de cores, estilos das aplicações (widgets reais desenhados com cada estilo), estilos do Plasma (o relógio do próprio tema), decorações das janelas, ícones (seis ícones), cursores (ponteiros reais lidos do tema) e sons (botão "Ouvir" e cinco sons de teste).
- Botão **"Obter novos…"** oficial do KDE (KNewStuff) em cada menu, com as funções `i18n` do KDE fornecidas à loja (traduções reais de `/usr/share/locale`).
- O pacote instala em segundo plano a loja do KDE, o suporte de pré-visualizações e o QtSvg, se faltarem (`postinst`).
- O idioma segue também a escolha das Definições do Sistema (`plasma-localerc`).
- Novo ícone da aplicação: azul, com a paleta branca maior e mais realçada.

### Alterado
- Layouts do desktop renomeados: **5 Painéis**, **3 Painéis**, **Painel Único**, **Mosaico**, **Painel W7**, **Painel W11** e **Painel Mac**.
- "Estilo das apps" passou a **Estilo das aplicações**.
- Listas por ordem alfabética, com o nome no idioma do sistema; o estilo do Plasma de origem (Brisa) aparece na lista.
- A janela abre com cerca de 88 % da área útil do ecrã, centrada; as páginas usam toda a largura; barra lateral mais larga.

### Corrigido
- **Cores**: passa a ficar marcado só o esquema em uso (antes apareciam seis).
- Ícones, decorações, cursores, estilo do Plasma e ecrã de arranque em uso passam a ficar marcados mesmo quando vêm dos valores do sistema (`/etc/xdg`); as decorações são lidas como o KDE as lê (`kreadconfig6`).
- A barra de deslocamento da barra lateral já não tapa ícones nem nomes.
- Wallpaper: o texto da contagem de imagens mostrava `<PySide6.QtQml.QJSValue …>`.
- "Obter novos…" já não bloqueia a aplicação.

### Removido
- Menus GTK, Painel, Ambientes (desktops virtuais), Regras das janelas, Scripts do KWin, Alternador de tarefas e Ecrã de login (Plasma Login Manager).

## [1.2.0] - 2026-11-20

### Adicionado
- Novos menus, agrupados na barra lateral (Visual, Ambiente de trabalho, Janelas, Arranque): temas globais, cores, estilo das aplicações, estilo do Plasma, decorações, sons, ícones, cursores, GTK, painel, desktops virtuais, comportamento das janelas, regras, efeitos, scripts do KWin, alternador de tarefas, ecrã de arranque e ecrã de login.
- "Obter novos…", "Instalar de ficheiro…" (desempacotamento seguro na pasta do utilizador) e remover (só o que o utilizador instalou).
- Atalhos: Ctrl+1 a Ctrl+9 abrem as primeiras páginas, F1 abre o Sobre.
- Textos traduzidos: pt-PT, pt-BR, francês, espanhol e inglês.

## [1.1] - 2026-11-12

### Adicionado
- Barra lateral só com ícones por omissão, com botão para expandir; novo ícone; página Sobre.
- Traduções pt-PT, pt-BR, francês, espanhol e inglês, escolhidas pelo idioma do sistema.

### Corrigido
- Troca de tema: aceita o esquema de cores pelo id ou pelo nome e aplica o wallpaper Mainuan_B/Mainuan_C do modo escolhido.
- Validação do layout macOS.

### Removido
- Layout GNOME.

## [1.0] - 2026-11-12

- Primeira versão.

# 👤 Autor

Desenvolvido e mantido por David Caixinha.

## 🤝 Contribuir

Para reportar erros ou pedir funcionalidades:
- **Issues**: https://github.com/mainuan/mainuan-aparencia/issues
- **Email**: info@mainuanlinux.com
