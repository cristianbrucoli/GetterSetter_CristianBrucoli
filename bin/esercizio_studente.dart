import 'package:esercizio_studente/esercizio_studente.dart' as esercizio_studente;
import 'package:esercizio_studente/studente.dart';


// Funzione che calcola la media dei voti
double calcolaMedia(List<Studente> studenti) {
  double somma = 0;
  for (var s in studenti) {
    somma += s.voto;
  }
  return somma / studenti.length;
}


void main(List<String> arguments) {
  // Creo una lista di studenti
  List<Studente> studenti = [
    Studente('Marco', 8.5),
    Studente('Giulia', 7.0),
    Studente('Luca', 9.0),
  ];
   // Stampo i nomi e i voti
  print('Elenco studenti:');
  for (var s in studenti) {
    print('${s.nome} - Voto: ${s.voto}');
  }

  print('\nModifico il voto di Giulia...\n');
  studenti[1].voto = 8.0; // uso il setter per cambiare voto

  // Ristampo l’elenco aggiornato
  for (var s in studenti) {
    print('${s.nome} - Voto: ${s.voto}');
  }

  // Calcolo e stampo la media
  double media = calcolaMedia(studenti);
  print('\nLa media dei voti è: ${media.toStringAsFixed(2)}');
}
