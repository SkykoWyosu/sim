import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meus Filmes e Séries',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const TelaPrincipal(), 
    );
  }
}

class Midia {
  String titulo;
  String tipo;
  String status;

  Midia({
    required this.titulo,
    required this.tipo,
    required this.status,
  });
}

class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  final List<Midia> _lista = [
    Midia(titulo: 'Inception', tipo: 'Filme', status: 'Assistido'),
    Midia(titulo: 'Breaking Bad', tipo: 'Série', status: 'Assistido'),
    Midia(titulo: 'Oppenheimer', tipo: 'Filme', status: 'Quero assistir'),
    Midia(titulo: 'The Last of Us', tipo: 'Série', status: 'Assistindo'),
  ];

  final TextEditingController _tituloCtrl = TextEditingController();

  String _tipoEscolhido = 'Filme';
  String _statusEscolhido = 'Quero assistir';

  void _abrirFormulario() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Adicionar novo'),
          content: Column(
            mainAxisSize: MainAxisSize.min, 
            children: [
              TextField(
                controller: _tituloCtrl,
                decoration: const InputDecoration(
                  labelText: 'Título',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

             
              DropdownButtonFormField<String>(
                value: _tipoEscolhido,
                decoration: const InputDecoration(labelText: 'Tipo'),
                items: ['Filme', 'Série']
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (valor) {
                  _tipoEscolhido = valor!;
                },
              ),
              const SizedBox(height: 12),

        
              DropdownButtonFormField<String>(
                value: _statusEscolhido,
                decoration: const InputDecoration(labelText: 'Status'),
                items: ['Assistido', 'Assistindo', 'Quero assistir']
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (valor) {
                  _statusEscolhido = valor!;
                },
              ),
            ],
          ),
          actions: [

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),

            ElevatedButton(
              onPressed: () {
                if (_tituloCtrl.text.isNotEmpty) {
                  setState(() {
                    _lista.add(Midia(
                      titulo: _tituloCtrl.text,
                      tipo: _tipoEscolhido,
                      status: _statusEscolhido,
                    ));
                  });
                  _tituloCtrl.clear();
                  Navigator.pop(context);
                }
              },
              child: const Text('Salvar'),
            ),
          ],
        );
      },
    );
  }

  Color _corDoStatus(String status) {
    if (status == 'Assistido') return Colors.green;
    if (status == 'Assistindo') return Colors.orange;
    return Colors.blue;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🎬 Meus Filmes e Séries'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.deepPurple.shade50,
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildTotal('Total', _lista.length, Colors.deepPurple),
                _buildTotal(
                  'Assistidos',
                  _lista.where((m) => m.status == 'Assistido').length,
                  Colors.green,
                ),
                _buildTotal(
                  'Assistindo',
                  _lista.where((m) => m.status == 'Assistindo').length,
                  Colors.orange,
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: _lista.length,
              itemBuilder: (context, index) {
                final midia = _lista[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: Icon(
                      midia.tipo == 'Filme'
                          ? Icons.movie
                          : Icons.tv,
                      color: Colors.deepPurple,
                      size: 32,
                    ),
                    title: Text(
                      midia.titulo,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(midia.tipo),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _corDoStatus(midia.status),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            midia.status,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                            ),
                          ),
                        ),

                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() => _lista.removeAt(index));
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _abrirFormulario,
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildTotal(String label, int quantidade, Color cor) {
    return Column(
      children: [
        Text(
          '$quantidade',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: cor,
          ),
        ),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}