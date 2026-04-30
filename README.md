Formulário de Cadastro Completo — Flutter

Instituição: Faculdade Senac Joinville
Curso: Análise e Desenvolvimento de Sistemas — 5ª Fase
Unidade Curricular: Desenvolvimento para Dispositivos Móveis
Atividade: Prática Aula 10 — Formulário de Cadastro Completo
Aluno: João Vitor Prestes Garcia

Descrição do Projeto

Este projeto consiste no desenvolvimento de um aplicativo Flutter contendo um formulário completo de cadastro de usuário, com validações síncronas e assíncronas, gerenciamento de foco entre campos, feedback visual ao usuário e simulação de envio de dados.

O objetivo principal foi aplicar conceitos de formulários com validação robusta, navegação inteligente entre campos e boas práticas de experiência do usuário (UX) em aplicações móveis.

Funcionalidades Implementadas

O formulário possui os seguintes campos obrigatórios:

Nome completo (mínimo 3 caracteres)
Email com validação de formato
CPF com validação de quantidade de dígitos
Telefone com máscara automática
Data de nascimento no formato DD/MM/AAAA
Senha com mínimo de 6 caracteres
Confirmação de senha com verificação de igualdade
Checkbox obrigatório de aceite dos termos de uso

Todos os campos são validados simultaneamente ao enviar o formulário utilizando Form e GlobalKey<FormState>.

Recursos Técnicos Utilizados

O projeto implementa:

Form com GlobalKey<FormState>
TextFormField com validadores customizados
FocusNode para navegação automática entre campos
SnackBar para feedback de erro e sucesso
Loading state com CircularProgressIndicator
Simulação de envio com Future.delayed
Máscara de entrada para CPF e telefone
Validação assíncrona de email simulado
Dialog de confirmação com resumo dos dados cadastrados
Layout com SingleChildScrollView para evitar sobreposição pelo teclado
Estrutura modular com separação de validadores reutilizáveis
Validação Assíncrona de Email (Bônus)

Foi implementada verificação simulada de email já existente utilizando Future.delayed e lista mock de emails previamente cadastrados. Durante a verificação é exibido indicador visual de carregamento no campo.

Máscara de Entrada (Bônus)

Aplicadas máscaras automáticas utilizando mask_text_input_formatter:

CPF: XXX.XXX.XXX-XX
Telefone: (XX) XXXXX-XXXX
Dialog de Confirmação (Bônus)

Após cadastro válido é exibido AlertDialog contendo resumo dos dados informados, com opções:

Editar
Confirmar cadastro
Estrutura do Projeto
lib/
 ├── main.dart
 ├── screens/
 │    └── cadastro_screen.dart
 └── validators/
      └── form_validators.dart
Execução do Projeto

No terminal, dentro da pasta do projeto:

flutter pub get
flutter run