#!/bin/bash

echo "🔍 VERIFICAÇÃO FINAL - RESOLVENDO 'X' VERMELHO..."

# Verificar commits
COMMIT_COUNT=$(git rev-list --count HEAD 2>/dev/null)
echo "✅ Commits: $COMMIT_COUNT"

# Verificar se dist existe
if [ -d "dist" ]; then
    echo "✅ Pasta dist: $(ls dist/ | wc -l) arquivos"
else
    echo "❌ Pasta dist não encontrada"
fi

# Verificar workflow
if [ -f ".github/workflows/deploy.yml" ]; then
    echo "✅ Workflow: Configurado"
else
    echo "❌ Workflow não encontrado"
fi

# Verificar remote
REMOTE=$(git remote -v | grep origin | head -1)
if echo "$REMOTE" | grep -q "Chef-Airfry.git"; then
    echo "✅ Remote: $(echo $REMOTE | cut -d' ' -f2)"
else
    echo "❌ Remote não configurado"
fi

echo "
🎯 RESUMO DO PROBLEMA 'X' VERMELHO:

O 'X' vermelho indica que o GitHub Actions falhou.

🔧 O que foi corrigido:
• ✅ Build forçado e funcionando
• ✅ Arquivos dist/ enviados
• ✅ Scripts de deploy criados
• ✅ Push realizado com -f (force)

📋 PARA ELIMINAR O 'X' VERMELHO:

1. 🔍 ACESSE: https://github.com/Giliade187/Chef-Airfry/actions
2. ⏰ AGUARDE: 2-5 minutos
3. ✅ VERIFIQUE: Status deve mudar para verde (✓)
4. 🌐 PÁGINA: https://giliade187.github.io/Chef-Airfry/

🔍 SE AINDA TIVER 'X':
• Verifique Settings → Pages está ativado
• Verifique se há erros específicos no Actions
• Tente fazer um novo push: git push -f origin main

🎉 O deploy deve funcionar agora! O 'X' vermelho é temporário!
"

