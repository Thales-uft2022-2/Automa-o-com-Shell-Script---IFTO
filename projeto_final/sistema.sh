#!/bin/bash

# ==========================================
# PROJETO FINAL - AUTOMAÇÃO SHELL
# Sistema de Gerenciamento Acadêmico
# Desenvolvedor: Thales Marques Rodrigues
# Instituição: IFTO
# Versão: 1.0
# ==========================================

# Restringir permissões de novos arquivos
umask 077

# Configuração dos diretórios
DIRETORIO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ARQUIVO="$DIRETORIO/dados/alunos.txt"

# Verificar instalação do DIALOG
if ! command -v dialog >/dev/null 2>&1; then
    echo "ERRO: O DIALOG não está instalado."
    echo "Execute: sudo apt install dialog -y"
    exit 1
fi

# Criar diretórios necessários
mkdir -p "$DIRETORIO/dados" \
         "$DIRETORIO/relatorios" \
         "$DIRETORIO/backups" || exit 1

# Inicializar banco de dados
if [ ! -s "$ARQUIVO" ]; then
    printf '%s\n' "ID;Nome;Idade;Curso;Cidade;Email" \
        > "$ARQUIVO" || exit 1
fi

# ==========================================
# CARREGAR MÓDULOS
# ==========================================

for MODULO in validacao cadastro consulta relatorios backup; do

    CAMINHO="$DIRETORIO/modulos/$MODULO.sh"

    if [ ! -r "$CAMINHO" ]; then
        echo "ERRO: Módulo $MODULO não encontrado!"
        exit 1
    fi

    source "$CAMINHO" || exit 1

done

# ==========================================
# TELA DE BOAS-VINDAS
# ==========================================

tela_inicial() {

    dialog --clear \
        --backtitle "IFTO - Projeto Final de Automação Shell" \
        --title "BEM-VINDO" \
        --msgbox "SISTEMA DE GERENCIAMENTO ACADÊMICO

Instituto Federal do Tocantins - IFTO

Curso: Sistemas para Internet
Disciplina: Automação Shell

Desenvolvedor: Thales Marques Rodrigues

Versão: 1.0

Pressione OK para acessar o sistema." 20 75
}

# ==========================================
# SOBRE O SISTEMA
# ==========================================

sobre_sistema() {

    dialog --clear \
        --title "SOBRE O SISTEMA" \
        --msgbox "SISTEMA DE GERENCIAMENTO ACADÊMICO

Desenvolvedor: Thales Marques Rodrigues
Instituição: IFTO
Curso: Sistemas para Internet
Disciplina: Automação Shell

Tecnologias utilizadas:

- Linux Ubuntu
- Bash / Shell Script
- DIALOG
- AWK
- Arquivos de texto

Funcionalidades:

- Cadastro e validação de alunos
- Consulta e pesquisa
- Atualização e exclusão
- Relatórios e estatísticas
- Cópias de segurança

Versão: 1.0
Ano: 2026" 28 75
}

# ==========================================
# MENU PRINCIPAL
# ==========================================

menu_principal() {

    local OPCAO
    local TOTAL

    while true; do

        TOTAL=$(awk 'END {print NR-1}' "$ARQUIVO")

        OPCAO=$(dialog --clear \
            --backtitle "IFTO - Sistema de Gerenciamento Acadêmico" \
            --title "MENU PRINCIPAL" \
            --cancel-label "Sair" \
            --menu "Total de alunos cadastrados: $TOTAL

Selecione uma funcionalidade:" 23 78 10 \
            1 "Cadastrar aluno" \
            2 "Listar alunos" \
            3 "Pesquisar aluno" \
            4 "Atualizar cadastro" \
            5 "Excluir aluno" \
            6 "Gerar relatório" \
            7 "Exibir estatísticas" \
            8 "Gerenciar backups" \
            9 "Sobre o sistema" \
            0 "Sair do sistema" \
            3>&1 1>&2 2>&3)

        case "$OPCAO" in

            1) cadastrar_aluno ;;
            2) listar_alunos ;;
            3) pesquisar_aluno ;;
            4) atualizar_aluno ;;
            5) excluir_aluno ;;
            6) gerar_relatorio ;;
            7) exibir_estatisticas ;;
            8) menu_backup ;;
            9) sobre_sistema ;;

            0|"")
                if dialog --title "CONFIRMAR SAÍDA" \
                    --yesno "Deseja realmente sair do sistema?" 8 55; then
                    break
                fi
                ;;

        esac

    done
}

# ==========================================
# INICIALIZAÇÃO DO SISTEMA
# ==========================================

tela_inicial

menu_principal

clear

echo "=========================================="
echo " SISTEMA DE GERENCIAMENTO ACADÊMICO"
echo "=========================================="
echo
echo "Sistema encerrado com sucesso!"
echo "Obrigado por utilizar o sistema."
echo
echo "Desenvolvedor: Thales Marques Rodrigues"
echo "IFTO - Automação Shell - 2026"
echo "=========================================="
