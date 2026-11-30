# 🐾 PetVibe

Aplicativo **mobile** desenvolvido em **Flutter** para centralizar o acompanhamento clínico, o histórico de consultas/sintomas e os exames de pets de forma prática, visual e organizada.

---

## ✨ Funcionalidades e Fluxos

* **Listagem e Resumo (`Meus Pets`):**
  * Painel superior com contadores de pets exibidos, exames e registros no histórico.
  * Filtros rápidos por espécie (*Todos*, *Cachorro*, *Gato*, *Outro*) com contagem dinâmica.
  * Cards interativos com animação ao pressionar, foto circular com transição `Hero`, badges de espécie/sexo e atalho de **registro rápido** (`⚡`) via *bottom sheet* para adicionar notas sem sair da tela principal.
* **Cadastro de Pet (`Cadastrar Pet`):**
  * Campos para nome, espécie, raça, sexo (*Macho*, *Fêmea*, *Não informado*), idade, peso e observação/sintoma inicial.
  * Fluxo de anexar/remover foto do dispositivo com feedback visual.
  * Confirmação ao tentar descartar um cadastro em andamento e limpeza automática dos campos após salvar.
* **Prontuário Clínico (`PetDetailView`):**
  * Cabeçalho com avatar em transição `Hero`, dados completos do pet e resumo de exames e registros.
  * Registro contínuo de consultas, sintomas e observações com data.
  * Listagem e busca de exames anexados com estados animados e edição dos dados do pet.

---

## 🎨 Identidade Visual

* Construído com foco na experiência **mobile** e identidade visual própria do **PetVibe** baseada em tons de **roxo e lilás**, cartões claros, bordas suaves, elevação sutil e transições nativas do Flutter (`Hero`, `AnimatedContainer`, `AnimatedSwitcher` e `AnimatedScale`).

---

## 🗂️ Estrutura do Projeto

```text
lib/
├── main.dart
├── models/
│   └── pet.dart
├── scenes/
│   ├── home/
│   │   ├── home_view.dart
│   │   └── home_view_model.dart
│   ├── new_pet/
│   │   ├── new_pet_view.dart
│   │   └── new_pet_view_model.dart
│   └── pet_detail/
│       └── pet_detail_view.dart
└── shared/
    └── pet_mock_data.dart


🚀 Como Executar
Certifique-se de ter o Flutter SDK instalado e configurado na sua máquina.

Na raiz do projeto, instale as dependências:

Bash
flutter pub get
Execute em um emulador ou dispositivo mobile conectado:

Bash
flutter run
