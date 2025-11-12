class Studente {
  String _nome;
  double _voto;

  // Costruttore
  Studente(this._nome, this._voto);

  // Getter per nome
  String get nome => _nome;

  // Setter per nome
  set nome(String nuovoNome) {
    _nome = nuovoNome;
  }

  // Getter per voto
  double get voto => _voto;

  // Setter per voto (controllo che sia tra 0 e 10)
  set voto(double nuovoVoto) {
    if (nuovoVoto >= 0 && nuovoVoto <= 10) {
      _voto = nuovoVoto;
    } else {
      print('Voto non valido! Deve essere tra 0 e 10.');
    }
  }

  @override
  String toString() {
    return 'Studente: $_nome, Voto: $_voto';
  }
}