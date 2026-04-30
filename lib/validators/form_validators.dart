class FormValidators {
  static String? nome(String? value) {
    if (value == null || value.trim().length < 3) {
      return 'Nome deve ter pelo menos 3 caracteres';
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null ||
        !value.contains('@') ||
        !value.contains('.')) {
      return 'Email inválido';
    }
    return null;
  }

  static String? cpf(String? value) {
    if (value == null || value.replaceAll(RegExp(r'\D'), '').length != 11) {
      return 'CPF inválido';
    }
    return null;
  }

  static String? telefone(String? value) {
    if (value == null || value.length < 14) {
      return 'Telefone inválido';
    }
    return null;
  }

  static String? dataNascimento(String? value) {
    if (value == null || value.length != 10) {
      return 'Data inválida';
    }
    return null;
  }

  static String? senha(String? value) {
    if (value == null || value.length < 6) {
      return 'Senha deve ter mínimo 6 caracteres';
    }
    return null;
  }

  static String? confirmarSenha(String? value, String senha) {
    if (value != senha) {
      return 'Senhas não coincidem';
    }
    return null;
  }
}