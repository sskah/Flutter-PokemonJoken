// Pokemon Screen principal: A Screen é Stateful pois ela que é a responsável por renderizar os componentes e aguardar o resultados das operações de function para apresentar o resultado
import 'package:flutter/material.dart';

class JokenPokemonScreen extends StatefulWidget {
  const JokenPokemonScreen({super.key});

  @override
  State<JokenPokemonScreen> createState() => _JokenPokemonScreenState();
}

class _JokenPokemonScreenState extends State<JokenPokemonScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold( // Scaffold serve para trazer pré configuração de estilização
      backgroundColor: Colors.orange[50],
      body: SafeArea(
        child: Column(
          children: const [
            // Cabeçalho
            PokemonHeader(),
            // Batalha
            Expanded(child: Placeholder()),
            // Footer
            Expanded(flex: 2, child: PokemonFooter(),)
          ],
        ),
      ),
    );
  }
}

// Componente Stateless não muda de estado
// Componente de Stateful muda de estado
// Os componentes são "peças" para serem encaixadas na aplicação. A Screen possui estado pois
// apresenta quais são os componentes selecionados pelo usuário

// Main: Responsável pela execução do app.
void main() {
 runApp(const JokePokemonApp()); 
}

class JokePokemonApp extends StatelessWidget {
  const JokePokemonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "JokenPokemon",
      theme: ThemeData(useMaterial3: true), // O ThemeData é um método para personalizar o tema da página, podendo ser customizável como LightTheme, DarkTheme. Dependendo da versão tem componentes mais modernos do google.
      home: const JokenPokemonScreen(),
    );
  }
}

// Componentes

// Logo
class PokemonLogo extends StatelessWidget {
  const PokemonLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Image.asset("images/logo_pokemon.png", height: 200),
    );
  }
}

// Header

class PokemonHeader extends StatelessWidget {
  const PokemonHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const PokemonLogo();
  }
}

// Footer 

class PokemonFooter extends StatelessWidget {
  const PokemonFooter({
    super.key,
    required this.pokemons,
    this.playerChoice,
    required this.onSelected
    });

  final List<Pokemon> pokemons;
  final Pokemon? playerChoice;
  final Function(Pokemon) onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            "Faça a sua jogada de mestre",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Row(
            children: pokemons.map((p) {
              return Expanded(
                child: PokemonOption(
                  selected: playerChoice == p, 
                  pokemon: p, 
                  onSelected: (pokemon) => onSelected(p)
                ),
              );
            }).toList(),
          ),
        ],
      )
    );
  }
}

// Classe Pokemon

class Pokemon {
  final String name;
  final String imagePath;

  Pokemon(
    {
      required this.name,
      required this.imagePath
    }
  );
}

// Pokemon Card
class PokemonCard extends StatelessWidget {
  
  const PokemonCard({
      super.key,
      required this.pokemon,
      required this.playerName,
      required this.mirror
    });

  final Pokemon? pokemon; // o ? significa que essa váriavel não pode ser nula.
  final String playerName;
  final bool mirror;

  @override
  Widget build(BuildContext context){
    return Column(
      mainAxisAlignment: MainAxisAlignment.center, // Define o alinhamento dos componentes
      children: [
        Flexible(
          flex: 3,
          child: Transform(
            alignment: Alignment.center,
            transform: Matrix4.rotationY(mirror ? 3.14159 : 0),
            child: Image.asset(pokemon!.imagePath, fit: BoxFit.contain),
          ),
        ),

        const SizedBox(height: 4),
        Text(
          pokemon!.name,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(playerName)
      ],

    );
  }
}

// Card de batalha inicial

class BattleEmptyState extends StatelessWidget {
  const BattleEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.catching_pokemon, size: 80, color: Colors.red),
          SizedBox(height: 16),
          Text(
            "Escolha o seu Pokémon para iniciar a batalha!",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          )
        ],
      ),
    );
  }
}

// Resultado da batalha Card

class BattleResult extends StatelessWidget {
  final String result;
  const BattleResult({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12),
      child: Text(
          result,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.red),
        ),
    );
  }
}

// Visualização da Batalha para apresentar os pokemons e o resultado 

class BattleView extends StatelessWidget {
  const BattleView({
    super.key,
    required this.playerPokemon,
    required this.enemyPokemon,
    required this.result
    });

  final Pokemon playerPokemon;
  final Pokemon? enemyPokemon;
  final String result;


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Row(
            children: [
              Expanded(child: PokemonCard(pokemon: playerPokemon, playerName: "Jogador", mirror: false)),
              Expanded(child: PokemonCard(pokemon: enemyPokemon, playerName: "Computador", mirror: true))
            ],
          ),
        ),
        BattleResult(result: result)
      ],
    );
  }
}

// Battle Arena

class BattleArena extends StatelessWidget {
  const BattleArena({
    super.key,
    required this.playerPokemon,
    required this.enemyPokemon,
    required this.result
    });

    final Pokemon? playerPokemon;
    final Pokemon? enemyPokemon;
    final String result;

  @override
  Widget build(BuildContext context) {
    if(playerPokemon == null){
      return const BattleEmptyState();
    }

    return BattleView(
      playerPokemon: playerPokemon!,
      enemyPokemon: enemyPokemon,
      result: result);

  }
}

// Botão de escolha do Pokemon
class PokemonOption extends StatelessWidget {
  final bool selected;
  final Pokemon pokemon;
  final Function(Pokemon) onSelected;
  
  const PokemonOption({
    super.key,
    required this.selected,
    required this.pokemon,
    required this.onSelected
    });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onSelected(pokemon),
      child: Column(
        children: [
          Image.asset(
            selected ? "images/pokeball_selected.png" : "images/pokeball_unselected.png",
            width: 40, height: 40,
          ),
          const SizedBox(height: 4),
          Text(pokemon.name, style: const TextStyle(fontSize: 18))
        ],
      ),
    );
  }
}

