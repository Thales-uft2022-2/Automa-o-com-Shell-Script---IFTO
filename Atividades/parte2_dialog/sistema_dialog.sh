#!/bin/bash

# ==================================
# SISTEMA ORGANIZADO COM DIALOG
# Desenvolvido por Thales
# ==================================

# Tela inicial
tela_inicial() {
    dialog --title "BEM-VINDO" \
    --msgbox "Bem-vindo ao Sistema de Gerenciamento!\n\nProjeto desenvolvido com Shell Script e DIALOG." 10 55
}

# Cadastro
menu_cadastro() {
    while true; do
        OPCAO=$(dialog --clear --title "MENU DE CADASTRO" \
        --menu "Escolha uma opção:" 15 55 3 \
        1 "Cadastrar aluno" \
        2 "Consultar alunos" \
        3 "Voltar ao menu principal" \
        3>&1 1>&2 2>&3)

        case "$OPCAO" in
            1)
                NOME=$(dialog --inputbox "Digite o nome do aluno:" 10 50 3>&1 1>&2 2>&3)
                if [ -n "$NOME" ]; then
                    echo "$NOME" >> alunos_parte2.txt
                    dialog --msgbox "Aluno cadastrado com sucesso!" 8 45
                fi
                ;;
            2)
                if [ -s alunos_parte2.txt ]; then
                    dialog --textbox alunos_parte2.txt 15 55
                else
                    dialog --msgbox "Nenhum aluno cadastrado." 8 45
                fi
                ;;
            3|"")
                break
                ;;
        esac
    done
}

# Relatórios
menu_relatorios() {
    dialog --title "RELATÓRIOS" \
    --msgbox "Área de relatórios.\n\nEsta funcionalidade poderá ser ampliada nas próximas aulas." 10 55
}

# Configurações
menu_configuracoes() {
    dialog --title "CONFIGURAÇÕES" \
    --msgbox "Área de configurações.\n\nEstrutura preparada para futuras implementações." 10 55
}

# Sobre o sistema
sobre_sistema() {
    dialog --title "SOBRE O SISTEMA" \
    --msgbox "Sistema de Gerenciamento\nDesenvolvido por Thales.\nProjeto de Automação Shell com DIALOG." 10 55
}

# Menu principal
menu_principal() {
    while true; do
        OPCAO=$(dialog --clear --title "MENU PRINCIPAL" \
        --menu "Selecione uma funcionalidade:" 17 60 5 \
        1 "Cadastro de alunos" \
        2 "Relatórios" \
        3 "Configurações" \
        4 "Sobre o sistema" \
        5 "Sair" \
        3>&1 1>&2 2>&3)

        case "$OPCAO" in
            1) menu_cadastro ;;
            2) menu_relatorios ;;
            3) menu_configuracoes ;;
            4) sobre_sistema ;;
            5|"") break ;;
        esac
    done
}

# Execução do programa
tela_inicial
menu_principal
clear
echo "Sistema encerrado."
