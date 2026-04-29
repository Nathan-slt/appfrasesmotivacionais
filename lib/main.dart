import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      // Tira o tag de debug da aplicação no browser
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF6C63FF),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6C63FF)),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Color(0xFF6C63FF),
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),
        )
      ),
      home: const MainApp(),
    )
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp>{
  //Declaração das variáveis
  final TextEditingController _opcaoController = TextEditingController();
  String? _erroTexto;
  final List <String> _opcoes = [
    "Desafios não aparecem para te parar, mas para testar se você já subiu de nível o suficiente para superá-los.",
    "Se você está encontrando inimigos pelo caminho, significa que está seguindo na direção certa.",
    "A vida não tem um botão de 'Pause', mas cada erro é um 'Checkpoint' que te ensina a jogar melhor na próxima tentativa.",
    "Não importa quantas vidas você perca, o único jeito de realmente perder o jogo é desistindo de apertar o 'Start'.",
    "Até o herói mais forte começou no Nível 1. O segredo da grandeza é a constância no 'grind' diário.",
    "Muitas vezes, a missão principal exige que você complete várias missões secundárias primeiro. Valorize os pequenos passos.",
    "Um inventário cheio de conhecimento e resiliência é o melhor equipamento que você pode carregar para enfrentar qualquer Boss.",
    "O lag pode atrasar o seu progresso, mas ele nunca define o resultado final da sua partida.",
    "O mapa da vida é vasto e cheio de áreas inexploradas; não tenha medo de sair da zona de conforto e desbravar o desconhecido.",
    "Lembre-se: grandes conquistas exigem grandes jornadas. O final épico só vale a pena por causa de tudo o que você enfrentou no caminho."]; // lista vazia de texto

  final Random _random = Random();

  static const Color _roxo = Color(0xFF6C63FF);
  static const Color _roxoClaro = Color(0xFFF0EFFF);
  static const Color _roxoMedio = Color(0xFFD9D6FF);
  static const Color _cinza = Color(0xFF888888);
  static const Color _vermelho = Color(0xFFE53935);
  static const Color _verde = Color(0xFF43A047);
  static const Color _amarelo = Color(0xFFFFA000);

  //Lógica do sorteio
  void _sortear(){
    final int indice = _random.nextInt(_opcoes.length);
    final String sorteado = _opcoes[indice];

    _mostrarResultado(sorteado);
  }

 // ============================================================ //
 //                  ALERTDIALOG DE RESULTADO                    //
 //     showDialog = abre um popup modal sobre a tela            //
 // ============================================================ // 
 void _mostrarResultado(String resultado) {
   showDialog(
     context: context,
 
     // barrierDismissible: false = usuário precisa clicar no botão para fechar
     barrierDismissible: true,
 
     builder: (BuildContext dialogContext) {
       return AlertDialog(
         // Formato arredondado do dialog
         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
         backgroundColor: Colors.white,
 
         // Conteúdo do dialog
         content: Column(
           mainAxisSize: MainAxisSize.min, // ocupa só o espaço necessário
           children: [
             const SizedBox(height: 8),
 
             // Ícone de troféu
             Container(
               width: 80,
               height: 80,
               decoration: BoxDecoration(
                 color: _roxoMedio,
                 shape: BoxShape.circle,
               ),
               child: const Center(
                 child: Text('💐', style: TextStyle(fontSize: 40)),
               ),
             ),
 
             const SizedBox(height: 16),
 
             const Text(
               'Sua frase do dia é:',
               style: TextStyle(fontSize: 14, color: _cinza),
               textAlign: TextAlign.center,
             ),
 
             const SizedBox(height: 8),
 
             // Resultado em destaque
             Text(
               resultado,
               style: const TextStyle(
                 fontSize: 28,
                 fontWeight: FontWeight.bold,
                 color: _roxo,
               ),
               textAlign: TextAlign.center,
             ),
 
             const SizedBox(height: 8),
           ],
         ),
 
         // Botões de ação do dialog
         actions: [
           // Botão secundário — sortear novamente
           TextButton(
             onPressed: () {
               // Navigator.pop = fecha o dialog atual
               Navigator.pop(dialogContext);
               // Sorteia de novo após fechar
               Future.delayed(const Duration(milliseconds: 200), _sortear);
             },
             child: const Text('Sortear novamente', style: TextStyle(color: _cinza)),
           ),
 
           // Botão primário — confirmar resultado
           ElevatedButton(
             onPressed: () => Navigator.pop(dialogContext),
             style: ElevatedButton.styleFrom(
               backgroundColor: _roxo,
               foregroundColor: Colors.white,
               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
             ),
             child: const Text('Ótimo!'),
           ),
         ],
       );
     },
   );
 }

 @override
 Widget build(BuildContext context) {
   return Scaffold(
     backgroundColor: _roxoClaro,
 
     appBar: AppBar(
       title: const Text('Sorteador de Frases motivacionais'),
     ),
 
     body: SingleChildScrollView(
       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.stretch,
         children: [
 
           ClipRRect(
             borderRadius: BorderRadius.circular(24),
             child: Image.network(
               'https://images.unsplash.com/photo-1720727226811-44865cb31c23?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1yZWxhdGVkfDIzfHx8ZW58MHx8fHx8',
               height: 160,
               fit: BoxFit.cover,
               errorBuilder: (_, __, ___) => Container(
                 height: 160, color: _roxoMedio,
                 child: const Center(child: Text('', style: TextStyle(fontSize: 64))),
               ),
             ),
           ),
 
           const SizedBox(height: 24),
 
           // Botão Sortear
           ElevatedButton.icon(
             // onPressed = null desabilita o botão visualmente
             onPressed: _sortear,
             icon: const Icon(Icons.star, size: 22),
             label: Text(
               'Tire sua frase do dia',
               style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, letterSpacing: 1),
             ),
             style: ElevatedButton.styleFrom(
               backgroundColor: _roxo,
               foregroundColor: Colors.white,
               disabledBackgroundColor: const Color(0xFFBBBBBB),
               disabledForegroundColor: Colors.white,
               padding: const EdgeInsets.symmetric(vertical: 18),
               elevation: 4,
               shadowColor: _roxo.withOpacity(0.4),
               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
             ),
           ),
 
           const SizedBox(height: 24),
         ],
       ),
     ),
   );
 }
}