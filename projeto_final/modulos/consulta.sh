#!/bin/bash

# ==========================================
# MÓDULO DE CONSULTA E GERENCIAMENTO
# Desenvolvedor: Thales Marques Rodrigues
# ==========================================

# Verificar se existem alunos cadastrados
verificar_registros() {
    if [ "$(wc -l < "$ARQUIVO")" -le 1 ]; then
        dialog --title "AVISO" \
            --msgbox "Nenhum aluno cadastrado!" 8 50
        return 1
    fi

    return 0
}

# ==========================================
# LISTAR ALUNOS
# ==========================================

listar_alunos() {

    verificar_registros || return

    dialog --clear \
        --title "ALUNOS CADASTRADOS" \
        --textbox "$ARQUIVO" 22 85
}

# ==========================================
# PESQUISAR ALUNO
# ==========================================

pesquisar_aluno() {

    verificar_registros || return

    local BUSCA
    local RESULTADO

    BUSCA=$(dialog --title "PESQUISAR ALUNO" \
        --inputbox "Digite o nome, ID ou e-mail:" 10 65 \
        3>&1 1>&2 2>&3) || return

    validar_campo "$BUSCA" "Pesquisa" || return

    RESULTADO=$(awk -F';' -v busca="$BUSCA" '
        NR > 1 &&
        (index(tolower($2), tolower(busca)) ||
         index(tolower($6), tolower(busca)) ||
         $1 == busca) {
            printf "ID: %s\n", $1
            printf "Nome: %s\n", $2
            printf "Idade: %s\n", $3
            printf "Curso: %s\n", $4
            printf "Cidade: %s\n", $5
            printf "E-mail: %s\n", $6
            printf "------------------------------\n"
        }
    ' "$ARQUIVO")

    if [ -z "$RESULTADO" ]; then
        dialog --msgbox "Nenhum aluno encontrado!" 8 50
    else
        dialog --title "RESULTADO DA PESQUISA" \
            --msgbox "$RESULTADO" 22 80
    fi
}

# ==========================================
# ATUALIZAR ALUNO
# ==========================================

atualizar_aluno() {

    verificar_registros || return

    local ID REGISTRO DADOS
    local NOME IDADE CURSO CIDADE EMAIL
    local TEMP

    ID=$(dialog --title "ATUALIZAR ALUNO" \
        --inputbox "Informe o ID do aluno:" 10 55 \
        3>&1 1>&2 2>&3) || return

    if ! [[ "$ID" =~ ^[0-9]+$ ]]; then
        mensagem_erro "Informe um ID numérico!"
        return
    fi

    REGISTRO=$(awk -F';' -v id="$ID" \
        'NR > 1 && $1 == id {print; exit}' "$ARQUIVO")

    if [ -z "$REGISTRO" ]; then
        mensagem_erro "Aluno não encontrado!"
        return
    fi

    IFS=';' read -r ID NOME IDADE CURSO CIDADE EMAIL \
        <<< "$REGISTRO"

    while true; do

        DADOS=$(dialog --title "EDITAR CADASTRO" \
            --form "Atualize os dados do aluno:" 18 75 5 \
            "Nome:"   1 1 "$NOME"   1 20 45 0 \
            "Idade:"  2 1 "$IDADE"  2 20 45 0 \
            "Curso:"  3 1 "$CURSO"  3 20 45 0 \
            "Cidade:" 4 1 "$CIDADE" 4 20 45 0 \
            "E-mail:" 5 1 "$EMAIL"  5 20 45 0 \
            3>&1 1>&2 2>&3) || return

        NOME=$(printf '%s\n' "$DADOS" | sed -n '1p')
        IDADE=$(printf '%s\n' "$DADOS" | sed -n '2p')
        CURSO=$(printf '%s\n' "$DADOS" | sed -n '3p')
        CIDADE=$(printf '%s\n' "$DADOS" | sed -n '4p')
        EMAIL=$(printf '%s\n' "$DADOS" | sed -n '5p')

        validar_aluno "$NOME" "$IDADE" \
            "$CURSO" "$CIDADE" "$EMAIL" || continue

        # Verificar e-mail duplicado em outro cadastro
        if awk -F';' -v id="$ID" -v email="$EMAIL" '
            NR > 1 && $1 != id &&
            tolower($6) == tolower(email) {
                encontrado = 1
            }
            END {exit !encontrado}
        ' "$ARQUIVO"; then

            mensagem_erro "E-mail já utilizado por outro aluno!"
            continue
        fi

        dialog --title "CONFIRMAR ATUALIZAÇÃO" \
            --yesno "Deseja salvar as alterações?" 8 55 \
            || continue

        TEMP=$(mktemp "${ARQUIVO}.XXXXXX") || {
            mensagem_erro "Erro ao criar arquivo temporário!"
            return
        }

        if while IFS=';' read -r A B C D E F; do

            if [[ "$A" == "$ID" ]]; then
                printf '%s;%s;%s;%s;%s;%s\n' \
                    "$ID" "$NOME" "$IDADE" \
                    "$CURSO" "$CIDADE" "$EMAIL"
            else
                printf '%s;%s;%s;%s;%s;%s\n' \
                    "$A" "$B" "$C" "$D" "$E" "$F"
            fi

        done < "$ARQUIVO" > "$TEMP" &&
            mv -- "$TEMP" "$ARQUIVO"; then

            dialog --title "SUCESSO" \
                --msgbox "Cadastro atualizado com sucesso!" 8 55
        else
            rm -f -- "$TEMP"
            mensagem_erro "Não foi possível atualizar o cadastro!"
        fi

        return

    done
}

# ==========================================
# EXCLUIR ALUNO
# ==========================================

excluir_aluno() {

    verificar_registros || return

    local ID REGISTRO TEMP

    ID=$(dialog --title "EXCLUIR ALUNO" \
        --inputbox "Informe o ID do aluno:" 10 55 \
        3>&1 1>&2 2>&3) || return

    if ! [[ "$ID" =~ ^[0-9]+$ ]]; then
        mensagem_erro "Informe um ID numérico!"
        return
    fi

    REGISTRO=$(awk -F';' -v id="$ID" \
        'NR > 1 && $1 == id {print; exit}' "$ARQUIVO")

    if [ -z "$REGISTRO" ]; then
        mensagem_erro "Aluno não encontrado!"
        return
    fi

    dialog --title "CONFIRMAR EXCLUSÃO" \
        --yesno "Registro selecionado:

$REGISTRO

Deseja realmente excluir este aluno?" 15 80 \
        || return

    TEMP=$(mktemp "${ARQUIVO}.XXXXXX") || {
        mensagem_erro "Erro ao criar arquivo temporário!"
        return
    }

    if awk -F';' -v id="$ID" \
        'NR == 1 || $1 != id' "$ARQUIVO" > "$TEMP" &&
        mv -- "$TEMP" "$ARQUIVO"; then

        dialog --title "SUCESSO" \
            --msgbox "Aluno excluído com sucesso!" 8 55
    else
        rm -f -- "$TEMP"
        mensagem_erro "Não foi possível excluir o aluno!"
    fi
}
