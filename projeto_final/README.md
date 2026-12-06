# 🎓 Sistema de Gerenciamento Acadêmico

![Bash](https://img.shields.io/badge/Shell-Bash-green)
![Linux](https://img.shields.io/badge/OS-Linux-orange)
![DIALOG](https://img.shields.io/badge/Interface-DIALOG-blue)
![Versão](https://img.shields.io/badge/Versão-1.0-brightgreen)

## 📚 Identificação acadêmica

- **Instituição:** Instituto Federal do Tocantins (IFTO)
- **Curso:** Sistemas para Internet
- **Disciplina:** Automação Shell
- **Desenvolvedor:** Thales Marques Rodrigues
- **Ano:** 2026
- **Versão:** 1.0

## 📖 Sobre o projeto

O Sistema de Gerenciamento Acadêmico é um mini sistema
desenvolvido em Shell Script utilizando a ferramenta
DIALOG para criação de interfaces interativas no
terminal Linux.

O projeto foi desenvolvido como atividade final da
disciplina de Automação Shell, aplicando conhecimentos
de programação, automação, validação de dados,
manipulação de arquivos e geração de relatórios.

## 🎯 Objetivos

- Criar interfaces interativas utilizando DIALOG.
- Desenvolver menus e formulários.
- Coletar e validar informações dos usuários.
- Armazenar registros em arquivos de texto.
- Consultar e gerenciar dados cadastrados.
- Gerar relatórios e estatísticas.
- Realizar cópias de segurança.
- Aplicar organização modular de código.

## 🚀 Funcionalidades

| Opção | Funcionalidade |
|---|---|
| 1 | Cadastrar aluno |
| 2 | Listar alunos |
| 3 | Pesquisar aluno |
| 4 | Atualizar cadastro |
| 5 | Excluir aluno |
| 6 | Gerar relatório |
| 7 | Exibir estatísticas |
| 8 | Gerenciar backups |
| 9 | Sobre o sistema |
| 0 | Sair do sistema |

## 🛠️ Tecnologias utilizadas

- Linux Ubuntu
- Bash
- Shell Script
- DIALOG
- AWK
- SED
- Coreutils
- Arquivos TXT
- Markdown

## 📂 Estrutura do projeto

```text
projeto_final/
├── sistema.sh
├── README.md
├── modulos/
│   ├── cadastro.sh
│   ├── validacao.sh
│   ├── consulta.sh
│   ├── relatorios.sh
│   └── backup.sh
├── dados/
│   └── alunos.txt
├── relatorios/
│   └── relatorio_alunos.txt
└── backups/
    └── alunos_backup_*.txt
```

## 🧩 Organização dos módulos

| Arquivo | Responsabilidade |
|---|---|
| sistema.sh | Menu principal e integração |
| cadastro.sh | Cadastro de alunos |
| validacao.sh | Validação das informações |
| consulta.sh | Consulta, edição e exclusão |
| relatorios.sh | Relatórios e estatísticas |
| backup.sh | Cópias de segurança |

## ⚙️ Instalação

### 1. Atualizar os pacotes

```bash
sudo apt update
```

### 2. Instalar as dependências

```bash
sudo apt install dialog gawk -y
```

### 3. Acessar o diretório do projeto

```bash
cd projeto_final
```

### 4. Conceder permissão de execução

```bash
chmod +x sistema.sh
```

### 5. Executar o sistema

```bash
./sistema.sh
```

## 💾 Armazenamento de dados

O sistema utiliza um arquivo de texto como banco
de dados, com campos separados por ponto e vírgula.

Arquivo:

```text
dados/alunos.txt
```

Estrutura:

```text
ID;Nome;Idade;Curso;Cidade;Email
```

Exemplo fictício:

```text
1;Joao;22;Sistemas para Internet;Palmas;joao@example.com
```

## 🔐 Validação de dados

O sistema possui mecanismos de validação para:

- Campos obrigatórios.
- Idades numéricas.
- Idades entre 1 e 120 anos.
- Formato de e-mail.
- Bloqueio de e-mails duplicados.
- Caracteres incompatíveis com o arquivo de dados.
- Identificadores numéricos nas operações de edição
  e exclusão.

## 📊 Relatórios e estatísticas

O sistema permite gerar relatórios contendo:

- Data e horário de geração.
- Total de alunos cadastrados.
- Informações individuais dos alunos.
- Identificação acadêmica do projeto.

Também apresenta estatísticas:

- Média de idade.
- Menor idade.
- Maior idade.
- Quantidade de alunos por curso.
- Quantidade de alunos por cidade.

O relatório é armazenado em:

```text
relatorios/relatorio_alunos.txt
```

## 📦 Backup

O módulo de backup permite criar e listar cópias
de segurança dos registros cadastrados.

Os arquivos são identificados pela data e horário
da operação e armazenados no diretório:

```text
backups/
```

## 🔄 Arquitetura do sistema

```mermaid
flowchart TD
    A[Usuario] --> B[Menu principal DIALOG]
    B --> C[Cadastro]
    B --> D[Consulta e gerenciamento]
    B --> E[Relatorios e estatisticas]
    B --> F[Backup]
    C --> G[Validacao]
    D --> G
    G --> H[Arquivo alunos.txt]
    D --> H
    H --> E
    H --> F
    E --> I[Relatorio TXT]
    F --> J[Arquivos de backup]
```

## 🧪 Testes funcionais

Testes realizados em 05/12/2026 no Ubuntu.

| Teste | Resultado |
|---|---|
| Menu principal | Aprovado |
| Cadastro de aluno | Aprovado |
| Listagem de alunos | Aprovado |
| Pesquisa por nome | Aprovado |
| Atualização de cadastro | Aprovado |
| Exclusão de cadastro | Aprovado |
| Gravação em arquivo TXT | Aprovado |
| Geração de relatório | Aprovado |
| Estatísticas com um registro | Aprovado |
| Criação de backup | Aprovado |
| Listagem de backups | Aprovado |
| Validação de idade inválida | Aprovado |
| Validação de e-mail inválido | Aprovado |
| Validação de e-mail duplicado | Aprovado |
| Validação de campo obrigatório | Aprovado |
| Encerramento do sistema | Aprovado |

## 📋 Requisitos da atividade

- [x] Interface completa com menu principal.
- [x] Coleta de dados do usuário.
- [x] Validação das informações.
- [x] Gravação em arquivo texto.
- [x] Consulta e listagem de registros.
- [x] Geração de relatório simples.
- [x] Organização clara e funcional do código.

## 🔮 Melhorias futuras

- Implementação de autenticação.
- Restauração automática de backups.
- Exportação de relatórios em PDF e CSV.
- Integração com banco de dados SQLite.
- Controle de acesso por usuário.
- Padronização de espaços e nomes dos registros.
- Controle de operações simultâneas.

## 📝 Conclusão

O desenvolvimento deste projeto possibilitou aplicar
na prática os conhecimentos adquiridos na disciplina
de Automação Shell.

A utilização do Bash em conjunto com o DIALOG
permitiu desenvolver um sistema interativo, modular
e funcional, capaz de coletar, validar, armazenar
e gerenciar informações acadêmicas.

O projeto atende aos requisitos propostos na
atividade final e apresenta funcionalidades
complementares de gerenciamento, estatísticas
e segurança por meio de backups locais.

## 👨‍💻 Desenvolvedor

**Thales Marques Rodrigues**

Acadêmico de Sistemas para Internet — IFTO.

GitHub: https://github.com/Thales-uft2022-2

---

Projeto acadêmico desenvolvido para a disciplina
de Automação Shell — IFTO — 2026.
