// lib/services/prophet/prophet_service.dart

class ProphetEvent {
  final String id;
  final String title;
  final String arabic;
  final String description;
  final String year;
  final String location;
  final String age;
  final String significance;
  final String emoji;
  final List<String> lessons;
  final String? quranVerse;
  final String? hadith;

  ProphetEvent({
    required this.id,
    required this.title,
    required this.arabic,
    required this.description,
    required this.year,
    required this.location,
    required this.age,
    required this.significance,
    required this.emoji,
    required this.lessons,
    this.quranVerse,
    this.hadith,
  });
}

class ProphetQuiz {
  final String id;
  final String question;
  final List<String> options;
  final int correctAnswer;
  final String category;
  final String explanation;

  ProphetQuiz({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.category,
    required this.explanation,
  });
}

class ProphetService {
  static final ProphetService _instance = ProphetService._internal();
  factory ProphetService() => _instance;
  ProphetService._internal();

  // ============================================================
  // ÉVÉNEMENTS DE LA VIE DU PROPHÈTE
  // ============================================================
  List<ProphetEvent> getEvents() {
    return [
      ProphetEvent(
        id: '1',
        title: 'Naissance du Prophète',
        arabic: 'مولد النبي',
        description: 'Le Prophète Muhammad ﷺ est né à La Mecque le 12 Rabi al-Awwal de l\'année de l\'Éléphant (570 après J.-C.). Il est né orphelin de père.',
        year: '570 après J.-C.',
        location: 'La Mecque',
        age: '0',
        significance: 'Naissance du dernier messager d\'Allah',
        emoji: '👶',
        lessons: [
          'La naissance du Prophète est une bénédiction pour l\'humanité',
          'Le Prophète est né orphelin, montrant que la valeur ne dépend pas des biens matériels',
          'Sa naissance a été annoncée par des signes miraculeux',
        ],
        quranVerse: 'لَقَدْ جَاءَكُمْ رَسُولٌ مِّنْ أَنفُسِكُمْ',
        hadith: 'Le Prophète ﷺ a dit : "Je suis la réponse à l\'invocation d\'Abraham et l\'annonce de Jésus."',
      ),
      ProphetEvent(
        id: '2',
        title: 'La Révélation (610 après J.-C.)',
        arabic: 'نزول الوحي',
        description: 'À l\'âge de 40 ans, le Prophète ﷺ reçut la première révélation dans la grotte de Hira, près de La Mecque. L\'ange Gabriel lui apparut et lui ordonna de lire.',
        year: '610 après J.-C.',
        location: 'Grotte de Hira, La Mecque',
        age: '40',
        significance: 'Début de la prophétie et de la révélation du Coran',
        emoji: '📖',
        lessons: [
          'La révélation commence par "Lis" (Iqra), soulignant l\'importance de la connaissance',
          'Le Prophète a été choisi pour transmettre le message d\'Allah',
          'La patience est essentielle dans les moments difficiles',
        ],
        quranVerse: 'اقْرَأْ بِاسْمِ رَبِّكَ الَّذِي خَلَقَ',
        hadith: 'Aïcha rapporte : "La révélation a commencé par des rêves véridiques."',
      ),
      ProphetEvent(
        id: '3',
        title: 'La Prédication publique',
        arabic: 'الدعوة العلنية',
        description: 'Trois ans après la révélation, le Prophète ﷺ commença à prêcher publiquement l\'Islam à La Mecque, invitant les gens à l\'unicité d\'Allah.',
        year: '613 après J.-C.',
        location: 'La Mecque',
        age: '43',
        significance: 'Début de la propagation ouverte de l\'Islam',
        emoji: '📢',
        lessons: [
          'Le Prophète a fait preuve de courage en prêchant malgré l\'opposition',
          'La persévérance dans la propagation de la vérité est essentielle',
          'Les premières années de l\'Islam ont été marquées par des épreuves',
        ],
        quranVerse: 'وَأَنذِرْ عَشِيرَتَكَ الْأَقْرَبِينَ',
        hadith: 'Le Prophète ﷺ a dit : "Allah ne m\'a pas envoyé pour être dur ni difficile, mais comme un enseignant."',
      ),
      ProphetEvent(
        id: '4',
        title: 'L\'Hégire (622 après J.-C.)',
        arabic: 'الهجرة',
        description: 'Le Prophète ﷺ émigra de La Mecque vers Médine en 622 après J.-C., marquant le début du calendrier islamique. Cette migration fut un tournant pour l\'Islam.',
        year: '622 après J.-C.',
        location: 'De La Mecque à Médine',
        age: '53',
        significance: 'Début du calendrier islamique et établissement de l\'État musulman',
        emoji: '🕌',
        lessons: [
          'L\'Hégire enseigne l\'importance de l\'abandon des biens pour la foi',
          'La confiance en Allah est essentielle dans les moments difficiles',
          'La communauté musulmane s\'est unie à Médine',
        ],
        quranVerse: 'إِلَّا تَنصُرُوهُ فَقَدْ نَصَرَهُ اللَّهُ',
        hadith: 'Le Prophète ﷺ a dit : "Celui qui émigre pour Allah et Son Messager, son émigration est pour Allah et Son Messager."',
      ),
      ProphetEvent(
        id: '5',
        title: 'La Conquête de La Mecque (630 après J.-C.)',
        arabic: 'فتح مكة',
        description: 'En 630 après J.-C., le Prophète ﷺ entra victorieusement à La Mecque avec une armée de 10 000 hommes. Il pardonna à ses ennemis et purifia la Kaaba des idoles.',
        year: '630 après J.-C.',
        location: 'La Mecque',
        age: '60',
        significance: 'Victoire du message islamique et retour à la Maison sacrée',
        emoji: '🕋',
        lessons: [
          'Le Prophète a fait preuve de clémence en pardonnant ses ennemis',
          'La conquête de La Mecque a montré la force de la foi',
          'Le Prophète a purifié la Kaaba de l\'idolâtrie',
        ],
        quranVerse: 'إِنَّ اللَّهَ يُدَافِعُ عَنِ الَّذِينَ آمَنُوا',
        hadith: 'Le Prophète ﷺ a dit : "Je suis le Prophète du pardon, le Prophète de la miséricorde."',
      ),
      ProphetEvent(
        id: '6',
        title: 'Le Pèlerinage d\'Adieu',
        arabic: 'حجة الوداع',
        description: 'En 632 après J.-C., le Prophète ﷺ effectua son dernier pèlerinage, prononçant un sermon historique où il résuma les enseignements de l\'Islam.',
        year: '632 après J.-C.',
        location: 'La Mecque',
        age: '63',
        significance: 'Dernier pèlerinage et sermon conclusif du Prophète',
        emoji: '🕋',
        lessons: [
          'Le sermon d\'Adieu est un résumé des enseignements de l\'Islam',
          'Le Prophète a souligné l\'égalité entre les hommes',
          'Ce sermon marque la fin de la mission prophétique',
        ],
        quranVerse: 'الْيَوْمَ أَكْمَلْتُ لَكُمْ دِينَكُمْ',
        hadith: 'Le Prophète ﷺ a dit : "Je vous laisse deux choses : le Livre d\'Allah et ma Sunna."',
      ),
      ProphetEvent(
        id: '7',
        title: 'La Mort du Prophète',
        arabic: 'وفاة النبي',
        description: 'Le Prophète Muhammad ﷺ est décédé le 12 Rabi al-Awwal 632 après J.-C. à Médine, à l\'âge de 63 ans. Sa mort fut une grande épreuve pour ses compagnons.',
        year: '632 après J.-C.',
        location: 'Médine',
        age: '63',
        significance: 'Fin de la vie terrestre du Prophète et début de l\'héritage spirituel',
        emoji: '💫',
        lessons: [
          'La mort du Prophète rappelle la brièveté de la vie',
          'Son héritage perdure à travers sa Sunna',
          'Le Prophète a accompli sa mission jusqu\'au bout',
        ],
        quranVerse: 'إِنَّا لِلَّهِ وَإِنَّا إِلَيْهِ رَاجِعُونَ',
        hadith: 'Le Prophète ﷺ a dit : "J\'ai laissé parmi vous ce qui vous empêchera de vous égarer tant que vous y tiendrez : le Livre d\'Allah."',
      ),
    ];
  }

