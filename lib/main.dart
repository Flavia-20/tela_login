import 'package:flutter/material.dart';

void main(){
  runApp(MeuApp());
}

class MeuApp extends StatelessWidget{
  const MeuApp({super.key});

  @override
  Widget build (BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primaryColor: Colors.teal),
      home: const HomePage(),
    );
  }
}


class HomePage extends StatefulWidget  {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controladorNome = TextEditingController();

  @override
  void dispose() {
    _controladorNome.dispose(); // Libera o controlador
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Portal do Aluno'), centerTitle: true),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color.fromARGB(255, 0, 22, 145)),
              child: Text(
                'Olá, Aluno!',
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255), fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Início'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Configurações'),
              onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SettingsPage()),
                  ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(
                'https://imgs.search.brave.com/M9RE2x-qBWYeOq6l_4fS20wLRAfLC8AaXUEVkYbFEUc/rs:fit:0:180:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS50ZW5vci5jb20v/Y1JXNFM0WEdNZ01B/QUFBTS9hbmdyeS1l/bG1vLmdpZg.jpeg',
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Novo Cadastro',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            TextField(
              controller: _controladorNome,
              decoration: const InputDecoration(
                labelText: 'Nome do Aluno',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.face),
              ),
            ),

            const SizedBox(height: 20),

            const TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Matrícula',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.fingerprint),
              ),
            ),

            const SizedBox(height: 25),

            const TextField(
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Interesses:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              children: [
                ActionChip(label: const Text('Mobile'), onPressed: () {}),
                ActionChip(label: const Text('Web'), onPressed: () {}),
                ActionChip(label: const Text('IA'), onPressed: () {}),
              ],
            ),

            const SizedBox(height: 40),

            ElevatedButton.icon(
              onPressed: () {
                String nomeAluno = _controladorNome.text;
                SnackBar snackBar = SnackBar(
                  content: Text('Cadastro de $nomeAluno enviado com sucesso!'),
                  backgroundColor: Colors.green,
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              },
              icon: const Icon(Icons.check),
              label: const Text('FINALIZAR CADASTRO'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Divider(height: 40, thickness: 2),
            const Text(
              'Últimos Alunos Cadastrados',
              style: 
              TextStyle(fontSize: 16,
              fontWeight:FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const CircleAvatar(
                backgroundImage: NetworkImage(
                  'https://imgs.search.brave.com/M9RE2x-qBWYeOq6l_4fS20wLRAfLC8AaXUEVkYbFEUc/rs:fit:0:180:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS50ZW5vci5jb20v/Y1JXNFM0WEdNZ01B/QUFBTS9hbmdyeS1l/bG1vLmdpZg.jpeg',
                ),
              ),
              title: const Text('Aluno Exemplo'),
              subtitle: const Text('Ciência da Computação'),
            ),

          ],
        ),
      ),
    );
  }
}


class SettingsPage extends StatelessWidget{
  const SettingsPage({super.key});
    @override
      Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Configurações'),
          backgroundColor: Colors.teal,
        ),
        backgroundColor: Colors.grey[200],
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Configurações!', 
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Color.fromARGB(198, 3, 25, 87),
                  fontSize: 50
                ),
              ),
              Icon(
                Icons.settings,
                size: 80,
                color: const Color.fromARGB(255, 63, 41, 41),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Voltar para o Início'),
              ),
            ],
          ),
        ),
      );
   }
}
