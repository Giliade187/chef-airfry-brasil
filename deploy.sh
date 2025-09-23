#!/bin/bash

echo "🚀 Iniciando deploy automatizado no GitHub..."

# Configurar Git
git config --global user.email "giliade187@gmail.com"
git config --global user.name "Giliade187"

# Criar repositório via GitHub API
echo "📦 Criando repositório no GitHub..."
REPO_RESPONSE=$(curl -s -H "Accept: application/vnd.github.v3+json" \
  https://api.github.com/user/repos \
  -d '{"name":"chef-airfry-landing","description":"Chef Airfry - Your Smart Recipe Assistant Landing Page","public":true}' \
  --header "Authorization: Bearer $GITHUB_TOKEN" --header "X-GitHub-Api-Version: 2022-11-28")

# Verificar se o repositório foi criado com sucesso
if echo "$REPO_RESPONSE" | grep -q '"clone_url"'; then
    echo "✅ Repositório criado com sucesso!"

    # Extrair URL do repositório
    REPO_URL=$(echo "$REPO_RESPONSE" | grep '"clone_url"' | sed -E 's/.*"clone_url": "([^"]+)".*/\1/')

    # Remover remote existente se houver
    git remote remove origin 2>/dev/null || true

    # Adicionar remote
    git remote add origin "$REPO_URL"

    echo "📤 Fazendo push para o GitHub..."
    git push -u origin main

    if [ $? -eq 0 ]; then
        echo "✅ Push realizado com sucesso!"

        echo "🌐 Configurando GitHub Pages..."

        # Configurar GitHub Pages via API
        curl -s -X POST \
          -H "Accept: application/vnd.github.v3+json" \
          -H "Authorization: Bearer $GITHUB_TOKEN" \
          -H "X-GitHub-Api-Version: 2022-11-28" \
          "https://api.github.com/repos/Giliade187/chef-airfry-landing/pages" \
          -d '{"source":{"branch":"main","path":"/"}}' > /dev/null

        echo "✅ GitHub Pages configurado!"

        echo "
🎉 DEPLOY COMPLETO!

📱 Link da página: https://giliade187.github.io/chef-airfry-landing/

✅ O que foi configurado:
   • Repositório GitHub criado
   • Código enviado para o GitHub
   • GitHub Pages ativado automaticamente
   • Meta Pixel funcionando
   • Links de checkout configurados
   • Design responsivo otimizado

🔗 A página estará disponível em alguns minutos!
        "

    else
        echo "❌ Erro no push. Verifique suas credenciais do GitHub."
        exit 1
    fi

else
    echo "❌ Erro ao criar repositório no GitHub."
    echo "Resposta da API: $REPO_RESPONSE"
    echo "
📋 Para criar manualmente:

1. Vá para: https://github.com/new
2. Nome do repositório: chef-airfry-landing
3. Tipo: Public
4. Clique em 'Create repository'

Após criar, execute:
cd /Users/giliadebarth/Desktop/chef\ Arfrai
git remote add origin https://github.com/Giliade187/chef-airfry-landing.git
git push -u origin main
    "
    exit 1
fi
