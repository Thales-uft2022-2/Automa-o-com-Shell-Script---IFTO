#!/bin/bash

# Módulo de validação de dados
# Projeto Final - Automação Shell

# Exibir mensagem de erro
mensagem_erro() {
    dialog --title "ERRO DE VALIDAÇÃO" \
        --msgbox "$1" 8 60
}

# Validar campos obrigatórios
validar_campo() {
    local valor="$1"
    local campo="$2"

    if [[ -z "${valor//[[:space:]]/}" ]]; then
        mensagem_erro "O campo $campo é obrigatório!"
        return 1
    fi

    if [[ "$valor" == *";"* || "$valor" == *$'\n'* ]]; then
        mensagem_erro "O campo $campo contém caracteres inválidos!"
        return 1
    fi

    return 0
}

# Validar idade
validar_idade() {
    local idade="$1"

    if ! [[ "$idade" =~ ^[0-9]{1,3}$ ]]; then
        mensagem_erro "A idade deve conter apenas números!"
        return 1
    fi

    if (( 10#$idade < 1 || 10#$idade > 120 )); then
        mensagem_erro "Informe uma idade entre 1 e 120 anos!"
        return 1
    fi

    return 0
}

# Validar formato do e-mail
validar_email() {
    local email="$1"

    if ! [[ "$email" =~ ^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$ ]]; then
        mensagem_erro "Informe um endereço de e-mail válido!"
        return 1
    fi

    return 0
}

# Validar todos os dados do aluno
validar_aluno() {
    validar_campo "$1" "Nome" || return 1
    validar_campo "$2" "Idade" || return 1
    validar_idade "$2" || return 1
    validar_campo "$3" "Curso" || return 1
    validar_campo "$4" "Cidade" || return 1
    validar_campo "$5" "E-mail" || return 1
    validar_email "$5" || return 1

    return 0
}
