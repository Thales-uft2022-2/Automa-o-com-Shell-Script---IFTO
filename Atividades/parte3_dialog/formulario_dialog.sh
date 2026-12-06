#!/bin/bash

# =========================================
# ATIVIDADE AVALIATIVA - DIALOG PARTE 3
# Desenvolvedor: Thales Marques Rodrigues
# =========================================

# Formulário de cadastro
DADOS=$(dialog --clear \
    --title "FORMULÁRIO DE CADASTRO" \
    --backtitle "Sistema de Cadastro de Alunos" \
    --form "Preencha os campos abaixo:" 16 65 4 \
    "Nome completo:" 1 1 "" 1 18 35 0 \
    "Idade:"         2 1 "" 2 18 35 0 \
    "Curso:"         3 1 "" 3 18 35 0 \
    "Cidade:"        4 1 "" 4 18 35 0 \
    3>&1 1>&2 2>&3)

# Verificar se o usuário cancelou
if [ $? -ne 0 ]; then
    clear
    echo "Cadastro cancelado."
    exit 0
fi

# Armazenar as informações em variáveis
NOME=$(echo "$DADOS" | sed -n '1p')
IDADE=$(echo "$DADOS" | sed -n '2p')
CURSO=$(echo "$DADOS" | sed -n '3p')
CIDADE=$(echo "$DADOS" | sed -n '4p')

# Exibir resumo das informações
dialog --clear \
    --title "RESUMO DO CADASTRO" \
    --msgbox "Dados informados:

Nome: $NOME
Idade: $IDADE
Curso: $CURSO
Cidade: $CIDADE

Formulário finalizado com sucesso!" 15 65

# Encerrar o programa
clear
echo "Formulário encerrado."
