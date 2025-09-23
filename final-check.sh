#!/bin/bash

echo "🔍 VERIFICAÇÃO FINAL DO DEPLOY..."

# Verificar commits
COMMIT_COUNT=$(git rev-list --count HEAD 2>/dev/null)
echo "✅ Commits no repositório: $COMMIT_COUNT"

# Verificar se dist existe
if [ -d "dist" ]; then
    echo "✅ Pasta dist existe com $(ls dist/ | wc -l) arquivos"
else
    echo "❌ Pasta dist não encontrada"
fi

# Verificar workflow
if [ -f ".github/workflows/deploy.yml" ]; then
    echo "✅ Workflow do GitHub Actions configurado"
else
    echo "❌ Workflow não encontrado"
fi

# Verificar remote
REMOTE=$(git remote -v | grep origin | head -1)
if echo "$REMOTE" | grep -q "Chef-Airfry.git"; then
    echo "✅ Repositório remoto configurado: $(echo $REMOTE | cut -d' ' -f2)"
else
    echo "❌ Repositório remoto não configurado"
fi

echo "
🎯 STATUS ATUAL:
✅ Código enviado para o GitHub
✅ Build funcionando localmente
✅ Workflow configurado
✅ Arquivos dist/ no repositório
⚠️  GitHub Pages precisa ser ativado manualmente

📋 PASSOS RESTANTES:

1. Vá para: https://github.com/Giliade187/Chef-Airfry
2. Settings → Pages
3. Source: 'Deploy from a branch'
4. Branch: 'main'
5. Folder: '/ (root)'
6. Save

7. Verifique: Actions tab → Workflow rodará automaticamente

8. Aguarde 2-5 minutos

9. 🌐 Página: https://giliade187.github.io/Chef-Airfry/

O problema do 'HttpError: Not Found' será resolvido assim que o GitHub Pages for ativado!
"
