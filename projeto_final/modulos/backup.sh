#!/bin/bash

# ==========================================
# MÓDULO DE BACKUP
# Desenvolvedor: Thales Marques Rodrigues
# ==========================================

realizar_backup() {

    local PASTA_BACKUP="$DIRETORIO/backups"
    local DATA
    local DESTINO
    local TOTAL
    local TAMANHO

    # Verificar se existem registros
    verificar_registros || return

    # Criar diretório de backups
    if ! mkdir -p "$PASTA_BACKUP"; then
        mensagem_erro "Não foi possível criar a pasta de backup!"
        return 1
    fi

    # Gerar identificação do backup
    DATA=$(date '+%Y-%m-%d_%H-%M-%S-%N')

    DESTINO="$PASTA_BACKUP/alunos_backup_$DATA.txt"

    # Contabilizar registros
    TOTAL=$(awk 'END {print NR-1}' "$ARQUIVO")

    # Confirmar operação
    dialog --title "CONFIRMAR BACKUP" \
        --yesno "Deseja realizar uma cópia de segurança?

Total de alunos: $TOTAL

Os registros serão copiados para a pasta backups." 12 65 \
        || return

    # Realizar cópia de segurança
    if cp -- "$ARQUIVO" "$DESTINO"; then

        TAMANHO=$(du -h "$DESTINO" | cut -f1)

        dialog --clear \
            --title "BACKUP REALIZADO COM SUCESSO" \
            --msgbox "Cópia de segurança criada!

Arquivo:
$(basename "$DESTINO")

Data: $(date '+%d/%m/%Y')
Horário: $(date '+%H:%M:%S')
Total de alunos: $TOTAL
Tamanho: $TAMANHO

Local: backups/" 18 75

    else

        mensagem_erro "Não foi possível realizar o backup!"
        return 1

    fi
}

# ==========================================
# LISTAR BACKUPS EXISTENTES
# ==========================================

listar_backups() {

    local PASTA_BACKUP="$DIRETORIO/backups"
    local TEMP

    TEMP=$(mktemp) || {
        mensagem_erro "Erro ao criar arquivo temporário!"
        return 1
    }

    {
        echo "========================================"
        echo "       BACKUPS DISPONÍVEIS"
        echo "========================================"
        echo

        find "$PASTA_BACKUP" -maxdepth 1 \
            -type f -name 'alunos_backup_*.txt' \
            -printf '%f\n' | sort -r

    } > "$TEMP"

    dialog --title "LISTA DE BACKUPS" \
        --textbox "$TEMP" 22 85

    rm -f -- "$TEMP"
}

# ==========================================
# MENU DE BACKUP
# ==========================================

menu_backup() {

    local OPCAO

    while true; do

        OPCAO=$(dialog --clear \
            --title "GERENCIAMENTO DE BACKUPS" \
            --menu "Escolha uma opção:" 15 65 3 \
            1 "Realizar backup" \
            2 "Listar backups existentes" \
            0 "Voltar ao menu principal" \
            3>&1 1>&2 2>&3) || return

        case "$OPCAO" in
            1) realizar_backup ;;
            2) listar_backups ;;
            0) return ;;
        esac

    done
}
