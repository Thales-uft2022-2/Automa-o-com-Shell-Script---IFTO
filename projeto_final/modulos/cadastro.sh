#!/bin/bash

# ==========================================
# MÓDULO DE CADASTRO DE ALUNOS
# Desenvolvedor: Thales Marques Rodrigues
# ==========================================

# Gerar identificador automático
gerar_id() {
    awk -F';' '
        NR > 1 && $1 > maior { maior = $1 }
        END { print maior + 1 }
    ' "$ARQUIVO"
}

# Verificar se o e-mail já está cadastrado
email_existe() {
    awk -F';' -v email="$1" '
        NR > 1 && tolower($6) == tolower(email) {
            encontrado = 1
        }
        END { exit !encontrado }
    ' "$ARQUIVO"
}

# Cadastrar novo aluno
cadastrar_aluno() {

    local NOME=""
    local IDADE=""
    local CURSO=""
    local CIDADE=""
    local EMAIL=""
    local DADOS
    local ID

    while true; do

        DADOS=$(dialog --clear \
            --title "CADASTRO DE ALUNOS" \
            --backtitle "Sistema de Gerenciamento Acadêmico" \
            --form "Preencha todos os campos:" 18 75 5 \
            "Nome completo:" 1 1 "$NOME"   1 20 45 0 \
            "Idade:"         2 1 "$IDADE"  2 20 45 0 \
            "Curso:"         3 1 "$CURSO"  3 20 45 0 \
            "Cidade:"        4 1 "$CIDADE" 4 20 45 0 \
            "E-mail:"        5 1 "$EMAIL"  5 20 45 0 \
            3>&1 1>&2 2>&3)

        # Verificar cancelamento
        if [ $? -ne 0 ]; then
            return
        fi

        # Armazenar informações
        NOME=$(printf '%s\n' "$DADOS" | sed -n '1p')
        IDADE=$(printf '%s\n' "$DADOS" | sed -n '2p')
        CURSO=$(printf '%s\n' "$DADOS" | sed -n '3p')
        CIDADE=$(printf '%s\n' "$DADOS" | sed -n '4p')
        EMAIL=$(printf '%s\n' "$DADOS" | sed -n '5p')

        # Validar informações
        if ! validar_aluno "$NOME" "$IDADE" \
            "$CURSO" "$CIDADE" "$EMAIL"; then
            continue
        fi

        # Impedir e-mail duplicado
        if email_existe "$EMAIL"; then
            mensagem_erro "Este e-mail já está cadastrado!"
            continue
        fi

        # Gerar identificador
        ID=$(gerar_id)

        # Confirmar cadastro
        dialog --title "CONFIRMAR CADASTRO" \
            --yesno "Confirme os dados:

ID: $ID
Nome: $NOME
Idade: $IDADE
Curso: $CURSO
Cidade: $CIDADE
E-mail: $EMAIL

Deseja salvar o cadastro?" 18 75

        if [ $? -ne 0 ]; then
            continue
        fi

        # Gravar informações
        if printf '%s;%s;%s;%s;%s;%s\n' \
            "$ID" "$NOME" "$IDADE" \
            "$CURSO" "$CIDADE" "$EMAIL" >> "$ARQUIVO"; then

            dialog --title "CADASTRO REALIZADO" \
                --msgbox "Aluno cadastrado com sucesso!

ID: $ID
Nome: $NOME

Os dados foram armazenados corretamente." 12 65

            return 0

        else
            mensagem_erro "Não foi possível salvar o cadastro!"
        fi

    done
}
