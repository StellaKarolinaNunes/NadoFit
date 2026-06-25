<div align="center">

# NadoFit

### Plataforma digital para uma escola de natação moderna

<a href="https://github.com/StellaKarolinaNunes/NadoFit">
  <img src="./assets/imagens/hero.png" alt="Banner do projeto NadoFit" width="100%">
</a>

<br>

<img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">

<img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">

<img src="https://img.shields.io/badge/Web-Ready-4285F4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="Web Ready">

<img src="https://img.shields.io/badge/Status-Ativo-2EA44F?style=for-the-badge" alt="Status do projeto">

<br><br>

<p align="center">
  <a href="https://stellakarolinanunes.github.io/NadoFit/">
    <img src="https://img.shields.io/badge/▶%20Ver%20Demonstração%20Online-0EA5E9?style=for-the-badge&logo=googlechrome&logoColor=white" alt="Ver Demonstração Online">
  </a>
  <a href="https://github.com/StellaKarolinaNunes/NadoFit">
    <img src="https://img.shields.io/badge/⌘%20Explorar%20Código--Fonte-181717?style=for-the-badge&logo=github&logoColor=white" alt="Código-Fonte">
  </a>
</p>

</div>

---

## Sobre o projeto

O **NadoFit** é uma plataforma web desenvolvida em **Flutter Web** para representar digitalmente uma escola de natação moderna.

O projeto foi inspirado em conceitos visuais apresentados no curso **UI Design Avançado**, da Origamid. A proposta original foi reinterpretada para o universo da natação, criando uma experiência visual mais leve, organizada e voltada para saúde, desempenho e bem-estar.

A aplicação foi desenvolvida por **Stella Karolina Nunes**, com foco em experiência do usuário, responsividade, organização de código e apresentação profissional.

> Este projeto foi desenvolvido para fins educacionais e de portfólio, inspirado em conceitos apresentados no curso UI Design Avançado da Origamid.

---

## Objetivo

O NadoFit busca facilitar a jornada de pessoas interessadas em aulas de natação, permitindo que visitantes possam conhecer modalidades, visualizar planos, explorar conteúdos de saúde e iniciar uma matrícula de forma simples.

A plataforma foi pensada para transmitir clareza, energia, confiança e organização, características importantes para uma escola esportiva moderna.

---

## Funcionalidades

* **Matrícula Digital:** fluxo visual para novos alunos ou responsáveis iniciarem a matrícula.
* **Blog de Saúde:** conteúdos sobre natação, bem-estar, qualidade de vida e atividades físicas.
* **Planos e Modalidades:** apresentação organizada de opções para diferentes perfis de alunos.
* **Design Responsivo:** interface adaptada para desktop, tablet e celular.
* **Localização Integrada:** visualização da unidade por mapa.
* **Contato via WhatsApp:** comunicação rápida com a escola.
* **Animações Premium:** transições suaves para uma experiência mais moderna.
* **Página Institucional:** informações sobre a escola, proposta e experiência oferecida.
* **Interface Clean:** identidade visual inspirada em ambientes aquáticos, saúde e movimento.

---

## Tecnologias utilizadas

| Tecnologia      | Aplicação no projeto                |
| --------------- | ----------------------------------- |
| Flutter         | Desenvolvimento da aplicação web    |
| Dart            | Linguagem principal                 |
| Flutter Web     | Execução da aplicação no navegador  |
| Flutter Animate | Animações e transições visuais      |
| Flutter SVG     | Renderização de ícones vetoriais    |
| Google Fonts    | Tipografias utilizadas na interface |
| GitHub Pages    | Hospedagem da demonstração online   |

---

## Destaques técnicos

* Arquitetura organizada por páginas, widgets e serviços;
* Componentes reutilizáveis para header, footer e botões;
* Tema centralizado para padronização visual;
* Suporte responsivo para diferentes resoluções;
* Uso de SVGs e imagens otimizadas;
* Separação entre interface, conteúdo e serviços;
* Estrutura preparada para futuras integrações com backend;
* Organização voltada para manutenção e expansão do projeto.

---

## Preview

<div align="center">

<img width="48%" src="https://github.com/user-attachments/assets/ab7c4e39-2943-415c-985d-af9aaeadde93" alt="Tela inicial do NadoFit">

<img width="48%" src="./assets/imagens/image.png" alt="Interface inicial do NadoFit">

<img width="48%" src="./assets/imagens/image-1.png" alt="Seção de planos do NadoFit">

<img width="48%" src="./assets/imagens/image-2.png" alt="Página institucional do NadoFit">

<img width="48%" src="./assets/imagens/image-3.png" alt="Página de conteúdos do NadoFit">

<img width="48%" src="./assets/imagens/image-4.png" alt="Página de matrícula do NadoFit">

<img width="48%" src="./assets/imagens/image-6.png" alt="Versão responsiva do NadoFit">

<img width="48%" src="./assets/imagens/image-7.png" alt="Rodapé e contato do NadoFit">

