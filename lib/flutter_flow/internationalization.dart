import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['pt', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? ptText = '',
    String? enText = '',
  }) =>
      [ptText, enText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // Home
  {
    'qxde4it6': {
      'pt': 'Procurar Serviço',
      'en': 'Search for Service',
    },
    'jgcag9k7': {
      'pt': 'PRECISO AGORA',
      'en': 'I NEED IT NOW',
    },
    'exxkco1y': {
      'pt': 'Profissional em minutos',
      'en': 'Professional in minutes.',
    },
    '9ij5ivhs': {
      'pt': 'Categorias',
      'en': 'Categories',
    },
    'm82gy605': {
      'pt': 'Eletricista',
      'en': 'Electrician',
    },
    'fshfo5s2': {
      'pt': 'Encanador',
      'en': 'Plumber',
    },
    '4uazzbza': {
      'pt': 'Barbeiro',
      'en': 'Barber',
    },
    '1zykxxq7': {
      'pt': 'Perto de você',
      'en': 'Near you',
    },
    '31sufacz': {
      'pt': '48',
      'en': '48',
    },
  },
  // SearchResults
  {
    '9zpelawc': {
      'pt': 'Buscar',
      'en': 'Search',
    },
    'ri9w3z0z': {
      'pt': 'Procurar serviço',
      'en': 'Search for service',
    },
    '1kzdq8mk': {
      'pt': 'Option 1',
      'en': 'Option 1',
    },
  },
  // ProfessionalProfile
  {
    't9m2psjd': {
      'pt': 'JS',
      'en': 'JS',
    },
    'lcurx6lv': {
      'pt': '4.9 • 48 avaliações',
      'en': '4.9 • 48 reviews',
    },
    '0fnqf1y0': {
      'pt': 'Online agora',
      'en': 'Online now',
    },
    'ovzciefj': {
      'pt': '1.2 km de você',
      'en': '1.2 km from you',
    },
    '935b3cy1': {
      'pt': 'Serviço Flexivel',
      'en': 'Flexible Service',
    },
    'ulbppm9m': {
      'pt': 'Manhã',
      'en': 'Morning',
    },
    '14a1gkhd': {
      'pt': 'Tarde',
      'en': 'Afternoon',
    },
    'kh5oazpn': {
      'pt': 'Noite',
      'en': 'Night',
    },
    '5s1lh5wx': {
      'pt': 'Serviços',
      'en': 'Services',
    },
  },
  // MyOrders
  {
    'eb2zpl3c': {
      'pt': 'Meus Pedidos',
      'en': 'My Orders',
    },
    'o8jgb5sh': {
      'pt': 'Em andamento',
      'en': 'In progress',
    },
    '5587zwe0': {
      'pt': 'Historico',
      'en': 'History',
    },
    'lawxd26n': {
      'pt': '',
      'en': '',
    },
  },
  // UserProfile
  {
    'gp2ba0ql': {
      'pt': 'MS',
      'en': 'MS',
    },
  },
  // BookStep3
  {
    'aawgn5n5': {
      'pt': 'Agendar Serviço',
      'en': 'Schedule Service',
    },
    '3s6mjmlj': {
      'pt': 'Selecione a data:',
      'en': 'Select the date:',
    },
    'aiteztwy': {
      'pt': 'Horários Disponíveis',
      'en': 'Available Times',
    },
    '7agnc9dv': {
      'pt': 'Services',
      'en': 'Services',
    },
    'z30jomlw': {
      'pt': 'Total',
      'en': 'Total',
    },
    'yjtkgcn6': {
      'pt': 'Subtotal',
      'en': 'Subtotal',
    },
    'qzsmd4ef': {
      'pt': 'Taxa de serviço',
      'en': 'Service fee',
    },
    'xhoh7mhg': {
      'pt': 'R\$ 2,50',
      'en': 'R\$ 2.50',
    },
    'h7rh3qxa': {
      'pt': 'Total',
      'en': 'Total',
    },
  },
  // EditarPerfil
  {
    '09v7ixxo': {
      'pt': 'Editar Perfil',
      'en': 'Edit Profile',
    },
    '8gqmmxr0': {
      'pt': 'MS',
      'en': 'MS',
    },
    'r6x2tva1': {
      'pt': 'Alterar foto de perfil',
      'en': 'Change profile picture',
    },
    'wm0qi360': {
      'pt': 'Nome Completo',
      'en': 'Full Name',
    },
    'xrggk4ih': {
      'pt': 'Número de Telefone',
      'en': 'Phone number',
    },
  },
  // Login
  {
    'opev2usk': {
      'pt': 'Conecte. Contrate. Resolva',
      'en': 'Connect. Hire. Solve.',
    },
    '5rukaeoi': {
      'pt': 'Acesse sua conta para continuar',
      'en': 'Log in to your account to continue.',
    },
    'gf5l60vi': {
      'pt': 'E-mail',
      'en': 'E-mail',
    },
    '0t57g9xn': {
      'pt': 'email@mail.com',
      'en': 'email@mail.com',
    },
    'ctk4brr0': {
      'pt': 'Senha',
      'en': 'Password',
    },
    '806mesjq': {
      'pt': '********************',
      'en': '********************',
    },
    '126ms3de': {
      'pt': 'Insira seu email',
      'en': 'Enter your email.',
    },
    '2d623gsl': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    '3viit8hw': {
      'pt': 'Insira sua senha',
      'en': 'Enter your password.',
    },
    '1ar00rc3': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'uf4nwxkq': {
      'pt': 'ou entre com',
      'en': 'or enter with',
    },
    'c7vookxl': {
      'pt': 'Google',
      'en': 'Google',
    },
    'qzj7w3vr': {
      'pt': 'Não tem uma conta?',
      'en': 'Don\'t have an account?',
    },
  },
  // Registro
  {
    '1an7oakp': {
      'pt': 'Comece agora',
      'en': 'Start now',
    },
    '40v1vspx': {
      'pt':
          'Crie sua conta em segundos para acessar os melhores profissionais.',
      'en': 'Create your account in seconds to access the best professionals.',
    },
    '7k95nf0m': {
      'pt': 'Email',
      'en': 'E-mail',
    },
    'yfjna634': {
      'pt': 'Confirmar Senha',
      'en': 'Confirm Password',
    },
    'i85z2apc': {
      'pt': 'Confirmar Senha',
      'en': 'Confirm Password',
    },
    'sx3fwpjk': {
      'pt':
          'Ao criar uma conta, você aceita nossos Termos de Uso e Política de Privacidade.',
      'en':
          'By creating an account, you accept our Terms of Use and Privacy Policy.',
    },
    'nhqhd37b': {
      'pt': 'ou cadastre-se com',
      'en': 'or register with',
    },
    '1ohw0ipw': {
      'pt': 'Google',
      'en': 'Google',
    },
    's1l4d2sj': {
      'pt': 'Já tem uma conta?',
      'en': 'Do you already have an account?',
    },
    '9fhlurxx': {
      'pt': 'Entrar',
      'en': 'To enter',
    },
  },
  // Step1User
  {
    'oezupuwh': {
      'pt': 'Conte mais sobre você',
      'en': 'Tell me more about yourself.',
    },
    'hwuc4gge': {
      'pt': 'Precisamos desses dados para personalizar sua experiência',
      'en': 'We need this data to personalize your experience.',
    },
    'kgk11rbz': {
      'pt': 'Nome Completo',
      'en': 'Full Name',
    },
    'oa1cqg50': {
      'pt': 'Celular',
      'en': 'Cell phone',
    },
  },
  // OnboardingLocalizaO
  {
    'evqt4l6v': {
      'pt': 'Onde você está?',
      'en': 'Where are you?',
    },
    'ceyxb6ue': {
      'pt': 'Isso nos ajuda a encontrar as melhores opções perto de você',
      'en': 'This helps us find the best options near you.',
    },
    '9a6kckpp': {
      'pt': 'Usar minha localização atual',
      'en': 'Use my current location',
    },
    'pst90cce': {
      'pt': 'Você poderá alterar isso a qualquer momento nas configurações.',
      'en': 'You can change this at any time in the settings.',
    },
  },
  // OnboardingFoto
  {
    'bbillfl9': {
      'pt': 'Adicione uma foto',
      'en': 'Add a photo',
    },
    'mca0tfgu': {
      'pt': 'Uma foto ajuda a identificar você nos pedidos',
      'en': 'A photo helps identify you in orders.',
    },
  },
  // OnboardingConcluDo
  {
    '7eb2bt9a': {
      'pt': 'Tudo pronto!',
      'en': 'All set!',
    },
    '61fn66wy': {
      'pt':
          'Sua conta foi configurada com sucesso. Agora você já pode aproveitar tudo o que preparamos para você.',
      'en':
          'Your account has been successfully set up. Now you can enjoy everything we\'ve prepared for you.',
    },
  },
  // BemVindo
  {
    '9av84hw6': {
      'pt': 'Bem-vindo ao Leblon',
      'en': 'Welcome to Leblon',
    },
    '5x065dn4': {
      'pt': 'Encontre os melhores profissionais da região na palma da sua mão.',
      'en':
          'Find the best professionals in the region right in the palm of your hand.',
    },
    'd1rnk6dp': {
      'pt': 'ou',
      'en': 'or',
    },
    'ldoxu60d': {
      'pt': 'Google',
      'en': 'Google',
    },
    'ortkfawg': {
      'pt': 'Ao continuar, você concorda com nossos',
      'en': 'By continuing, you agree to our',
    },
    'x30162yq': {
      'pt': 'Termos',
      'en': 'Terms',
    },
  },
  // ChatConversaProfissional
  {
    'kdxd5tu0': {
      'pt': 'Deixe sua Avaliação ',
      'en': 'Leave your review.',
    },
    'fwqf4cvm': {
      'pt': 'Comentário (Opcional)',
      'en': 'Comment (Optional)',
    },
    '1gh3kfqx': {
      'pt': 'Descreva como foi o serviço.',
      'en': 'Describe how the service went.',
    },
    '192w3wq2': {
      'pt': 'Enviar',
      'en': 'To send',
    },
    'y9ihkeuc': {
      'pt': 'Serviço finalizado',
      'en': 'Leave your review.',
    },
  },
  // ChatListaDeContatos
  {
    'iswgaw7p': {
      'pt': 'Mensagens',
      'en': 'Messages',
    },
  },
  // ContatosLista
  {
    '492kpik0': {
      'pt': 'Contatos',
      'en': 'Contacts',
    },
    'e8htvu54': {
      'pt': 'Amigos',
      'en': 'Friends',
    },
  },
  // ContatosBuscarEAdicionar
  {
    'g4pa2v5a': {
      'pt': 'Adicionar Amigos',
      'en': 'Add Friends',
    },
    'q60a10n1': {
      'pt': 'Solicitações Pendentes',
      'en': 'Pending Requests',
    },
    'rvno8rvs': {
      'pt': 'Ver todas',
      'en': 'See all',
    },
    'ol2zuji1': {
      'pt': 'Sugestões para você',
      'en': 'Suggestions for you',
    },
  },
  // ContatosPerfilDoAmigo
  {
    'dn4jhfl4': {
      'pt': 'Ricardo Silva',
      'en': 'Ricardo Silva',
    },
    'et04yb5s': {
      'pt': 'Engenheiro de Software & Freelancer',
      'en': 'Software Engineer & Freelancer',
    },
    'a6cqtdyo': {
      'pt': 'Sobre',
      'en': 'On',
    },
    'o0frd8uv': {
      'pt':
          'Especialista em desenvolvimento mobile com foco em Flutter e sistemas escaláveis. Sempre aberto a novas conexões e parcerias profissionais.',
      'en':
          'Mobile development specialist with a focus on Flutter and scalable systems. Always open to new professional connections and partnerships.',
    },
    'gpeq1pdo': {
      'pt': 'Conexões em Comum',
      'en': 'Common Connections',
    },
    'uomhpjoe': {
      'pt': 'Ver todas',
      'en': 'See all',
    },
    'r8fhfrfu': {
      'pt': 'João Silva, Ana Costa e outros 12 amigos em comum',
      'en': 'João Silva, Ana Costa and 12 other mutual friends',
    },
    'l7hgo4bu': {
      'pt': 'Serviços Oferecidos',
      'en': 'Services Offered',
    },
  },
  // BookStep2
  {
    'oae8os7l': {
      'pt': 'Selecionar Serviços',
      'en': 'Select Services',
    },
    '45junn37': {
      'pt': 'Em destaque',
      'en': 'Featured',
    },
  },
  // BookComplete
  {
    'l3w542jl': {
      'pt': 'Detalhes do Agendamento',
      'en': 'Scheduling Details',
    },
    'si9qs2xs': {
      'pt': 'Abrir chat',
      'en': 'Open Chat',
    },
    'fxq0raw0': {
      'pt': 'large',
      'en': '',
    },
  },
  // StepRole
  {
    'v4nwiyhv': {
      'pt': 'Você é\nquem aqui?',
      'en': 'Who are you here?',
    },
    '2gd026v1': {
      'pt': 'Escolha como usar o Leblon',
      'en': 'Choose how to use Leblon',
    },
    '6zcunabt': {
      'pt': 'Home',
      'en': 'Home',
    },
  },
  // ProviderRegStep1Company
  {
    '3pdz097o': {
      'pt': 'Qual o nome da sua empresa?',
      'en': 'What is the name of your company?',
    },
    'ezq477d9': {
      'pt': 'Este é o nome que os seus clientes verão no perfil e nas buscas.',
      'en':
          'This is the name your customers will see on your profile and in searches.',
    },
    '4n9mpo9x': {
      'pt':
          'Dica: Nomes claros e profissionais ajudam a passar mais confiança para novos clientes.',
      'en':
          'Tip: Clear and professional names help to build trust with new clients.',
    },
  },
  // ProviderRegStep2Category
  {
    'k40b6mg8': {
      'pt': 'Em qual categoria sua empresa atua?',
      'en': 'In which category does your company operate?',
    },
  },
  // ProviderRegStep3Location
  {
    'o9735mdf': {
      'pt': 'Onde você atende?',
      'en': 'Where are you located?',
    },
    'is1gy86i': {
      'pt': 'Isso ajuda os clientes a encontrarem você.',
      'en': 'This helps customers find you.',
    },
    'aw2pw5ih': {
      'pt': 'Endereço principal',
      'en': 'Main address',
    },
    'xzpdtbus': {
      'pt': 'Atendimento em domicílio',
      'en': 'Home care service',
    },
    'sepm0hr5': {
      'pt': 'Você vai até o local do cliente',
      'en': 'You go to the client\'s location.',
    },
  },
  // ProviderRegStep4Success
  {
    '2lre89e9': {
      'pt': 'Tudo pronto!',
      'en': 'All set!',
    },
    'mr0ds3wt': {
      'pt':
          'Seu perfil foi enviado com sucesso e está sendo revisado por nossa equipe. Em breve você poderá começar a atender!',
      'en':
          'Your profile has been successfully submitted and is being reviewed by our team. You\'ll be able to start seeing clients soon!',
    },
  },
  // ProviderEditMain
  {
    '9jh2gp04': {
      'pt': 'Editar Perfil Profissional',
      'en': 'Edit Professional Profile',
    },
    'l4nzezog': {
      'pt': 'Informações Gerais',
      'en': 'General Information',
    },
    'ipkhhh96': {
      'pt': 'Meus Horarios',
      'en': 'My Schedule',
    },
    'mv7e2nfr': {
      'pt': 'Meus Serviços',
      'en': 'My Services',
    },
    'tesk5yk0': {
      'pt': 'Galeria de Fotos',
      'en': 'Photo Gallery',
    },
    'cljzb0tw': {
      'pt': 'Ver todas',
      'en': 'See all',
    },
    '3rs15bi9': {
      'pt': 'Adicionar',
      'en': 'To add',
    },
    'qeo1ozct': {
      'pt': 'Zona de Perigo',
      'en': 'Danger Zone',
    },
    'fh764zuy': {
      'pt':
          'Ao excluir seu perfil profissional, todos os seus dados e histórico de agendamentos serão removidos permanentemente.',
      'en':
          'By deleting your professional profile, all your data and appointment history will be permanently removed.',
    },
  },
  // ProviderEditServices
  {
    '7ffo3gcm': {
      'pt': 'Meus Serviços',
      'en': 'My Services',
    },
    'v2ecojsq': {
      'pt': 'Adicionar Novo Serviço',
      'en': 'Add New Service',
    },
    '6bdvunhq': {
      'pt': 'Serviços Ativos',
      'en': 'Active Services',
    },
    '3ja1xgok': {
      'pt': 'Ordenar',
      'en': 'Order',
    },
    'u0d2t9ku': {
      'pt': 'Fim da lista de serviços',
      'en': 'End of service list',
    },
  },
  // ProviderEditAvailability
  {
    'eehtn5qu': {
      'pt': 'Horário de Trabalho',
      'en': 'Working Hours',
    },
    '4izdx9n9': {
      'pt': 'Configure sua disponibilidade semanal',
      'en': 'Set your weekly availability.',
    },
    'krmymipd': {
      'pt':
          'Seus clientes só poderão agendar serviços dentro dos horários definidos abaixo.',
      'en':
          'Your clients will only be able to schedule services within the hours defined below.',
    },
  },
  // OrderDetails
  {
    'jmyqqxzv': {
      'pt': 'Detalhes do Agendamento',
      'en': 'Scheduling Details',
    },
    'trl693u1': {
      'pt': 'Resumo de Pagamento',
      'en': 'Payment Summary',
    },
    'yse9fx0h': {
      'pt': 'Total',
      'en': 'Total',
    },
    'j0orvbdv': {
      'pt': 'Precisa de ajuda?',
      'en': 'Need help?',
    },
    'l2lz8cj6': {
      'pt': 'Entre em contato com nosso suporte 24h',
      'en': 'Contact our 24/7 support team.',
    },
  },
  // ProcessandoPagamento
  {
    'xh2mumpe': {
      'pt': 'Revisar e Pagar',
      'en': '',
    },
    'wtnxfmo4': {
      'pt': 'BRL',
      'en': '',
    },
    '7e35gauv': {
      'pt': 'JS',
      'en': '',
    },
    'jl61y8fp': {
      'pt': 'João Silva',
      'en': '',
    },
    'bx2aue2h': {
      'pt': 'Price',
      'en': '',
    },
    '3bi0nqzb': {
      'pt': 'Duração',
      'en': '',
    },
    'fpro8c3n': {
      'pt': 'Forma de Pagamento',
      'en': '',
    },
    '8bfva1yl': {
      'pt': '1',
      'en': '',
    },
    'y9xe1u4a': {
      'pt':
          'Escaneie este código QR usando o app do seu banco para completar a transação.',
      'en': '',
    },
    'dq5veb3j': {
      'pt': '00020126330014BR.GOV.BCB.PIX...',
      'en': '',
    },
    'zavefzny': {
      'pt': 'Transação segura com criptografia Stripe',
      'en': '',
    },
  },
  // ReciboDePagamento
  {
    '6kze69o9': {
      'pt': 'Pagamento Realizado!',
      'en': '',
    },
    'jtcix40v': {
      'pt': 'Seu agendamento foi confirmado com sucesso',
      'en': '',
    },
    '9qfg9ofk': {
      'pt': 'Valor Total',
      'en': '',
    },
    'jx8v1nnt': {
      'pt': 'R\$ 80,00',
      'en': '',
    },
    '0i7j0tnl': {
      'pt': 'Vintage Barber Club',
      'en': '',
    },
    'drr5d3ko': {
      'pt': 'Rua das Flores, 123',
      'en': '',
    },
    '8ao0rmgy': {
      'pt': 'Um comprovante foi enviado para o seu e-mail.',
      'en': '',
    },
  },
  // TransactionHistory
  {
    '1c27fqt1': {
      'pt': 'Minhas Transações',
      'en': '',
    },
  },
  // HomeDashboard
  {
    'mg2vxl6k': {
      'pt': 'Itapema, SC',
      'en': '',
    },
    'rk2roe8z': {
      'pt': 'Buscar serviço ou oque precisa...',
      'en': '',
    },
    '6orz74vg': {
      'pt': 'Categorias',
      'en': '',
    },
    'g5n8vh25': {
      'pt': 'Indique e ganhe R\$ 20',
      'en': '',
    },
    'e3rwgwuq': {
      'pt': 'Você e seu amigo ganham a cada primeiro serviço.',
      'en': '',
    },
    'vijo7ce7': {
      'pt': '',
      'en': '',
    },
  },
  // SearchDark
  {
    'kikp0m06': {
      'pt': 'Buscar serviço ou profissional ',
      'en': '',
    },
    'rh8pzzix': {
      'pt': 'Categorias mais buscadas',
      'en': '',
    },
    'mwswn5gd': {
      'pt': 'Em destaque',
      'en': '',
    },
    'uy6d7qpy': {
      'pt': 'Categorias mais buscadas',
      'en': '',
    },
  },
  // OnBoard1
  {
    'hq4xl19o': {
      'pt': 'Precisa agora?',
      'en': '',
    },
    '8aixnly6': {
      'pt':
          'Chame um profissional perto de você e seja atendido em até 10 minutos.',
      'en': '',
    },
  },
  // OnBoard2
  {
    'v89yc2ku': {
      'pt': 'Ou agende com calma',
      'en': '',
    },
    'aba7h1vc': {
      'pt':
          'Marque dia e horário com barbeiro, manicure, eletricista e muito mais.',
      'en': '',
    },
  },
  // OnBoard3
  {
    'eihh3e4y': {
      'pt': 'Pagamento Protegido',
      'en': '',
    },
    '4qiklgu1': {
      'pt':
          'Você só libera o pagamento depois que o serviço é concluído. Sem risco.',
      'en': '',
    },
  },
  // ServiceOrderDetails
  {
    '4yhdzfth': {
      'pt': 'Ordem de serviço',
      'en': '',
    },
    'yivoo3pc': {
      'pt': 'RL',
      'en': '',
    },
    '9eu1pjyj': {
      'pt': '4.8 (241)',
      'en': '',
    },
    'mgjcm7yh': {
      'pt': '• 1,4 km',
      'en': '',
    },
    'w6c4sem8': {
      'pt': 'Acompanhamento',
      'en': '',
    },
    'ezcmzzks': {
      'pt': 'Protegido pela Garantia Leblon. Toque para saber como funciona.',
      'en': '',
    },
  },
  // AuthRegistro
  {
    'iin0sx19': {
      'pt': 'Comece agora',
      'en': 'Connect. Hire. Solve.',
    },
    'mdhvhq4c': {
      'pt':
          'Crie sua conta em segundos para acessar os melhores profissionais.',
      'en': 'Log in to your account to continue.',
    },
    '6dahrrwh': {
      'pt': 'E-mail',
      'en': 'E-mail',
    },
    'zt62mm5u': {
      'pt': 'email@mail.com',
      'en': 'email@mail.com',
    },
    'zzgos4s9': {
      'pt': 'Senha',
      'en': 'Password',
    },
    '9f7hqv4g': {
      'pt': '********************',
      'en': '********************',
    },
    'kxvuiwel': {
      'pt': 'Confirmar Senha',
      'en': 'Password',
    },
    '8eg8zbdu': {
      'pt': '********************',
      'en': '********************',
    },
    'ec22qtso': {
      'pt': 'Insira seu email',
      'en': 'Enter your email.',
    },
    'k6jrcvut': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'c9zhblpr': {
      'pt': 'Insira sua senha',
      'en': 'Enter your password.',
    },
    'ct06hxgn': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    '6zxba9y0': {
      'pt':
          'Ao criar uma conta, você aceita nossos Termos de Uso e Política de Privacidade.',
      'en':
          'By creating an account, you accept our Terms of Use and Privacy Policy.',
    },
    'mmaiqig2': {
      'pt': 'ou entre com',
      'en': 'or enter with',
    },
    'a7rw85cm': {
      'pt': 'Google',
      'en': 'Google',
    },
    '3bnbj1qe': {
      'pt': 'Ja tem uma conta?',
      'en': 'Don\'t have an account?',
    },
  },
  // KnowMore
  {
    'eb64d31c': {
      'pt': 'Home',
      'en': '',
    },
  },
  // ProfissionalProfileModern
  {
    'lmiwo4fx': {
      'pt': 'CB',
      'en': '',
    },
    'kkawqfx7': {
      'pt': 'Casa Bruta',
      'en': '',
    },
    'zpcpqet6': {
      'pt': '4.9 • 48 avaliações',
      'en': '',
    },
    '2a1jspe8': {
      'pt': '142',
      'en': '',
    },
    'kyh615o6': {
      'pt': 'Serviços',
      'en': '',
    },
    'gt5845mz': {
      'pt': '4.9',
      'en': '',
    },
    '09ijow2r': {
      'pt': 'Avaliação',
      'en': '',
    },
    'zqm6t6uu': {
      'pt': '98%',
      'en': '',
    },
    'r6e6ypgg': {
      'pt': 'Respostas',
      'en': '',
    },
    't4zjrni2': {
      'pt': 'Sobre',
      'en': '',
    },
    'iaw2a6bi': {
      'pt': 'Bio',
      'en': '',
    },
    'nyescomw': {
      'pt': 'Horario',
      'en': '',
    },
    'qg51hgby': {
      'pt': 'Fechado',
      'en': '',
    },
    '327e2239': {
      'pt': 'Serviços',
      'en': '',
    },
    '2rhaqurw': {
      'pt': 'Galeria',
      'en': '',
    },
    'pmb69r3i': {
      'pt': 'Quer agendar?',
      'en': '',
    },
    '4bj1s9b5': {
      'pt': 'Contratar Serviço',
      'en': '',
    },
  },
  // Explorar
  {
    'mxzt4mnp': {
      'pt': 'Olá, Usuário!',
      'en': '',
    },
    'twnih5qw': {
      'pt': 'Itapema, SC',
      'en': '',
    },
    'jr96qlqr': {
      'pt': 'Buscar profissionais...',
      'en': '',
    },
    'qr6euq02': {
      'pt': 'DESTAQUE',
      'en': '',
    },
    'yp59pa8i': {
      'pt': 'Limpeza Residencial',
      'en': '',
    },
    '1w9wkfmz': {
      'pt': 'A partir de R\$55/hora',
      'en': '',
    },
  },
  // BookStepsMain
  {
    's6v0t4e7': {
      'pt': 'Agendamento',
      'en': '',
    },
    'yjac7xhq': {
      'pt': '',
      'en': '',
    },
    'p6bqmlms': {
      'pt': '',
      'en': '',
    },
    'kuzois5j': {
      'pt': 'Horarios Disponiveis:',
      'en': '',
    },
    'y1tpifaz': {
      'pt': '',
      'en': '',
    },
    'xrgz0o8p': {
      'pt': 'VOLTAR',
      'en': '',
    },
    'jkf6cr0s': {
      'pt': 'PRÓXIMO',
      'en': '',
    },
  },
  // Referral
  {
    '894v43qw': {
      'pt': 'Indicações',
      'en': '',
    },
    'yrcr7f2y': {
      'pt': 'Limpeza Residencial',
      'en': '',
    },
    'ddzc2xnr': {
      'pt': '0349RJ2K3NRL2452O',
      'en': '',
    },
    '2qw4yprn': {
      'pt': 'Meus Indicados',
      'en': '',
    },
    '0y4zd776': {
      'pt': 'Ana Carolina',
      'en': '',
    },
  },
  // ViewProfile
  {
    '7r0g6c4j': {
      'pt': 'Perfil',
      'en': '',
    },
    '5egbc1jh': {
      'pt': 'U',
      'en': '',
    },
    'bs9vp148': {
      'pt': 'Editar Informações',
      'en': '',
    },
    'hlcbzwwf': {
      'pt': 'Nome Completo',
      'en': '',
    },
    'cmmbii0i': {
      'pt': 'Telefone',
      'en': '',
    },
    '2xmbzuyt': {
      'pt': 'E-mail',
      'en': '',
    },
    '29r67kgj': {
      'pt': 'Modo Claro',
      'en': '',
    },
    'jtnmxl6m': {
      'pt': 'Toque para alternar',
      'en': '',
    },
    '3g31dpka': {
      'pt': 'Sair',
      'en': '',
    },
  },
  // EditProfile
  {
    'e4m1xv8l': {
      'pt': 'Perfil',
      'en': '',
    },
    'qyi4imus': {
      'pt': 'U',
      'en': '',
    },
    '4bp5ium0': {
      'pt': 'Editar Informações',
      'en': '',
    },
    '6z3vt67k': {
      'pt': 'Nome Completo',
      'en': '',
    },
    '60fqspaq': {
      'pt': 'Telefone',
      'en': '',
    },
    '4nvmq28k': {
      'pt': 'E-mail',
      'en': '',
    },
    '5fuhmsn3': {
      'pt': 'Cidade',
      'en': '',
    },
    '736h9gdh': {
      'pt': 'Modo Claro',
      'en': '',
    },
    '8is8iq0s': {
      'pt': 'Toque para alternar',
      'en': '',
    },
  },
  // ProfessionalProfile2
  {
    'v5w7e1fr': {
      'pt': 'R',
      'en': '',
    },
    'w38b79m8': {
      'pt': '4.8',
      'en': '',
    },
    'tx3shgwi': {
      'pt': 'Identidade verificada',
      'en': '',
    },
    '5kn7qus3': {
      'pt': 'Serviços e preços',
      'en': '',
    },
    'pxsrc96g': {
      'pt': 'Galeria',
      'en': '',
    },
    'vevv5fva': {
      'pt': 'Horários disponíveis',
      'en': '',
    },
    'ogf071yb': {
      'pt': 'Trabalha com hora marcada · 09:00 às 19:00',
      'en': '',
    },
    'v3t8b6qt': {
      'pt': 'Horários livres hoje',
      'en': '',
    },
  },
  // TextField
  {
    'vp0ais2e': {
      'pt': 'Selectione a categoria',
      'en': 'Select the category',
    },
  },
  // OrderCard
  {
    't98j66qu': {
      'pt': 'Acompanhar',
      'en': 'To accompany',
    },
    'rj5c7y9o': {
      'pt': 'Chat',
      'en': 'Chat',
    },
  },
  // CardDeAgendamentoChat
  {
    '97fzp1cf': {
      'pt': 'Pendente',
      'en': 'Pending',
    },
    'fgzyayov': {
      'pt': 'Check-in',
      'en': 'Check-in',
    },
    '2tdgjvo4': {
      'pt': 'Check-out',
      'en': 'Checkout',
    },
  },
  // ProposalCard
  {
    '2pk08z9w': {
      'pt': 'Total',
      'en': 'Total',
    },
  },
  // ChatBottomSheetDetails
  {
    'lkzrk532': {
      'pt': 'Achar titutlo',
      'en': 'Chalet in the Mountains',
    },
    'j0opneos': {
      'pt': 'Resumo da Fatura',
      'en': 'Invoice Summary',
    },
    'emsgs50w': {
      'pt': 'Total (BRL)',
      'en': 'Total (BRL)',
    },
    '17zjlbjj': {
      'pt': 'Política de Cancelamento',
      'en': 'Cancellation Policy',
    },
    '4w3o5qpj': {
      'pt': 'Cancelamento Flexível',
      'en': 'Flexible Cancellation',
    },
    'p8n4j675': {
      'pt':
          'Reembolso integral para cancelamentos realizados até 48 horas antes do check-in. Após esse período, será cobrada a primeira noite.',
      'en':
          'Full refund for cancellations made up to 48 hours before check-in. After this period, the first night will be charged.',
    },
    'fzp162ko': {
      'pt': 'Total da reserva',
      'en': 'Total reservation',
    },
  },
  // DayScheduleRow
  {
    '67882k0y': {
      'pt': 'Início',
      'en': 'Start',
    },
    'rk5ka0zt': {
      'pt': 'Fim',
      'en': 'End',
    },
  },
  // DayScheduleEditor
  {
    'qeiktcd1': {
      'pt': 'Início',
      'en': '',
    },
    '4ycjdgk6': {
      'pt': 'TextField',
      'en': 'TextField',
    },
    'bqwjmbs0': {
      'pt': 'Fim',
      'en': 'End',
    },
    'guogf8k6': {
      'pt': 'TextField',
      'en': 'TextField',
    },
    '8srm2kqy': {
      'pt': 'Intervalos',
      'en': 'Intervals',
    },
    'ucytu7b9': {
      'pt': 'Início',
      'en': 'Start',
    },
    'l02u1zu8': {
      'pt': 'TextField',
      'en': 'TextField',
    },
    'n0p22x7v': {
      'pt': 'Fim',
      'en': 'End',
    },
    'g5xthcly': {
      'pt': 'TextField',
      'en': 'TextField',
    },
  },
  // ChatPayment
  {
    'wivo15dk': {
      'pt': 'Revisar e Pagar',
      'en': '',
    },
    '71deaq2r': {
      'pt': 'BRL',
      'en': '',
    },
    'fexcj4zy': {
      'pt': 'Forma de Pagamento',
      'en': '',
    },
    'mn1umtp9': {
      'pt': 'Ver todas',
      'en': '',
    },
    'u0ajn2ah': {
      'pt': '1',
      'en': '',
    },
    'zkvcjfyg': {
      'pt':
          'Escaneie este código QR usando o app do seu banco para completar a transação.',
      'en': '',
    },
    'ermfuh7a': {
      'pt': '00020126330014BR.GOV.BCB.PIX...',
      'en': '',
    },
    'uqt24cuv': {
      'pt': 'Transação segura com criptografia Stripe',
      'en': '',
    },
  },
  // PaymentCompleted
  {
    'zbgzw046': {
      'pt': 'Detalhes da Transação',
      'en': '',
    },
    '5ftm970t': {
      'pt': 'Concluído',
      'en': '',
    },
    'pd2yljrc': {
      'pt': 'Informações do Serviço',
      'en': '',
    },
    'o95sat13': {
      'pt': 'Pagamento',
      'en': '',
    },
  },
  // ChatBotttomModal
  {
    'yzti66cj': {
      'pt': 'Escolha a ação',
      'en': '',
    },
    'clozmad8': {
      'pt': 'Enviar arquivo',
      'en': '',
    },
    'osdri83s': {
      'pt': 'Enviar Loacalização (Testando)',
      'en': '',
    },
    '75knwn1s': {
      'pt': 'Pedido de Pagamento (Provedor)',
      'en': '',
    },
    'n6tna444': {
      'pt': 'Mudar status para completo (Provedor)',
      'en': '',
    },
  },
  // BuscasRecentes
  {
    '5gmzcpcb': {
      'pt': 'Buscas Recentes',
      'en': '',
    },
    'pzf0mvta': {
      'pt': 'Buscas Recentes',
      'en': '',
    },
    '7qhavc57': {
      'pt': 'Casa Bruta',
      'en': '',
    },
  },
  // KnowMoreComp
  {
    'lnehnp56': {
      'pt': 'What is Lorem Ipsum?',
      'en': '',
    },
    'izrpe5f0': {
      'pt':
          'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since 1966, when designers at Letraset and James Mosley, the librarian at St Bride Printing Library in London, took a 1914 Cicero translation and scrambled it to make dummy text for Letraset\'s Body Type sheets. It has survived not only many decades, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised thanks to these sheets and more recently with desktop publishing software including versions of Lorem Ipsum.\n\nLorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since 1966, when designers at Letraset and James Mosley, the librarian at St Bride Printing Library in London, took a 1914 Cicero translation and scrambled it to make dummy text for Letraset\'s Body Type sheets. It has survived not only many decades, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised thanks to these sheets and more recently with desktop publishing software including versions of Lorem Ipsum.\n\nLorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since 1966, when designers at Letraset and James Mosley, the librarian at St Bride Printing Library in London, took a 1914 Cicero translation and scrambled it to make dummy text for Letraset\'s Body Type sheets. It has survived not only many decades, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised thanks to these sheets and more recently with desktop publishing software including versions of Lorem Ipsum.',
      'en': '',
    },
  },
  // BookingServiceConfirm
  {
    'h3i4tkgb': {
      'pt': 'Total do serviço',
      'en': '',
    },
  },
  // Miscellaneous
  {
    'qwi86o9v': {
      'pt': '',
      'en': '',
    },
    'vdz67auj': {
      'pt': '',
      'en': '',
    },
    'bg08q8fp': {
      'pt': '',
      'en': '',
    },
    'gzb683gl': {
      'pt': '',
      'en': '',
    },
    'uhepymnd': {
      'pt': '',
      'en': '',
    },
    'fkhbnnqz': {
      'pt': '',
      'en': '',
    },
    'uk68123d': {
      'pt': '',
      'en': '',
    },
    'sy8ewy1o': {
      'pt': '',
      'en': '',
    },
    '3ofmagm6': {
      'pt': '',
      'en': '',
    },
    '5jv5vgzv': {
      'pt': '',
      'en': '',
    },
    'vex7pb4w': {
      'pt': '',
      'en': '',
    },
    'db08ttdj': {
      'pt': '',
      'en': '',
    },
    'ca2s9nb5': {
      'pt': '',
      'en': '',
    },
    'xlh97jsr': {
      'pt': '',
      'en': '',
    },
    '6tufuaxj': {
      'pt': '',
      'en': '',
    },
    '8lxuovrh': {
      'pt': '',
      'en': '',
    },
    'h34d0hf8': {
      'pt': '',
      'en': '',
    },
    'vmzovwrz': {
      'pt': '',
      'en': '',
    },
    'jkzxszkf': {
      'pt': '',
      'en': '',
    },
    'ot1grzcg': {
      'pt': '',
      'en': '',
    },
    'hul7k69w': {
      'pt': '',
      'en': '',
    },
    '0pmyospy': {
      'pt': '',
      'en': '',
    },
    'sinaeqgh': {
      'pt': '',
      'en': '',
    },
    'zfeb7otl': {
      'pt': '',
      'en': '',
    },
    'g4tubreh': {
      'pt': '',
      'en': '',
    },
    'ujtopr5m': {
      'pt': '',
      'en': '',
    },
    'zk5dz036': {
      'pt': '',
      'en': '',
    },
    '4rokud6i': {
      'pt': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
