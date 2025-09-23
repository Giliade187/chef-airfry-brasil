#!/bin/bash

echo "🔍 VERIFICANDO STATUS DO DEPLOY..."

# Verificar se há repositório remoto
if git remote -v | grep -q origin; then
    echo "✅ Repositório remoto configurado"

    # Verificar se há commits
    COMMIT_COUNT=$(git rev-list --count HEAD 2>/dev/null)
    if [ "$COMMIT_COUNT" -gt 0 ]; then
        echo "✅ Há $COMMIT_COUNT commits no repositório"

        # Tentar fazer push
        echo "📤 Tentando fazer push..."
        if git push origin main 2>/dev/null; then
            echo "✅ Push realizado com sucesso!"

            echo "
🎉 DEPLOY CONCLUÍDO!

📱 Link da página: https://giliade187.github.io/chef-airfry-landing/

🔧 Para ativar o GitHub Pages:
1. Vá para o repositório no GitHub
2. Settings → Pages
3. Source: 'Deploy from a branch'
4. Branch: 'main'
5. Folder: '/ (root)'
6. Save

7. Verifique: Actions tab para ver se o build está rodando

A página estará disponível em alguns minutos!
            "
        else
            echo "❌ Erro no push. Verifique suas credenciais do GitHub"
            echo "💡 Execute: git remote set-url origin https://SEU_TOKEN@github.com/Giliade187/chef-airfry-landing.git"
        fi
    else
        echo "❌ Nenhum commit encontrado"
    fi
else
    echo "❌ Nenhum repositório remoto configurado"
    echo "💡 Crie o repositório no GitHub primeiro: https://github.com/new"
fi