</div>

---

## Estrutura do projeto

```bash
NadoFit/
├── assets/
│   ├── icon/
│   │   ├── logo.svg
│   │   ├── logo-icon.svg
│   │   ├── waves.svg
│   │   └── outros-icones.svg
│   │
│   └── imagens/
│       ├── hero.png
│       ├── bg-intro.jpg
│       ├── fundo.jpg
│       ├── local.jpeg
│       └── imagens-das-telas/
│
├── lib/
│   ├── main.dart
│   ├── theme.dart
│   │
│   ├── pages/
│   │   ├── home_page.dart
│   │   ├── about_page.dart
│   │   ├── blog_page.dart
│   │   ├── contato_page.dart
│   │   ├── matricule_page.dart
│   │   └── produtos_page.dart
│   │
│   ├── services/
│   │   ├── blog_service.dart
│   │   └── product_service.dart
│   │
│   └── widgets/
│       ├── header.dart
│       ├── footer.dart
│       ├── intro_section.dart
│       ├── splash_screen.dart
│       └── whatsapp_button.dart
│
├── test/
│   └── widget_test.dart
│
├── web/
│   ├── index.html
│   ├── manifest.json
│   └── icons/
│
├── pubspec.yaml
├── analysis_options.yaml
├── README.md
└── LICENSE
```

> A pasta `build/` não aparece na estrutura porque ela é gerada automaticamente pelo Flutter e não deve ser versionada no Git.

---

## Como executar o projeto

### Pré-requisitos

Antes de iniciar, é necessário ter instalado:

* Flutter SDK versão `3.6.0` ou superior;
* Git;
* Google Chrome ou Microsoft Edge;
* VS Code ou Android Studio;
* Extensões Flutter e Dart instaladas no editor.

### 1. Clone o repositório

```bash
git clone https://github.com/StellaKarolinaNunes/NadoFit.git
```

### 2. Acesse a pasta do projeto

```bash
cd NadoFit
```

### 3. Verifique a instalação do Flutter

```bash
flutter doctor
```

### 4. Instale as dependências

```bash
flutter pub get
```

### 5. Execute a aplicação no navegador

```bash
flutter run -d chrome
```

---

## Roadmap

### Concluído

* [x] Interface principal do site;
* [x] Página inicial;
* [x] Página institucional;
* [x] Página de planos e modalidades;
* [x] Página de matrícula;
* [x] Área visual de blog;
* [x] Botão de contato via WhatsApp;
* [x] Layout responsivo;
* [x] Componentes reutilizáveis;
* [x] Publicação no GitHub Pages.

### Em desenvolvimento

* [ ] Persistência de dados de matrícula;
* [ ] Integração com Firebase Firestore;
* [ ] Envio automático de e-mail de confirmação;
* [ ] Blog conectado a API ou Headless CMS;
* [ ] Otimização de imagens e assets;
* [ ] Melhorias de acessibilidade;
* [ ] Melhorias de performance para carregamento web.

### Próximos passos

* [ ] Portal do aluno;
* [ ] Sistema de login;
* [ ] Painel de evolução do aluno;
* [ ] Integração com pagamentos;
* [ ] Chatbot para dúvidas frequentes;
* [ ] Área administrativa para gestão de matrículas;
* [ ] Dashboard para acompanhamento de alunos.

---

## Contribuição

Contribuições são bem-vindas.

```bash
# Faça um fork do projeto

# Crie uma branch para sua funcionalidade
git checkout -b feature/nova-funcionalidade

# Faça suas alterações
git add .

# Crie um commit descritivo
git commit -m "feat: adiciona nova funcionalidade"

# Envie sua branch
git push origin feature/nova-funcionalidade
```

Depois, abra um Pull Request explicando as alterações realizadas.

### Diretrizes

* Mantenha o código organizado e legível;
* Utilize nomes claros para variáveis, funções e componentes;
* Teste as funcionalidades antes de enviar alterações;
* Atualize a documentação quando necessário;
* Siga a estrutura já utilizada no projeto;
* Evite adicionar arquivos gerados automaticamente ao repositório.

---

## Licença

Este projeto está licenciado sob a Licença MIT.

```text
MIT License

Você pode usar, modificar e distribuir este projeto,
desde que mantenha os créditos e a referência ao repositório original.
```

---

## Créditos

* **Desenvolvimento:** [Stella Karolina Nunes](https://github.com/StellaKarolinaNunes)
* **Framework:** [Flutter](https://flutter.dev/)
* **Linguagem:** [Dart](https://dart.dev/)
* **Animações:** [Flutter Animate](https://pub.dev/packages/flutter_animate)
* **Ícones SVG:** [Flutter SVG](https://pub.dev/packages/flutter_svg)
* **Tipografia:** [Google Fonts](https://fonts.google.com/)
* **Referência de Design:** [Origamid](https://www.origamid.com/)
* **Curso de Referência:** UI Design Avançado, criado por André Rafael
