import 'dart:collection';
/// 1. Fonction pour convertir un nombre arabe en nombre romain
String arabeRomain(int nombre) {
  if (nombre <= 0) return "Invalide";

  // Map ordonnée des valeurs romaines (du plus grand au plus petit)
  final conversion = {
    1000: 'M', 900: 'CM', 500: 'D', 400: 'CD',
    100: 'C', 90: 'XC', 50: 'L', 40: 'XL',
    10: 'X', 9: 'IX', 5: 'V', 4: 'IV', 1: 'I'
  };

  String resultat = "";
  
  conversion.forEach((valeur, symbole) {
    while (nombre >= valeur) {
      resultat += symbole;
      nombre -= valeur;
    }
  });

  return resultat;
}

/// 2. Fonction pour convertir un nombre romain en nombre arabe
int romainArabe(String romain) {
  final valeurs = {
    'I': 1, 'V': 5, 'X': 10, 'L': 50,
    'C': 100, 'D': 500, 'M': 1000
  };

  int total = 0;
  int valeurPrecedente = 0;
  
  // On parcourt la chaîne de droite à gauche
  for (int i = romain.length - 1; i >= 0; i--) {
    int valeurActuelle = valeurs[romain[i].toUpperCase()] ?? 0;

    if (valeurActuelle < valeurPrecedente) {
      total -= valeurActuelle;
    } else {
      total += valeurActuelle;
    }
    valeurPrecedente = valeurActuelle;
  }

  return total;
}

/// 3. Fonction main avec test des deux fonctions
void main() {
  print("--- Test des fonctions de conversion ---");

  // Test Arabe -> Romain
  int nombreArabe = 2026;
  String resultatRomain = arabeRomain(nombreArabe);
  print("$nombreArabe en chiffres romains donne : $resultatRomain");

  // Test Romain -> Arabe
  String texteRomain = "MMXXVI";
  int resultatArabe = romainArabe(texteRomain);
  print("$texteRomain en chiffres arabes donne : $resultatArabe");

  // Quelques tests rapides supplémentaires
  print("\nTests rapides :");
  print("12 -> ${arabeRomain(12)} (Attendu: XII)");
  print("LII -> ${romainArabe('LII')} (Attendu: 52)");
}