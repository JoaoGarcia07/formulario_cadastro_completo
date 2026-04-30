import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import '../validators/form_validators.dart';

class CadastroScreen extends StatefulWidget {
  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {

  final _formKey = GlobalKey<FormState>();

  final _nomeController = TextEditingController();
  final _emailController = TextEditingController();
  final _cpfController = TextEditingController();
  final _telefoneController = TextEditingController();
  final _dataController = TextEditingController();
  final _senhaController = TextEditingController();
  final _confirmarSenhaController = TextEditingController();

  final _nomeFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _cpfFocus = FocusNode();
  final _telefoneFocus = FocusNode();
  final _dataFocus = FocusNode();
  final _senhaFocus = FocusNode();
  final _confirmarSenhaFocus = FocusNode();

  bool _aceitouTermos = false;
  bool _enviando = false;
  bool _emailExiste = false;
  bool _verificandoEmail = false;

  final cpfMask = MaskTextInputFormatter(mask: '###.###.###-##');
  final telefoneMask = MaskTextInputFormatter(mask: '(##) #####-####');

  final emailsFake = [
    'admin@email.com',
    'teste@email.com'
  ];

  Future<void> verificarEmail(String email) async {
    setState(() => _verificandoEmail = true);

    await Future.delayed(const Duration(seconds: 2));

    _emailExiste = emailsFake.contains(email);

    setState(() => _verificandoEmail = false);
  }

  void enviarFormulario() async {

    if (!_formKey.currentState!.validate() || !_aceitouTermos) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text('Corrija os erros antes de enviar'),
        ),
      );

      return;
    }

    setState(() => _enviando = true);

    await Future.delayed(const Duration(seconds: 2));

    setState(() => _enviando = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Colors.green,
        content: Text('Cadastro realizado com sucesso'),
      ),
    );

    mostrarDialogConfirmacao();
  }

  void mostrarDialogConfirmacao() {

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Confirmar cadastro'),
        content: Text(
          'Nome: ${_nomeController.text}\nEmail: ${_emailController.text}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Editar'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              _formKey.currentState!.reset();
            },
            child: const Text('Confirmar'),
          )
        ],
      ),
    );
  }

  @override
  void dispose() {

    _nomeController.dispose();
    _emailController.dispose();
    _cpfController.dispose();
    _telefoneController.dispose();
    _dataController.dispose();
    _senhaController.dispose();
    _confirmarSenhaController.dispose();

    _nomeFocus.dispose();
    _emailFocus.dispose();
    _cpfFocus.dispose();
    _telefoneFocus.dispose();
    _dataFocus.dispose();
    _senhaFocus.dispose();
    _confirmarSenhaFocus.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro de Usuário'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Form(
          key: _formKey,

          child: Column(
            children: [

              campoNome(),
              const SizedBox(height: 16),

              campoEmail(),
              const SizedBox(height: 16),

              campoCPF(),
              const SizedBox(height: 16),

              campoTelefone(),
              const SizedBox(height: 16),

              campoData(),
              const SizedBox(height: 16),

              campoSenha(),
              const SizedBox(height: 16),

              campoConfirmarSenha(),
              const SizedBox(height: 20),

              termosCheckbox(),

              const SizedBox(height: 24),

              botaoEnviar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget campoNome() {
    return TextFormField(
      controller: _nomeController,
      focusNode: _nomeFocus,
      textInputAction: TextInputAction.next,
      validator: FormValidators.nome,
      onFieldSubmitted: (_) =>
          FocusScope.of(context).requestFocus(_emailFocus),
      decoration: const InputDecoration(
        labelText: 'Nome completo',
        prefixIcon: Icon(Icons.person),
      ),
    );
  }

  Widget campoEmail() {
    return TextFormField(
      controller: _emailController,
      focusNode: _emailFocus,
      validator: (value) {
        final erro = FormValidators.email(value);
        if (erro != null) return erro;
        if (_emailExiste) return 'Email já cadastrado';
        return null;
      },
      onChanged: verificarEmail,
      decoration: InputDecoration(
        labelText: 'Email',
        prefixIcon: const Icon(Icons.email),
        suffixIcon: _verificandoEmail
            ? const Padding(
                padding: EdgeInsets.all(10),
                child: CircularProgressIndicator(),
              )
            : null,
      ),
    );
  }

  Widget campoCPF() {
    return TextFormField(
      controller: _cpfController,
      focusNode: _cpfFocus,
      inputFormatters: [cpfMask],
      validator: FormValidators.cpf,
      decoration: const InputDecoration(
        labelText: 'CPF',
        prefixIcon: Icon(Icons.badge),
      ),
    );
  }

  Widget campoTelefone() {
    return TextFormField(
      controller: _telefoneController,
      focusNode: _telefoneFocus,
      inputFormatters: [telefoneMask],
      validator: FormValidators.telefone,
      decoration: const InputDecoration(
        labelText: 'Telefone',
        prefixIcon: Icon(Icons.phone),
      ),
    );
  }

  Widget campoData() {
    return TextFormField(
      controller: _dataController,
      focusNode: _dataFocus,
      validator: FormValidators.dataNascimento,
      decoration: const InputDecoration(
        labelText: 'Data de nascimento',
        prefixIcon: Icon(Icons.calendar_today),
      ),
    );
  }

  Widget campoSenha() {
    return TextFormField(
      controller: _senhaController,
      focusNode: _senhaFocus,
      obscureText: true,
      validator: FormValidators.senha,
      decoration: const InputDecoration(
        labelText: 'Senha',
        prefixIcon: Icon(Icons.lock),
      ),
    );
  }

  Widget campoConfirmarSenha() {
    return TextFormField(
      controller: _confirmarSenhaController,
      focusNode: _confirmarSenhaFocus,
      obscureText: true,
      validator: (value) =>
          FormValidators.confirmarSenha(value, _senhaController.text),
      decoration: const InputDecoration(
        labelText: 'Confirmar senha',
        prefixIcon: Icon(Icons.lock_outline),
      ),
    );
  }

  Widget termosCheckbox() {
    return CheckboxListTile(
      value: _aceitouTermos,
      onChanged: (value) {
        setState(() => _aceitouTermos = value!);
      },
      title: const Text('Aceito os termos de uso'),
    );
  }

  Widget botaoEnviar() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: FilledButton(
        onPressed: _enviando ? null : enviarFormulario,
        child: _enviando
            ? const CircularProgressIndicator()
            : const Text('Cadastrar'),
      ),
    );
  }
}