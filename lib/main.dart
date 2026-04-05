import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:teste_dius/widgets/Appbar.dart';
import 'package:teste_dius/widgets/appinfo.dart';
import 'package:teste_dius/widgets/fazedordeproduto.dart';
import 'package:teste_dius/widgets/newsletter.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App UseDev',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 0, 247, 255),
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const PintoOnlineWidget(),
              const AppInfoWidget(),
              const SizedBox(height: 40),
              Text(
                'Promos especiais',
                style: GoogleFonts.orbitron(
                  fontSize: 27,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF090129),
                ),
              ),
              const SizedBox(height: 20),
              const ProdutoWidget(
                imagemPath: 'assets/Card Produto Capy Mobile.png',
                titulo: 'Capivara Foda',
                preco: '69.69',
              ),
              const SizedBox(height: 40),
              const NewsletterSection(),
            ],
          ),
        ),
      ),
    );
  }
}
