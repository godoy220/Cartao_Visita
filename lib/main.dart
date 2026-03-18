import 'package:flutter/material.dart';

void main() {
  runApp(const CartaoVisitaApp());
}

// ─── App raiz ────────────────────────────────────────────────────────────────
class CartaoVisitaApp extends StatelessWidget {
  const CartaoVisitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cartão de Visita',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A237E)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const CartaoVisita(),
    );
  }
}

// ─── Tela principal ─────────────────────────────────────────────────────────
class CartaoVisita extends StatelessWidget {
  const CartaoVisita({super.key});

  // ── Cores do tema ────────────────────────────────────────────────────────
  static const Color _azulEscuro  = Color(0xFF0D1B4B);
  static const Color _azulMedio   = Color(0xFF1A3A7C);
  static const Color _azulClaro   = Color(0xFF2563EB);
  static const Color _dourado     = Color(0xFFF59E0B);
  static const Color _cinzaClaro  = Color(0xFFF0F4FF);
  static const Color _branco      = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ── Fundo com gradiente ─────────────────────────────────────────────
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0D1B4B), Color(0xFF1E3A8A), Color(0xFF1D4ED8)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ── Cartão principal ──────────────────────────────────
                  _buildCard(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── Cartão principal (Container com sombra e borderRadius) ────────────────
  Widget _buildCard(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _branco,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: _azulClaro.withOpacity(0.2),
            blurRadius: 60,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildCardHeader(),

          // ── Corpo do cartão ────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 24, 28, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Seção de contato ───────────────────────────────────
                _buildSectionTitle('Contato'),
                const SizedBox(height: 12),
                _buildContactRow(Icons.email_rounded,    'dev@gabrielmotta.com.br'),
                const SizedBox(height: 8),
                _buildContactRow(Icons.phone_rounded,     '+55 (47) 99123-4567'),
                const SizedBox(height: 8),
                _buildContactRow(Icons.location_on_rounded, 'Joinville, SC – Brasil'),

                const SizedBox(height: 20),
                _buildDivider(),
                const SizedBox(height: 20),

                // ── Seção de redes sociais
                _buildSectionTitle('Redes Sociais'),
                const SizedBox(height: 12),
                _buildSocialRow(),

                const SizedBox(height: 20),
                _buildDivider(),
                const SizedBox(height: 20),

                // ── Habilidades 
                _buildSectionTitle('Tecnologias'),
                const SizedBox(height: 12),
                _buildSkillChips(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Cabeçalho: gradiente + avatar + nome 
  Widget _buildCardHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(28, 32, 28, 28),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_azulEscuro, _azulMedio, _azulClaro],
        ),
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildAvatar(),

          const SizedBox(height: 16),

          const Text(
            'Gabriel Godoy Motta',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _branco,
              fontSize: 26,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),

          const SizedBox(height: 6),

          // Título profissional
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(
              color: _dourado.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _dourado.withOpacity(0.5)),
            ),
            child: const Text(
              'Desenvolvedor Mobile • Flutter',
              style: TextStyle(
                color: _dourado,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
            ),
          ),

          const SizedBox(height: 8),

          // Subtítulo / área de atuação
          const Text(
            'Análise e Desenvolvimento de Sistemas\nFaculdade SENAC Joinville',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFFBFD4FF),
              fontSize: 12,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: _dourado, width: 3),
        boxShadow: [
          BoxShadow(
            color: _dourado.withOpacity(0.3),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: CircleAvatar(
        radius: 52,
        backgroundColor: const Color(0xFF1A3A7C),
        child: Text(
          'GG',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: _branco.withOpacity(0.9),
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }

  // ── Título de seção 
  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          margin: const EdgeInsets.only(right: 10),
          decoration: BoxDecoration(
            color: _azulClaro,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        Text(
          title.toUpperCase(),
          style: const TextStyle(
            color: _azulEscuro,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }

  // Row com ícone + texto de contato
  Widget _buildContactRow(IconData icon, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _cinzaClaro,
            borderRadius: BorderRadius.circular(10),
          ),
          // Icon widget para cada contato
          child: Icon(icon, size: 18, color: _azulClaro),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: Color(0xFF374151),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  // Links de redes sociais 
  Widget _buildSocialRow() {
    final socials = [
      _SocialItem(Icons.code,             'GitHub',   Color(0xFF24292E)),
      _SocialItem(Icons.business_center,  'LinkedIn', Color(0xFF0077B5)),
      _SocialItem(Icons.language,         'Portfolio', Color(0xFF2563EB)),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: socials.map((s) => _buildSocialButton(s)).toList(),
    );
  }

  Widget _buildSocialButton(_SocialItem item) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: item.color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: item.color.withOpacity(0.2)),
          ),
          child: Icon(item.icon, color: item.color, size: 22),
        ),
        const SizedBox(height: 6),
        Text(
          item.label,
          style: const TextStyle(
            fontSize: 11,
            color: Color(0xFF6B7280),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // Chips de tecnologias 
  Widget _buildSkillChips() {
    const skills = ['Flutter', 'Dart', 'Firebase', 'Git', 'Android', 'iOS'];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: skills.map((skill) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: _azulClaro.withOpacity(0.08),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _azulClaro.withOpacity(0.25)),
          ),
          child: Text(
            skill,
            style: const TextStyle(
              color: _azulClaro,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── Divisor 
  Widget _buildDivider() {
    return Container(height: 1, color: const Color(0xFFE5E7EB));
  }

}

// ── Modelo de dado para redes sociais 
class _SocialItem {
  final IconData icon;
  final String   label;
  final Color    color;
  const _SocialItem(this.icon, this.label, this.color);
}