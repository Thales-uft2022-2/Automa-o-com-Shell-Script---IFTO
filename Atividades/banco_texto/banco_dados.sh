
#!/bin/bash

# Atividade Avaliativa - Banco de Dados em Modo Texto
# Operacoes: inserir, consultar, atualizar e excluir registros.

DIRETORIO="$(dirname "$0")"
BANCO="$DIRETORIO/dados.txt"

# Cria o arquivo caso ele nao exista
touch "$BANCO"

# Funcao para inserir registros
inserir() {
    echo ""
    echo "=== INSERIR REGISTRO ==="

    read -p "Nome: " nome
    read -p "Idade: " idade
    read -p "Cidade: " cidade

    if [[ -z "$nome" || -z "$idade" || -z "$cidade" ]]; then
        echo "Todos os campos sao obrigatorios!"
        return
    fi

    if [[ ! "$idade" =~ ^[0-9]+$ ]] || [[ "$nome$cidade" == *";"* ]]; then
        echo "Dados invalidos!"
        return
    fi

    id=$(awk -F';' 'BEGIN{m=0} $1+0>m{m=$1} END{print m+1}' "$BANCO")

    echo "$id;$nome;$idade;$cidade" >> "$BANCO"
    echo "Registro inserido com sucesso!"
}

# Funcao para consultar registros
consultar() {
    echo ""
    echo "=== REGISTROS CADASTRADOS ==="

    if [[ ! -s "$BANCO" ]]; then
        echo "Banco de dados vazio."
        return
    fi

    printf "%-5s %-25s %-10s %-20s\n" "ID" "NOME" "IDADE" "CIDADE"
    echo "--------------------------------------------------------------"

    while IFS=';' read -r id nome idade cidade; do
        printf "%-5s %-25s %-10s %-20s\n" "$id" "$nome" "$idade" "$cidade"
    done < "$BANCO"
}

# Funcao para atualizar registros
atualizar() {
    echo ""
    echo "=== ATUALIZAR REGISTRO ==="

    consultar

    read -p "Informe o ID que deseja atualizar: " busca

    if [[ ! "$busca" =~ ^[0-9]+$ ]]; then
        echo "ID invalido!"
        return
    fi

    encontrado=0
    temporario=$(mktemp)

    while IFS=';' read -r id nome idade cidade; do
        if [[ "$id" == "$busca" ]]; then
            encontrado=1

            read -p "Novo nome: " nn </dev/tty
            read -p "Nova idade: " ni </dev/tty
            read -p "Nova cidade: " nc </dev/tty

            if [[ -z "$nn" || -z "$ni" || -z "$nc" ]] ||
               [[ ! "$ni" =~ ^[0-9]+$ ]] ||
               [[ "$nn$nc" == *";"* ]]; then
                echo "Dados invalidos. Atualizacao cancelada."
                rm -f "$temporario"
                return
            fi

            printf '%s;%s;%s;%s\n' "$id" "$nn" "$ni" "$nc" >> "$temporario"
        else
            printf '%s;%s;%s;%s\n' "$id" "$nome" "$idade" "$cidade" >> "$temporario"
        fi
    done < "$BANCO"

    if [[ "$encontrado" -eq 1 ]]; then
        mv "$temporario" "$BANCO"
        echo "Registro atualizado com sucesso!"
    else
        rm -f "$temporario"
        echo "Registro nao encontrado!"
    fi
}

# Funcao para excluir registros
excluir() {
    echo ""
    echo "=== EXCLUIR REGISTRO ==="

    consultar

    read -p "Informe o ID que deseja excluir: " busca

    if [[ ! "$busca" =~ ^[0-9]+$ ]]; then
        echo "ID invalido!"
        return
    fi

    encontrado=0
    temporario=$(mktemp)

    while IFS=';' read -r id nome idade cidade; do
        if [[ "$id" == "$busca" ]]; then
            encontrado=1
        else
            printf '%s;%s;%s;%s\n' "$id" "$nome" "$idade" "$cidade" >> "$temporario"
        fi
    done < "$BANCO"

    if [[ "$encontrado" -eq 1 ]]; then
        mv "$temporario" "$BANCO"
        echo "Registro excluido com sucesso!"
    else
        rm -f "$temporario"
        echo "Registro nao encontrado!"
    fi
}

# Menu principal
while true; do
    echo ""
    echo "=================================="
    echo "   BANCO DE DADOS EM MODO TEXTO"
    echo "=================================="
    echo "1 - Inserir registro"
    echo "2 - Consultar registros"
    echo "3 - Atualizar registro"
    echo "4 - Excluir registro"
    echo "0 - Sair"
    echo "=================================="

    read -p "Escolha uma opcao: " opcao

    case "$opcao" in
        1) inserir ;;
        2) consultar ;;
        3) atualizar ;;
        4) excluir ;;
        0)
            echo "Encerrando o programa..."
            break
            ;;
        *)
            echo "Opcao invalida!"
            ;;
    esac
done

