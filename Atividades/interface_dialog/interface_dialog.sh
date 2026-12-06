#!/bin/bash

ARQUIVO="alunos.txt"

while true
do
    OPCAO=$(dialog --clear --title "SISTEMA DE CADASTRO DE ALUNOS" \
    --menu "Escolha uma opção:" 15 55 4 \
    1 "Cadastrar aluno" \
    2 "Consultar alunos" \
    3 "Sobre o sistema" \
    4 "Sair" \
    3>&1 1>&2 2>&3)

    case $OPCAO in
        1)
            NOME=$(dialog --inputbox "Digite o nome do aluno:" 10 50 3>&1 1>&2 2>&3)
            if [ -n "$NOME" ]; then
                echo "$NOME" >> "$ARQUIVO"
                dialog --msgbox "Aluno cadastrado com sucesso!" 8 45
            fi
            ;;
        2)
            if [ -s "$ARQUIVO" ]; then
                dialog --textbox "$ARQUIVO" 15 55
            else
                dialog --msgbox "Nenhum aluno cadastrado." 8 45
            fi
            ;;
        3)
            dialog --msgbox "Sistema desenvolvido por Thales.\nProjeto de Automação Shell com DIALOG." 9 55
            ;;
        4)
            break
            ;;
        *)
            break
            ;;
    esac
done

clear
echo "Sistema encerrado."