  // ============================================================
  // QUIZ SUR LA VIE DU PROPHÈTE
  // ============================================================
  List<ProphetQuiz> getQuizzes() {
    return [
      ProphetQuiz(
        id: 'q1',
        question: 'Où est né le Prophète Muhammad ﷺ ?',
        options: ['Médine', 'La Mecque', 'Jérusalem', 'Le Caire'],
        correctAnswer: 1,
        category: 'Naissance',
        explanation: 'Le Prophète Muhammad ﷺ est né à La Mecque en 570 après J.-C.',
      ),
      ProphetQuiz(
        id: 'q2',
        question: 'À quel âge le Prophète ﷺ a-t-il reçu la première révélation ?',
        options: ['30 ans', '35 ans', '40 ans', '45 ans'],
        correctAnswer: 2,
        category: 'Révélation',
        explanation: 'Le Prophète Muhammad ﷺ a reçu la première révélation à l\'âge de 40 ans dans la grotte de Hira.',
      ),
      ProphetQuiz(
        id: 'q3',
        question: 'En quelle année a eu lieu l\'Hégire ?',
        options: ['610 après J.-C.', '622 après J.-C.', '630 après J.-C.', '632 après J.-C.'],
        correctAnswer: 1,
        category: 'Hégire',
        explanation: 'L\'Hégire a eu lieu en 622 après J.-C., marquant le début du calendrier islamique.',
      ),
      ProphetQuiz(
        id: 'q4',
        question: 'Combien d\'hommes accompagnaient le Prophète lors de la conquête de La Mecque ?',
        options: ['5 000', '8 000', '10 000', '15 000'],
        correctAnswer: 2,
        category: 'Conquête',
        explanation: 'Le Prophète ﷺ entra à La Mecque avec une armée de 10 000 hommes.',
      ),
      ProphetQuiz(
        id: 'q5',
        question: 'Quel est le nom du dernier pèlerinage du Prophète ﷺ ?',
        options: ['Pèlerinage du Sacrifice', 'Pèlerinage d\'Adieu', 'Pèlerinage du Prophète', 'Pèlerinage du Vendredi'],
        correctAnswer: 1,
        category: 'Pèlerinage',
        explanation: 'Le dernier pèlerinage du Prophète est appelé "Pèlerinage d\'Adieu" (Hajjat al-Wada\').',
      ),
      ProphetQuiz(
        id: 'q6',
        question: 'À quel âge le Prophète Muhammad ﷺ est-il décédé ?',
        options: ['60 ans', '61 ans', '63 ans', '65 ans'],
        correctAnswer: 2,
        category: 'Mort',
        explanation: 'Le Prophète Muhammad ﷺ est décédé à l\'âge de 63 ans à Médine.',
      ),
      ProphetQuiz(
        id: 'q7',
        question: 'Où le Prophète ﷺ a-t-il reçu la première révélation ?',
        options: ['La Kaaba', 'La grotte de Hira', 'La grotte de Thawr', 'La mosquée Al-Aqsa'],
        correctAnswer: 1,
        category: 'Révélation',
        explanation: 'Le Prophète a reçu la première révélation dans la grotte de Hira, près de La Mecque.',
      ),
      ProphetQuiz(
        id: 'q8',
        question: 'Quel est le nom de la bataille où le Prophète a dû fuir La Mecque ?',
        options: ['Badr', 'Uhud', 'Hégire', 'Le Fossé'],
        correctAnswer: 2,
        category: 'Hégire',
        explanation: 'L\'Hégire est le voyage du Prophète de La Mecque vers Médine, qui a eu lieu en 622 après J.-C.',
      ),
    ];
  }
}