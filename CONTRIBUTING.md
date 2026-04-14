# Diretrizes de Contribuição - Projeto NADOFIT

Este documento estabelece os padrões técnicos e processos operacionais para a colaboração no sistema NADOFIT. O cumprimento destas diretrizes é obrigatório para garantir a integridade arquitetural, a qualidade do código e a consistência da experiência do usuário (UX).

---

## 1. Processo de Colaboração

### 1.1 Comunicação de Irregularidades (Bug Reporting)
Ao identificar uma desconformidade no sistema, o colaborador deverá abrir uma formalização de erro (Issue) contendo:
- Descrição objetiva do desvio de comportamento.
- Evidências técnicas ou documentais (Logs ou Capturas de Tela).
- Procedimento passo a passo para a reprodução do incidente.
- Especificações do ambiente de execução (Versão do navegador e sistema operacional).

### 1.2 Solicitação de Melhorias
Propostas de novas funcionalidades ou otimizações devem ser submetidas via sistema de Issues, utilizando o rótulo (tag) apropriado. Cada proposta será submetida a uma avaliação de viabilidade técnica e alinhamento estratégico com o projeto NADOFIT.

### 1.3 Submissão de Código (Pull Requests)
O fluxo de desenvolvimento deve seguir rigorosamente as etapas abaixo:
1. Realização de bifurcação (Fork) do repositório oficial.
2. Criação de uma ramificação de trabalho (Branch) específica para a tarefa.
3. Implementação das alterações observando os padrões técnicos descritos na Seção 2.
4. Submissão de um Pedido de Incorporação (Pull Request) com descrição detalhada das modificações e impacto esperado.

---

## 2. Padrões Técnicos e Normativas

### 2.1 Design System e Identidade Visual
A arquitetura visual do NADOFIT é baseada em uma interface de alta fidelidade com esquema de cores claro (Light Mode) permanente. 
- É expressamente proibida a utilização de cores fixas (hardcoded) diretamente nos widgets.
- Todas as referências cromáticas devem ser invocadas através da classe centralizadora `AppColors`.
- A responsividade deve ser validada utilizando a classe utilitária `Responsive` para garantir a integridade do layout em múltiplas resoluções.

### 2.2 Qualidade de Software (Code Quality)
- **Instruções de Estilo:** O código deve estar em conformidade com as "Effective Dart Style Guidelines".
- **Formatação Automática:** É obrigatória a execução do comando `flutter format` em todos os arquivos modificados antes da submissão.
- **Componentização:** Widgets e funções que possuam potencial de reutilização devem ser segregados na estrutura de pastas `/widgets` ou `/services`.
- **Animações:** Devem ser implementadas exclusivamente através do pacote `flutter_animate` para assegurar a padronização das transições visuais.

### 2.3 Documentação e Commits
- Mensagens de commit devem ser escritas de forma técnica e concisa, preferencialmente seguindo o padrão Conventional Commits.
- Comentários em código devem ser utilizados apenas para explicar lógicas complexas que não sejam autoexplicativas.

---

## 3. Configuração de Ambiente de Desenvolvimento

Para assegurar a paridade entre ambientes, os colaboradores devem observar os seguintes requisitos mínimos:
1. Flutter SDK na versão 3.6.0 ou superior, configurado no canal estável (stable).
2. Execução obrigatória do comando `flutter pub get` após qualquer alteração no arquivo de configurações de dependências.
3. Validação final realizada obrigatoriamente no target Web (`flutter run -d chrome`).

