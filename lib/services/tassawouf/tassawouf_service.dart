// lib/services/tassawouf/tassawouf_service.dart

class SpiritualStation {
  final String id;
  final String title;
  final String arabic;
  final String description;
  final String keyVerse;
  final String keyHadith;
  final List<String> practicalSteps;
  final String level;
  final String emoji;

  SpiritualStation({
    required this.id,
    required this.title,
    required this.arabic,
    required this.description,
    required this.keyVerse,
    required this.keyHadith,
    required this.practicalSteps,
    required this.level,
    required this.emoji,
  });
}

class HeartDisease {
  final String id;
  final String name;
  final String arabic;
  final String description;
  final List<String> symptoms;
  final String remedy;
  final String emoji;

  HeartDisease({
    required this.id,
    required this.name,
    required this.arabic,
    required this.description,
    required this.symptoms,
    required this.remedy,
    required this.emoji,
  });
}

class TassawoufService {
  static final TassawoufService _instance = TassawoufService._internal();
  factory TassawoufService() => _instance;
  TassawoufService._internal();

  // ============================================================
  // STATIONS SPIRITUELLES
  // ============================================================
  List<SpiritualStation> getSpiritualStations() {
    return [
      SpiritualStation(
        id: '1',
        title: 'Le Repentir',
        arabic: 'التوبة',
        description: 'Le repentir (Tawba) est le retour vers Allah après avoir commis un péché. C\'est la première station du chemin spirituel.',
        keyVerse: 'وَتُوبُوا إِلَى اللَّهِ جَمِيعًا أَيُّهَ الْمُؤْمِنُونَ لَعَلَّكُمْ تُفْلِحُونَ',
        keyHadith: 'Le Prophète ﷺ a dit : "Celui qui se repent avant que le soleil ne se lève à l\'ouest, Allah lui pardonnera."',
        practicalSteps: [
          'Reconnaître le péché et ses conséquences',
          'Ressentir un regret sincère',
          'Cesser immédiatement le péché',
          'Avoir la ferme résolution de ne pas revenir',
          'Réparer les torts causés aux autres',
        ],
        level: 'Débutant',
        emoji: '🔄',
      ),
      SpiritualStation(
        id: '2',
        title: 'La Patience',
        arabic: 'الصبر',
        description: 'La patience (Sabr) est la capacité à supporter les difficultés sans se plaindre, avec confiance en Allah.',
        keyVerse: 'إِنَّ اللَّهَ مَعَ الصَّابِرِينَ',
        keyHadith: 'Le Prophète ﷺ a dit : "La patience est une lumière."',
        practicalSteps: [
          'Accepter les décrets d\'Allah avec sérénité',
          'Chercher l\'aide d\'Allah dans les moments difficiles',
          'Rappeler les récompenses promises aux patients',
          'Pratiquer la patience dans les petites choses',
        ],
        level: 'Intermédiaire',
        emoji: '🌊',
      ),
      SpiritualStation(
        id: '3',
        title: 'La Gratitude',
        arabic: 'الشكر',
        description: 'La gratitude (Shukr) est la reconnaissance des bienfaits d\'Allah et leur utilisation pour Lui plaire.',
        keyVerse: 'لَئِن شَكَرْتُمْ لَأَزِيدَنَّكُمْ',
        keyHadith: 'Le Prophète ﷺ priait la nuit jusqu\'à ce que ses pieds enflent. On lui demanda : "Pourquoi fais-tu cela alors que tes péchés sont pardonnés ?" Il répondit : "Ne serais-je pas un serviteur reconnaissant ?"',
        practicalSteps: [
          'Reconnaître les bienfaits d\'Allah quotidiennement',
          'Utiliser ses bienfaits pour obéir à Allah',
          'Exprimer sa gratitude par les paroles',
          'Partager ses bienfaits avec les autres',
        ],
        level: 'Intermédiaire',
        emoji: '🙏',
      ),
      SpiritualStation(
        id: '4',
        title: 'La Confiance en Allah',
        arabic: 'التوكل',
        description: 'La confiance (Tawakkul) consiste à s\'appuyer sur Allah après avoir pris les moyens nécessaires.',
        keyVerse: 'وَمَن يَتَوَكَّلْ عَلَى اللَّهِ فَهُوَ حَسْبُهُ',
        keyHadith: 'Le Prophète ﷺ a dit : "Si vous aviez une confiance parfaite en Allah, Il vous nourrirait comme Il nourrit les oiseaux."',
        practicalSteps: [
          'Prendre les moyens nécessaires',
          'Remettre le résultat entre les mains d\'Allah',
          'Se libérer de l\'anxiété du futur',
          'Croire fermement en la promesse d\'Allah',
        ],
        level: 'Avancé',
        emoji: '🤲',
      ),
      SpiritualStation(
        id: '5',
        title: 'La Crainte et l\'Espérance',
        arabic: 'الخوف والرجاء',
        description: 'Équilibrer la crainte du châtiment d\'Allah et l\'espoir en Sa miséricorde.',
        keyVerse: 'يَدْعُونَ رَبَّهُمْ خَوْفًا وَطَمَعًا',
        keyHadith: 'Le Prophète ﷺ a dit : "Si un serviteur connaissait les tourments d\'Allah, personne n\'aurait espoir en Son Paradis. Et s\'il connaissait Sa miséricorde, personne ne désespérerait de Son pardon."',
        practicalSteps: [
          'Se rappeler constamment d\'Allah',
          'Craindre Allah dans les moments d\'aisance',
          'Espérer en Allah dans les moments difficiles',
          'Équilibrer la crainte et l\'espoir',
        ],
        level: 'Avancé',
        emoji: '⚖️',
      ),
      SpiritualStation(
        id: '6',
        title: 'L\'Amour d\'Allah',
        arabic: 'محبة الله',
        description: 'L\'amour (Mahaba) est le but ultime du chemin spirituel, c\'est le désir profond de rencontrer Allah.',
        keyVerse: 'يُحِبُّهُمْ وَيُحِبُّونَهُ',
        keyHadith: 'Le Prophète ﷺ a dit : "Il y a trois choses qui font goûter la douceur de la foi : aimer Allah et Son Prophète plus que tout..."',
        practicalSteps: [
          'Se rappeler constamment d\'Allah',
          'Suivre la Sunna du Prophète',
          'Se repentir et demander pardon',
          'Faire de bonnes actions avec sincérité',
          'Méditer sur les Noms et Attributs d\'Allah',
        ],
        level: 'Avancé',
        emoji: '❤️',
      ),
    ];
  }

