#!/bin/bash

# ==========================================
# MÓDULO DE RELATÓRIOS E ESTATÍSTICAS
# Desenvolvedor: Thales Marques Rodrigues
# ==========================================

# ==========================================
# GERAR RELATÓRIO
# ==========================================

gerar_relatorio() {

    verificar_registros || return

    local RELATORIO="$DIRETORIO/relatorios/relatorio_alunos.txt"
    local TOTAL
    local ID NOME IDADE CURSO CIDADE EMAIL

    TOTAL=$(awk 'END {print NR-1}' "$ARQUIVO")

    if ! {

        echo "================================================"
        echo "       SISTEMA DE GERENCIAMENTO ACADÊMICO"
        echo "              RELATÓRIO DE ALUNOS"
        echo "================================================"
        echo
        echo "Instituição: IFTO"
        echo "Desenvolvedor: Thales Marques Rodrigues"
        echo "Disciplina: Automação Shell"
        echo "Data: $(date '+%d/%m/%Y')"
        echo "Horário: $(date '+%H:%M:%S')"
        echo "Total de alunos: $TOTAL"
        echo
        echo "================================================"

        while IFS=';' read -r ID NOME IDADE CURSO CIDADE EMAIL; do

            echo
            echo "ID: $ID"
            echo "Nome: $NOME"
            echo "Idade: $IDADE anos"
            echo "Curso: $CURSO"
            echo "Cidade: $CIDADE"
            echo "E-mail: $EMAIL"
            echo "------------------------------------------------"

        done < <(tail -n +2 "$ARQUIVO")

        echo
        echo "Total de registros: $TOTAL"
        echo "Fim do relatório."
        echo "================================================"

    } > "$RELATORIO"; then

        mensagem_erro "Não foi possível gerar o relatório!"
        return 1

    fi

    dialog --clear \
        --title "RELATÓRIO DE ALUNOS" \
        --textbox "$RELATORIO" 25 85

    dialog --title "RELATÓRIO GERADO" \
        --msgbox "Relatório salvo com sucesso!

Arquivo:
relatorios/relatorio_alunos.txt" 12 65
}

# ==========================================
# EXIBIR ESTATÍSTICAS
# ==========================================

exibir_estatisticas() {

    verificar_registros || return

    local TOTAL MEDIA MENOR MAIOR
    local CURSOS CIDADES TEMP

    TOTAL=$(awk 'END {print NR-1}' "$ARQUIVO")

    MEDIA=$(awk -F';' '
        NR > 1 {
            soma += $3
            total++
        }
        END {
            if (total > 0)
                printf "%.2f", soma / total
            else
                print 0
        }
    ' "$ARQUIVO")

    MENOR=$(awk -F';' '
        NR == 2 {menor = $3 + 0}
        NR > 2 && $3 + 0 < menor {menor = $3 + 0}
        END {print menor}
    ' "$ARQUIVO")

    MAIOR=$(awk -F';' '
        NR == 2 {maior = $3 + 0}
        NR > 2 && $3 + 0 > maior {maior = $3 + 0}
        END {print maior}
    ' "$ARQUIVO")

    # Quantidade de alunos por curso
    CURSOS=$(awk -F';' '
        NR > 1 {curso[$4]++}
        END {
            for (c in curso)
                printf "%s: %d aluno(s)\n", c, curso[c]
        }
    ' "$ARQUIVO" | sort)

    # Quantidade de alunos por cidade
    CIDADES=$(awk -F';' '
        NR > 1 {cidade[$5]++}
        END {
            for (c in cidade)
                printf "%s: %d aluno(s)\n", c, cidade[c]
        }
    ' "$ARQUIVO" | sort)

    TEMP=$(mktemp) || {
        mensagem_erro "Erro ao gerar estatísticas!"
        return 1
    }

    if ! printf '%s\n' \
        "ESTATÍSTICAS DO SISTEMA" \
        "" \
        "Total de alunos: $TOTAL" \
        "Média de idade: $MEDIA anos" \
        "Menor idade: $MENOR anos" \
        "Maior idade: $MAIOR anos" \
        "" \
        "ALUNOS POR CURSO" \
        "$CURSOS" \
        "" \
        "ALUNOS POR CIDADE" \
        "$CIDADES" > "$TEMP"; then

        rm -f -- "$TEMP"
        mensagem_erro "Erro ao gravar estatísticas!"
        return 1

    fi

    dialog --clear \
        --title "ESTATÍSTICAS ACADÊMICAS" \
        --textbox "$TEMP" 24 80

    rm -f -- "$TEMP"
}
