# Stardew Valley — Sistema Especialista de Gerenciamento Agrícola e Tomada de Decisões

## Sobre o projeto

O projeto **Stardew Valley — Sistema Especialista de Gerenciamento Agrícola e Tomada de Decisões** consiste no desenvolvimento de um sistema especialista utilizando a linguagem de programação lógica Prolog, fundamentado nas mecânicas e sistemas de gerenciamento presentes no jogo Stardew Valley (versão 1.6).

A proposta é construir uma base de conhecimento composta por fatos e regras lógicas capazes de representar diferentes aspectos do jogo, permitindo que o sistema realize inferências, identifique relações entre elementos e forneça informações e recomendações que auxiliem o jogador na administração de sua fazenda.

O projeto foi desenvolvido como atividade acadêmica da disciplina de Matemática Computacional, aplicando conceitos de lógica, representação do conhecimento e inferência computacional.

## Objetivos

### Objetivo geral

Desenvolver um sistema especialista baseado em Prolog capaz de armazenar, relacionar e processar conhecimentos sobre as mecânicas de Stardew Valley, oferecendo informações e recomendações que auxiliem na tomada de decisões relacionadas ao gerenciamento da fazenda.

### Objetivos específicos

- Construir uma base de fatos representando os elementos e as mecânicas do jogo.
- Desenvolver regras lógicas para estabelecer relações entre os conhecimentos armazenados.
- Aplicar mecanismos de inferência para obter informações a partir dos fatos e regras.
- Analisar aspectos agrícolas e econômicos, incluindo custos, receitas e lucratividade.
- Desenvolver consultas capazes de fornecer recomendações e diagnósticos.
- Aplicar conceitos de programação lógica na resolução de problemas e na tomada de decisões.

## Tecnologias utilizadas

| Tecnologia | Aplicação |
|---|---|
| Prolog | Linguagem de programação lógica utilizada no desenvolvimento do sistema. |
| SWISH-Prolog | Ambiente de desenvolvimento e execução diretamente no navegador. |
| GitHub | Hospedagem, versionamento e compartilhamento do código-fonte. |

## Organização do sistema

O sistema está estruturado em cinco módulos principais, cada um responsável por representar uma área de conhecimento relacionada às mecânicas de Stardew Valley.

### Módulo 1 — Agricultura
Representação das atividades agrícolas, incluindo cultivos, sementes, estações, períodos de crescimento, colheitas, irrigação e características das plantações.

### Módulo 2 — Economia
Análise financeira das atividades da fazenda, considerando preços de compra e venda, custos de produção, receitas, lucros, rentabilidade e valorização de produtos processados.

### Módulo 3 — Pecuária
Representação da criação e do gerenciamento de animais, considerando alimentação, amizade, condições de criação, produção animal e qualidade dos produtos.

### Módulo 4 — Relacionamentos
Representação das relações entre o jogador e os habitantes de Stardew Valley, considerando preferências, presentes, pontos de amizade, eventos e progressão dos relacionamentos.

### Módulo 5 — Progressão e Exploração
Representação do desenvolvimento do jogador e de sua exploração pelo mundo do jogo, considerando habilidades, profissões, ferramentas, melhorias, fabricação, mineração, desbloqueios e progressão.

## Arquitetura e funcionamento do sistema especialista

O funcionamento do sistema é fundamentado em três elementos principais da programação lógica:

### 1. Base de fatos

Armazena informações conhecidas sobre os elementos e as mecânicas do jogo. Os fatos representam o conhecimento inicial utilizado pelo sistema para realizar suas operações.

### 2. Regras lógicas

Estabelecem relações entre os fatos e definem condições para a obtenção de novas informações. São responsáveis por permitir que o sistema realize cálculos, comparações, verificações e recomendações.

### 3. Inferência lógica

O mecanismo de inferência do Prolog utiliza os fatos e as regras disponíveis para responder às consultas realizadas pelo usuário, identificando relações e deduzindo resultados a partir da base de conhecimento.

Dessa forma, o sistema não se limita ao armazenamento de informações, mas utiliza a programação lógica para processar conhecimentos e auxiliar na tomada de decisões.

## Execução do projeto

O projeto utiliza o ambiente **SWISH-Prolog**, permitindo que o código seja executado diretamente pelo navegador, sem necessidade de instalação local do interpretador Prolog.

### Passo a passo

1. Acesse o [SWISH-Prolog](https://swish.swi-prolog.org/).
2. Baixe o arquivo `StardewVally.pl` disponibilizado neste repositório.
3. Abra o arquivo no ambiente SWISH-Prolog ou copie seu conteúdo para o editor.
4. Execute o programa.
5. Utilize o console de consultas para interagir com o sistema.

### Sistema de ajuda

Para conhecer as funcionalidades e consultas disponíveis, basta executar o comando:

```prolog
ajuda.
```

O sistema apresentará as consultas disponíveis e orientações sobre as informações que podem ser solicitadas, facilitando a utilização de suas funcionalidades.

## Estrutura do repositório

```text
stardew-valley-sistema-especialista/
│
├── README.md
│
└── StardewVally.pl
```

## Referências

- **Stardew Valley:** jogo utilizado como referência para a construção da base de conhecimento e representação de suas mecânicas.
- **Versão de referência:** Stardew Valley 1.6.
- **ConcernedApe:** desenvolvedor do jogo.
- **SWI-Prolog:** linguagem e ambiente utilizados para o desenvolvimento do sistema.

## Equipe de desenvolvimento

Projeto acadêmico desenvolvido por estudantes da Universidade Salvador (UNIFACS).

| Integrante | GitHub |
|---|---|
| Maria Clara Pereira Paulo Macedo | [@mariamacedo-stack](https://github.com/mariamacedo-stack) |
| Vinícius Neves da Costa Santos | [@ViniciusNevesSantos](https://github.com/ViniciusNevesSantos) |
| Manuela Bonfim Ribeiro | [@manubsribeiro07-debug](https://github.com/manubsribeiro07-debug) |
| Pedro Henrique Manzatto Neves | [@PHManzatto](https://github.com/PHManzatto) |
| Vinícius Takei de Andrade Cajahyba | [@Vinicius-Cajahyba](https://github.com/Vinicius-Cajahyba) |
| Rafael de Almeida Oliveira | [@apenasralfi](https://github.com/apenasralfi) |
| Henrique dos Santos Carvalho | [@HenXD24](https://github.com/HenXD24) |

## Informações acadêmicas

- **Instituição:** Universidade Salvador (UNIFACS).
- **Curso:** Ciência da Computação.
- **Disciplina:** Matemática Computacional.
- **Docentes:** Wellington Lacerda e Fábio Cerqueira.

---

Desenvolvido como projeto acadêmico para aplicação prática de conceitos de lógica, representação do conhecimento e programação lógica utilizando Prolog.
