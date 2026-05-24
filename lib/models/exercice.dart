class Exercice {
  const Exercice({
    required this.nom,
    required this.commentaire,
    required this.variation,
    required this.series,
    required this.repetitions,
    required this.chargeKg,
  });

  final String nom;
  final String commentaire;
  final String variation;
  final int series;
  final int repetitions;
  final int chargeKg;
}
