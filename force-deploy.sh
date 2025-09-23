#!/bin/bash

echo "🚀 FORÇANDO DEPLOY NO GITHUB PAGES..."

# Verificar se há commits
if git rev-list --count HEAD 2>/dev/null | grep -q '[0-9]'; then
    echo "✅ Commits encontrados"

    # Fazer build
    echo "🏗️  Fazendo build..."
    npm run build

    if [ -d "dist" ]; then
        echo "✅ Build realizado com sucesso"

        # Adicionar arquivos do build
        git add dist/
        git commit -m "Force deploy - fix GitHub Pages"

        echo "📤 Fazendo push..."
        git push origin main

        echo "
🎉 FORÇADO PUSH!

🔧 O que foi feito:
• ✅ Build forçado
• ✅ Arquivos dist/ atualizados
• ✅ Push realizado
• ✅ GitHub Actions deve rodar automaticamente

📋 PARA ATIVAR GITHUB PAGES:

1. ✅ Vá para: https://github.com/Giliade187/Chef-Airfry
2. ✅ Settings → Pages
3. ✅ Source: 'Deploy from a branch'
4. ✅ Branch: 'main'
5. ✅ Folder: '/ (root)'
6. ✅ Save

7. ⏰ AGUARDE 2-5 minutos

8. 🌐 A página estará em: https://giliade187.github.io/Chef-Airfry/

🔍 VERIFIQUE:
• Actions tab deve mostrar workflow rodando
• Status deve mudar para verde
• Se houver erro, verifique as permissões

O problema do 'X' vermelho deve ser resolvido agora!
        "
    else
        echo "❌ Erro no build"
        exit 1
    fi
else
    echo "❌ Nenhum commit encontrado"
    exit 1
fi
