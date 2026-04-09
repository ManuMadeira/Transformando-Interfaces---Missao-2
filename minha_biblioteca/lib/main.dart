import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: BibliotecaPessoal(),
    debugShowCheckedModeBanner: false,
  ));
}

// Estrutura com StatefulWidget para gerenciar o estado dinâmico 
class BibliotecaPessoal extends StatefulWidget {
  const BibliotecaPessoal({super.key});

  @override
  State<BibliotecaPessoal> createState() => _BibliotecaPessoalState();
}

class _BibliotecaPessoalState extends State<BibliotecaPessoal> {
  // Variáveis de Estado para contagem e favoritos 
  int _totalLidos = 0;
  String _mensagemStatus = "Pronto para o terror?"; // Mensagem dinâmica 

  // Estados individuais para os livros
  bool _narniaFav = false;
  bool _jurassicFav = false;
  bool _itFav = false;
  bool _iluminadoFav = false;

  // Método para atualizar o estado global e a mensagem 
  void _incrementarGlobal() {
    setState(() {
      _totalLidos++;
      if (_totalLidos >= 10) {
        _mensagemStatus = "Mestre do Suspense!";
      } else if (_totalLidos >= 5) {
        _mensagemStatus = "Leitor Corajoso!";
      } else {
        _mensagemStatus = "O medo está crescendo...";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Biblioteca de Suspense'),
        backgroundColor: const Color.fromARGB(253, 118, 2, 2),
      ),
      body: SingleChildScrollView( // Permite rolar a tela com mais livros
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Mensagem Dinâmica [cite: 56]
            Text(
              _mensagemStatus,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.redAccent),
            ),
            const SizedBox(height: 10),
            // Contador de Interações [cite: 52, 54]
            Text(
              'Total de leituras concluídas: $_totalLidos',
              style: const TextStyle(fontSize: 18),
            ),
            const Divider(height: 30),

            // Função auxiliar para criar os itens da lista de livros 
            _buildLivroItem(
              'As Crônicas de Nárnia', 'C.S. Lewis', 
              _narniaFav, () => setState(() => _narniaFav = !_narniaFav)
            ),
            _buildLivroItem(
              'Jurassic Park', 'Michael Crichton', 
              _jurassicFav, () => setState(() => _jurassicFav = !_jurassicFav)
            ),
            _buildLivroItem(
              'It: A Coisa', 'Stephen King', 
              _itFav, () => setState(() => _itFav = !_itFav)
            ),
            _buildLivroItem(
              'O Iluminado', 'Stephen King', 
              _iluminadoFav, () => setState(() => _iluminadoFav = !_iluminadoFav)
            ),
          ],
        ),
      ),
      // FloatingActionButton incrementa o contador geral 
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementarGlobal,
        backgroundColor: Colors.redAccent,
        tooltip: 'Adicionar leitura',
        child: const Icon(Icons.add),
      ),
    );
  }

  // Widget personalizado para cada livro com seu próprio botão 
  Widget _buildLivroItem(String titulo, String autor, bool isFav, VoidCallback onFavPressed) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: ListTile(
          leading: const Icon(Icons.book, color: Colors.black54),
          title: Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(autor),
              const SizedBox(height: 8),
              // Botão de incremento "Lido" em cada livro 
              ElevatedButton(
                onPressed: _incrementarGlobal,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[200]),
                child: const Text('Lido', style: TextStyle(color: Colors.black)),
              ),
            ],
          ),
          trailing: IconButton(
            // Alternância de ícone favorito 
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : null,
            ),
            onPressed: onFavPressed,
          ),
        ),
      ),
    );
  }
}