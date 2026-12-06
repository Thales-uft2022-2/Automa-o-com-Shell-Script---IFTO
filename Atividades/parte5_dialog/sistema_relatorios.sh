#!/bin/bash

# ==========================================
# ATIVIDADE AVALIATIVA - DIALOG PARTE 5
# Desenvolvedor: Thales Marques Rodrigues
# ==========================================

# Diretório e arquivos do projeto
DIRETORIO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ARQUIVO="$DIRETORIO/alunos.txt"
RELATORIO="$DIRETORIO/relatorio.txt"

# Criar arquivo de dados com cabeçalho
if [ ! -s "$ARQUIVO" ]; then
    echo "Nome;Idade;Curso;Cidade" > "$ARQUIVO"
fi

# Função para mensagens de erro
mensagem_erro() {
    dialog --title "ERRO" --msgbox "$1" 10 60
}

# ==========================================
# CADASTRO DE ALUNOS
# ==========================================

cadastrar_aluno() {

    local NOME=""
    local IDADE=""
    local CURSO=""
    local CIDADE=""
    local DADOS

    while true; do

        DADOS=$(dialog --clear \
            --title "CADASTRO DE ALUNOS" \
            --form "Preencha todos os campos:" 16 70 4 \
            "Nome completo:" 1 1 "$NOME"   1 18 40 0 \
            "Idade:"         2 1 "$IDADE"  2 18 40 0 \
            "Curso:"         3 1 "$CURSO"  3 18 40 0 \
            "Cidade:"        4 1 "$CIDADE" 4 18 40 0 \
            3>&1 1>&2 2>&3)

        if [ $? -ne 0 ]; then
            return
        fi

        NOME=$(printf '%s\n' "$DADOS" | sed -n '1p')
        IDADE=$(printf '%s\n' "$DADOS" | sed -n '2p')
        CURSO=$(printf '%s\n' "$DADOS" | sed -n '3p')
        CIDADE=$(printf '%s\n' "$DADOS" | sed -n '4p')

        # Validar campos obrigatórios
        if [[ ! "$NOME" =~ [^[:space:]] ]]; then
            mensagem_erro "O nome é obrigatório!"
            continue
        fi

        if [[ ! "$IDADE" =~ ^[0-9]{1,3}$ ]]; then
            mensagem_erro "Informe uma idade numérica válida!"
            continue
        fi

        if (( 10#$IDADE < 1 || 10#$IDADE > 120 )); then
            mensagem_erro "A idade deve estar entre 1 e 120 anos!"
            continue
        fi

        if [[ ! "$CURSO" =~ [^[:space:]] ]]; then
            mensagem_erro "O curso é obrigatório!"
            continue
        fi

        if [[ ! "$CIDADE" =~ [^[:space:]] ]]; then
            mensagem_erro "A cidade é obrigatória!"
            continue
        fi

        # Proteger o padrão de armazenamento
        if [[ "$NOME$CURSO$CIDADE" == *";"* ]]; then
            mensagem_erro "Não utilize ponto e vírgula nos campos!"
            continue
        fi

        # Gravar dados no arquivo
        if printf '%s;%s;%s;%s\n' \
            "$NOME" "$IDADE" "$CURSO" "$CIDADE" >> "$ARQUIVO"; then

            dialog --title "SUCESSO" \
                --msgbox "Aluno cadastrado com sucesso!\n\nOs dados foram gravados no arquivo alunos.txt." 10 60

            break
        else
            mensagem_erro "Não foi possível gravar os dados!"
        fi

    done
}

# ==========================================
# CONSULTAR ALUNOS
# ==========================================

consultar_alunos() {

    if [ "$(wc -l < "$ARQUIVO")" -le 1 ]; then
        dialog --msgbox "Nenhum aluno cadastrado!" 8 50
        return
    fi

    dialog --clear \
        --title "ALUNOS CADASTRADOS" \
        --textbox "$ARQUIVO" 20 80
}

# ==========================================
# GERAR RELATÓRIO
# ==========================================

gerar_relatorio() {

    local TOTAL
    local NUMERO=0

    TOTAL=$(awk 'END {print NR-1}' "$ARQUIVO")

    if ! {
        echo "========================================"
        echo "       RELATÓRIO DE ALUNOS"
        echo "========================================"
        echo
        echo "Data: $(date '+%d/%m/%Y %H:%M:%S')"
        echo "Total de alunos: $TOTAL"
        echo
        echo "========================================"

        while IFS=';' read -r NOME IDADE CURSO CIDADE; do

            NUMERO=$((NUMERO + 1))

            echo
            echo "Aluno: $NUMERO"
            echo "Nome: $NOME"
            echo "Idade: $IDADE"
            echo "Curso: $CURSO"
            echo "Cidade: $CIDADE"
            echo "----------------------------------------"

        done < <(tail -n +2 "$ARQUIVO")

        echo
        echo "Fim do relatório."
        echo "========================================"

    } > "$RELATORIO"; then
        mensagem_erro "Não foi possível gerar o relatório!"
        return
    fi

    dialog --clear \
        --title "RELATÓRIO DE ALUNOS" \
        --textbox "$RELATORIO" 25 80
}

# ==========================================
# SOBRE O SISTEMA
# ==========================================

sobre_sistema() {

    dialog --title "SOBRE O SISTEMA" \
        --msgbox "Sistema de Cadastro e Relatórios

Desenvolvedor: Thales Marques Rodrigues

Disciplina: Automação Shell

Tecnologias: Shell Script e DIALOG

Versão: 5.0" 15 65
}

# ==========================================
# MENU PRINCIPAL
# ==========================================

menu_principal() {

    while true; do

        OPCAO=$(dialog --clear \
            --backtitle "Projeto de Automação Shell - Parte 5" \
            --title "SISTEMA DE CADASTRO E RELATÓRIOS" \
            --menu "Escolha uma opção:" 18 70 5 \
            1 "Cadastrar aluno" \
            2 "Consultar alunos" \
            3 "Gerar relatório" \
            4 "Sobre o sistema" \
            5 "Sair" \
            3>&1 1>&2 2>&3)

        case "$OPCAO" in
            1) cadastrar_aluno ;;
            2) consultar_alunos ;;
            3) gerar_relatorio ;;
            4) sobre_sistema ;;
            5|"") break ;;
        esac

    done
}

# Executar sistema
menu_principal

clear
echo "Sistema encerrado com sucesso."
