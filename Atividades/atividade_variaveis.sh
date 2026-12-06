
#!/bin/bash

# Atividade Avaliativa - Variáveis de Ambiente
# Objetivo: utilizar variáveis do sistema e variáveis personalizadas.

# Exibe três variáveis de ambiente reais do sistema
echo "======================================"
echo "     VARIAVEIS DE AMBIENTE DO SISTEMA"
echo "======================================"

echo "HOME: $HOME"
echo "USER: $USER"
echo "PATH: $PATH"

# Variáveis locais existem apenas no shell atual.
# Variáveis exportadas ficam disponíveis também para os processos
# filhos iniciados pelo script.

# Cria duas variáveis personalizadas e exporta seus valores
export DIRETORIO="$HOME/atividades-shell/relatorios"
export ARQUIVO="relatorio_execucao.txt"

# Cria o diretório caso ele ainda não exista
mkdir -p "$DIRETORIO"

# Define o caminho completo do arquivo de saída
CAMINHO="$DIRETORIO/$ARQUIVO"

# Gera o relatório com informações da execução
{
    echo "======================================"
    echo "       RELATORIO DE EXECUCAO"
    echo "======================================"
    echo "Usuario: $USER"
    echo "Diretorio pessoal: $HOME"
    echo "Caminho do sistema: $PATH"
    echo "Diretorio de saida: $DIRETORIO"
    echo "Nome do arquivo: $ARQUIVO"
    echo "Data e hora: $(date '+%d/%m/%Y %H:%M:%S')"
    echo "Script executado: $0"
    echo "Status: Execucao concluida com sucesso!"
    echo "======================================"
} > "$CAMINHO"

# Exibe a confirmação no terminal
echo ""
echo "Relatorio gerado com sucesso!"
echo "Local: $CAMINHO"
