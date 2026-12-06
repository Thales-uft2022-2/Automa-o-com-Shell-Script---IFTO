#!/bin/bash

# ==========================================
# ATIVIDADE AVALIATIVA - DIALOG PARTE 4
# Desenvolvedor: Thales Marques Rodrigues
# ==========================================

NOME=""
IDADE=""
CURSO=""
CIDADE=""

# Função para exibir mensagens de erro
mensagem_erro() {
    dialog --title "ERRO DE VALIDAÇÃO" \
    --msgbox "$1" 10 60
}

# Repetir formulário até os dados serem válidos
while true; do

    DADOS=$(dialog --clear \
        --backtitle "Sistema de Cadastro de Alunos" \
        --title "FORMULÁRIO VALIDADO" \
        --form "Preencha todos os campos:" 16 70 4 \
        "Nome completo:" 1 1 "$NOME"   1 18 40 0 \
        "Idade:"         2 1 "$IDADE"  2 18 40 0 \
        "Curso:"         3 1 "$CURSO"  3 18 40 0 \
        "Cidade:"        4 1 "$CIDADE" 4 18 40 0 \
        3>&1 1>&2 2>&3)

    STATUS=$?

    # Verificar cancelamento
    if [ "$STATUS" -ne 0 ]; then
        clear
        echo "Cadastro cancelado."
        exit 0
    fi

    # Armazenar dados em variáveis
    NOME=$(printf '%s\n' "$DADOS" | sed -n '1p')
    IDADE=$(printf '%s\n' "$DADOS" | sed -n '2p')
    CURSO=$(printf '%s\n' "$DADOS" | sed -n '3p')
    CIDADE=$(printf '%s\n' "$DADOS" | sed -n '4p')

    # Validar nome
    if [[ ! "$NOME" =~ [^[:space:]] ]]; then
        mensagem_erro "O campo Nome completo é obrigatório!"
        continue
    fi

    # Validar idade vazia
    if [[ ! "$IDADE" =~ [^[:space:]] ]]; then
        mensagem_erro "O campo Idade é obrigatório!"
        continue
    fi

    # Validar formato da idade
    if [[ ! "$IDADE" =~ ^[0-9]{1,3}$ ]]; then
        mensagem_erro "A idade deve conter apenas números inteiros!"
        continue
    fi

    # Validar faixa etária
    if (( 10#$IDADE < 1 || 10#$IDADE > 120 )); then
        mensagem_erro "Informe uma idade entre 1 e 120 anos!"
        continue
    fi

    # Validar curso
    if [[ ! "$CURSO" =~ [^[:space:]] ]]; then
        mensagem_erro "O campo Curso é obrigatório!"
        continue
    fi

    # Validar cidade
    if [[ ! "$CIDADE" =~ [^[:space:]] ]]; then
        mensagem_erro "O campo Cidade é obrigatório!"
        continue
    fi

    # Todos os dados são válidos
    break

done

# Exibir resumo do cadastro
dialog --clear \
    --title "CADASTRO VALIDADO COM SUCESSO" \
    --msgbox "Todos os dados foram validados!

Nome: $NOME
Idade: $IDADE
Curso: $CURSO
Cidade: $CIDADE

Cadastro realizado com sucesso!" 16 70

clear
echo "Formulário encerrado com sucesso."