  // ============================================================
  // MALADIES DU CŒUR
  // ============================================================
  List<HeartDisease> getHeartDiseases() {
    return [
      HeartDisease(
        id: '1',
        name: 'L\'Orgueil',
        arabic: 'الكبر',
        description: 'L\'orgueil est la maladie la plus dangereuse du cœur. C\'est se croire supérieur aux autres et refuser la vérité.',
        symptoms: [
          'Ne pas accepter les conseils',
          'Mépriser les autres',
          'Aimer être loué constamment',
          'Avoir du mal à s\'excuser',
        ],
        remedy: 'Se rappeler que tout vient d\'Allah. S\'humilier devant Lui. Se souvenir de Sa grandeur et de notre petitesse.',
        emoji: '😤',
      ),
      HeartDisease(
        id: '2',
        name: 'La Jalousie',
        arabic: 'الحسد',
        description: 'La jalousie est la haine du bien qu\'Allah a accordé aux autres.',
        symptoms: [
          'Détester voir les autres réussir',
          'Se réjouir du malheur des autres',
          'Se comparer constamment',
          'Ne pas être satisfait de son sort',
        ],
        remedy: 'Prier pour les autres. Reconnaître qu\'Allah donne à chacun ce qu\'Il veut. Apprendre à être content de son sort.',
        emoji: '👀',
      ),
      HeartDisease(
        id: '3',
        name: 'L\'Hypocrisie',
        arabic: 'النفاق',
        description: 'L\'hypocrisie est le fait de montrer une chose et d\'en cacher une autre, surtout en matière de foi.',
        symptoms: [
          'Mentir fréquemment',
          'Trahir les promesses',
          'Tromper les autres',
          'Avoir deux visages',
        ],
        remedy: 'La sincérité dans toutes les actions. Vérifier ses intentions. Être cohérent dans ses paroles et ses actes.',
        emoji: '🎭',
      ),
      HeartDisease(
        id: '4',
        name: 'La Colère',
        arabic: 'الغضب',
        description: 'La colère est une force qui peut nous faire perdre le contrôle et commettre des erreurs.',
        symptoms: [
          'S\'énerver pour des choses futiles',
          'Dire des paroles blessantes',
          'Agir de façon impulsive',
          'Devenir violent',
        ],
        remedy: 'Apprendre à se taire en colère. Chercher refuge en Allah. Faire les ablutions. Sortir de l\'endroit de la colère.',
        emoji: '😡',
      ),
      HeartDisease(
        id: '5',
        name: 'L\'Amour du Monde',
        arabic: 'حب الدنيا',
        description: 'L\'attachement excessif aux plaisirs matériels qui détourne de l\'au-delà.',
        symptoms: [
          'Cours après les biens matériels',
          'Négliger les obligations religieuses',
          'Être avare',
          'Penser constamment aux richesses',
        ],
        remedy: 'Se rappeler de la brièveté de la vie. Prioriser l\'au-delà. Faire des aumônes. Être content du peu.',
        emoji: '💰',
      ),
      HeartDisease(
        id: '6',
        name: 'Le Désespoir',
        arabic: 'اليأس',
        description: 'Le désespoir est la perte de confiance en la miséricorde d\'Allah.',
        symptoms: [
          'Penser qu\'Allah ne peut pas pardonner',
          'Abandonner la prière',
          'Perdre espoir dans le futur',
          'Se sentir déprimé',
        ],
        remedy: 'Se rappeler que la miséricorde d\'Allah est infinie. Se souvenir des histoires de repentir. Faire des invocations.',
        emoji: '😔',
      ),
    ];
  }

