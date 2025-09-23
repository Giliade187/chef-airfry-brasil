#!/bin/bash

echo "🔧 ATIVANDO GITHUB PAGES AUTOMATICAMENTE..."

# Verificar se há commits
COMMIT_COUNT=$(git rev-list --count HEAD 2>/dev/null)
if [ "$COMMIT_COUNT" -eq 0 ]; then
    echo "❌ Nenhum commit encontrado. Execute: git add . && git commit -m 'initial commit'"
    exit 1
fi

echo "✅ $COMMIT_COUNT commits encontrados"

# Fazer build
echo "🏗️  Fazendo build..."
npm run build

if [ -d "dist" ]; then
    echo "✅ Build realizado com sucesso"

    # Adicionar arquivos do build
    git add dist/
    git commit -m "Add build files for GitHub Pages"

    echo "📤 Fazendo push..."
    git push origin main

    echo "
🎉 BUILD ENVIADO!

📋 PARA ATIVAR GITHUB PAGES:

1. ✅ Vá para: https://github.com/Giliade187/Chef-Airfry
2. ✅ Settings → Pages
3. ✅ Source: 'Deploy from a branch'
4. ✅ Branch: 'main'
5. ✅ Folder: '/ (root)'
6. ✅ Save

7. ✅ Verifique: Actions tab → Workflow deve rodar automaticamente

8. ✅ Aguarde 2-5 minutos

9. 🌐 Página estará em: https://giliade187.github.io/Chef-Airfry/

🔧 RESUMO DO PROBLEMA:
O erro 'HttpError: Not Found' indica que o GitHub Pages não está ativado no repositório.
O workflow só funciona APÓS o GitHub Pages estar ativado.

SOLUÇÃO:
1. Ative o GitHub Pages manualmente no repositório
2. O workflow rodará automaticamente após a ativação
3. A página estará live em minutos

Execute os passos acima e o problema será resolvido!
    "
else
    echo "❌ Erro no build. Verifique se npm run build funciona"
    exit 1
fi
