
#!/bin/bash

# Atividade Avaliativa - Argumentos de linha de comando
# Objetivo: receber, validar e utilizar argumentos.

# Verifica se o usuário informou um argumento
if [ $# -eq 0 ]; then
    echo "Erro: nenhum argumento foi informado!"
    echo "Uso: ./atividade_avaliativa.sh NOME"
    exit 1
fi

# Captura o argumento informado
nome="$1"

# Exibe uma mensagem personalizada
echo "================================"
echo "   ATIVIDADE DE SHELL SCRIPT"
echo "================================"

if [ "$nome" = "Thales" ]; then
    echo "Olá, Thales! Seja bem-vindo!"
else
    echo "Olá, $nome! Bem-vindo ao programa!"
fi

echo "Nome do script: $0"
echo "Quantidade de argumentos: $#"
echo "================================"