  // ============================================================
  // EXERCICES SPIRITUELS
  // ============================================================
  List<Map<String, dynamic>> getSpiritualExercises() {
    return [
      {
        'id': '1',
        'title': 'Méditation sur un Nom d\'Allah',
        'arabic': 'التفكر في اسم الله',
        'description': 'Choisir un Nom d\'Allah et méditer sur sa signification profonde.',
        'duration': '15 min',
        'steps': [
          'S\'asseoir dans un endroit calme',
          'Choisir un Nom d\'Allah (ex: Ar-Rahman)',
          'Répéter ce Nom en méditant sur son sens',
          'Réfléchir à comment l\'appliquer dans sa vie',
        ],
        'emoji': '🧘',
      },
      {
        'id': '2',
        'title': 'Journal de Gratitude',
        'arabic': 'يوميات الشكر',
        'description': 'Noter chaque jour 3 bienfaits d\'Allah pour lesquels on est reconnaissant.',
        'duration': '10 min',
        'steps': [
          'Prendre un carnet',
          'Écrire 3 bienfaits du jour',
          'Réfléchir à leur importance',
          'Remercier Allah pour ces bienfaits',
        ],
        'emoji': '📝',
      },
      {
        'id': '3',
        'title': 'Examen de Conscience',
        'arabic': 'محاسبة النفس',
        'description': 'Faire un bilan journalier de ses actions et intentions.',
        'duration': '10 min',
        'steps': [
          'S\'asseoir calmement',
          'Revoir ses actions de la journée',
          'Identifier les bonnes actions',
          'Repérer les mauvaises actions',
          'Se repentir des mauvaises',
        ],
        'emoji': '🔍',
      },
      {
        'id': '4',
        'title': 'Silence Méditatif',
        'arabic': 'الصمت التأملي',
        'description': 'Passer un moment dans le silence pour écouter son cœur et se rapprocher d\'Allah.',
        'duration': '20 min',
        'steps': [
          'Trouver un endroit calme',
          'Adopter une posture confortable',
          'Fermer les yeux',
          'Se concentrer sur sa respiration',
          'Écouter son cœur',
        ],
        'emoji': '🤫',
      },
    ];
  }
}