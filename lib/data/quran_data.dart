// lib/data/quran_data.dart

class VerseData {
  final int number;
  final String arabic;
  final String french;
  final String? audioUrl;

  VerseData({
    required this.number,
    required this.arabic,
    required this.french,
    this.audioUrl,
  });
}

class SurahData {
  final int id;
  final String nameArabic;
  final String nameFrench;
  final String revelationPlace;
  final int verseCount;
  final List<VerseData> verses;

  SurahData({
    required this.id,
    required this.nameArabic,
    required this.nameFrench,
    required this.revelationPlace,
    required this.verseCount,
    required this.verses,
  });
}

class QuranData {
  // Données statiques pour les 8 sourates
  static final List<SurahData> sourates = [
    // Sourate 1 - Al-Fatiha
    SurahData(
      id: 1,
      nameArabic: 'الفاتحة',
      nameFrench: 'Al-Fatiha',
      revelationPlace: 'Mecquoise',
      verseCount: 7,
      verses: [
        VerseData(
          number: 1,
          arabic: 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
          french: 'Au nom d\'Allah, le Tout Miséricordieux, le Très Miséricordieux.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/001001.mp3',
        ),
        VerseData(
          number: 2,
          arabic: 'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ',
          french: 'Louange à Allah, Seigneur de l\'univers.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/001002.mp3',
        ),
        VerseData(
          number: 3,
          arabic: 'الرَّحْمَٰنِ الرَّحِيمِ',
          french: 'Le Tout Miséricordieux, le Très Miséricordieux.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/001003.mp3',
        ),
        VerseData(
          number: 4,
          arabic: 'مَالِكِ يَوْمِ الدِّينِ',
          french: 'Maître du Jour de la rétribution.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/001004.mp3',
        ),
        VerseData(
          number: 5,
          arabic: 'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ',
          french: 'C\'est Toi que nous adorons, et c\'est Toi dont nous implorons secours.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/001005.mp3',
        ),
        VerseData(
          number: 6,
          arabic: 'اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ',
          french: 'Guide-nous dans le droit chemin.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/001006.mp3',
        ),
        VerseData(
          number: 7,
          arabic: 'صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ',
          french: 'Le chemin de ceux que Tu as comblés de bienfaits, non pas de ceux qui ont encouru Ta colère, ni des égarés.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/001007.mp3',
        ),
      ],
    ),
    // Sourate 2 - Al-Baqarah
    SurahData(
      id: 2,
      nameArabic: 'البقرة',
      nameFrench: 'Al-Baqarah',
      revelationPlace: 'Médinoise',
      verseCount: 286,
      verses: [
        VerseData(
          number: 255,
          arabic: 'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ ۚ لَا تَأْخُذُهُ سِنَةٌ وَلَا نَوْمٌ ۚ لَهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ ۗ مَنْ ذَا الَّذِي يَشْفَعُ عِنْدَهُ إِلَّا بِإِذْنِهِ ۚ يَعْلَمُ مَا بَيْنَ أَيْدِيهِمْ وَمَا خَلْفَهُمْ ۖ وَلَا يُحِيطُونَ بِشَيْءٍ مِنْ عِلْمِهِ إِلَّا بِمَا شَاءَ ۚ وَسِعَ كُرْسِيُّهُ السَّمَاوَاتِ وَالْأَرْضَ ۖ وَلَا يَئُودُهُ حِفْظُهُمَا ۚ وَهُوَ الْعَلِيُّ الْعَظِيمُ',
          french: 'Allah ! Point de divinité que Lui, le Vivant, Celui qui subsiste par Lui-même (Al-Qayyum). Ni somnolence ni sommeil ne Le saisissent. A Lui appartient tout ce qui est dans les cieux et sur la terre. Qui peut intercéder auprès de Lui sans Sa permission ? Il connaît leur passé et leur futur. Ils n\'embrassent de Sa science que ce qu\'Il veut. Son Trône s\'étend sur les cieux et la terre, dont la garde ne Lui pèse aucunement. Et Il est le Très-Haut, le Très-Grand.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/002255.mp3',
        ),
      ],
    ),
    // Sourate 36 - Ya-Sin
    SurahData(
      id: 36,
      nameArabic: 'يس',
      nameFrench: 'Ya-Sin',
      revelationPlace: 'Mecquoise',
      verseCount: 83,
      verses: [
        VerseData(
          number: 1,
          arabic: 'يس',
          french: 'Ya-Sin.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/036001.mp3',
        ),
        VerseData(
          number: 2,
          arabic: 'وَالْقُرْآنِ الْحَكِيمِ',
          french: 'Par le Coran plein de sagesse !',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/036002.mp3',
        ),
        VerseData(
          number: 3,
          arabic: 'إِنَّكَ لَمِنَ الْمُرْسَلِينَ',
          french: 'Tu es certes du nombre des Messagers',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/036003.mp3',
        ),
        VerseData(
          number: 4,
          arabic: 'عَلَى صِرَاطٍ مُسْتَقِيمٍ',
          french: 'sur un chemin droit.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/036004.mp3',
        ),
        VerseData(
          number: 5,
          arabic: 'تَنزِيلَ الْعَزِيزِ الرَّحِيمِ',
          french: 'C\'est une révélation de la part du Tout-Puissant, du Très Miséricordieux.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/036005.mp3',
        ),
        VerseData(
          number: 6,
          arabic: 'لِتُنذِرَ قَوْمًا مَّا أُنذِرَ آبَاؤُهُمْ فَهُمْ غَافِلُونَ',
          french: 'Pour avertir un peuple dont les ancêtres n\'ont pas été avertis et qui sont donc insouciants.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/036006.mp3',
        ),
        VerseData(
          number: 7,
          arabic: 'لَقَدْ حَقَّ الْقَوْلُ عَلَىٰ أَكْثَرِهِمْ فَهُمْ لَا يُؤْمِنُونَ',
          french: 'La parole s\'est réalisée contre la plupart d\'entre eux : ils ne croiront pas.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/036007.mp3',
        ),
        VerseData(
          number: 8,
          arabic: 'إِنَّا جَعَلْنَا فِي أَعْنَاقِهِمْ أَغْلَالًا فَهِيَ إِلَى الْأَذْقَانِ فَهُم مُّقْمَحُونَ',
          french: 'Nous avons mis des entraves à leurs cous, et elles montent jusqu\'aux mentons. Ils ont donc la tête dressée.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/036008.mp3',
        ),
        VerseData(
          number: 9,
          arabic: 'وَجَعَلْنَا مِن بَيْنِ أَيْدِيهِمْ سَدًّا وَمِنْ خَلْفِهِمْ سَدًّا فَأَغْشَيْنَاهُمْ فَهُمْ لَا يُبْصِرُونَ',
          french: 'Et Nous avons mis devant eux une barrière et derrière eux une barrière, et Nous les avons recouverts d\'un voile : ils ne voient donc rien.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/036009.mp3',
        ),
        VerseData(
          number: 10,
          arabic: 'وَسَوَاءٌ عَلَيْهِمْ أَأَنذَرْتَهُمْ أَمْ لَمْ تُنذِرْهُمْ لَا يُؤْمِنُونَ',
          french: 'Que tu les avertisses ou que tu ne les avertisses pas, cela leur est égal : ils ne croiront pas.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/036010.mp3',
        ),
      ],
    ),
    // Sourate 55 - Ar-Rahman
    SurahData(
      id: 55,
      nameArabic: 'الرحمن',
      nameFrench: 'Ar-Rahman',
      revelationPlace: 'Mecquoise',
      verseCount: 78,
      verses: [
        VerseData(
          number: 1,
          arabic: 'الرَّحْمَٰنُ',
          french: 'Le Tout Miséricordieux.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/055001.mp3',
        ),
        VerseData(
          number: 2,
          arabic: 'عَلَّمَ الْقُرْآنَ',
          french: 'Il a enseigné le Coran.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/055002.mp3',
        ),
        VerseData(
          number: 3,
          arabic: 'خَلَقَ الْإِنسَانَ',
          french: 'Il a créé l\'homme.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/055003.mp3',
        ),
        VerseData(
          number: 4,
          arabic: 'عَلَّمَهُ الْبَيَانَ',
          french: 'Il lui a appris à s\'exprimer clairement.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/055004.mp3',
        ),
        VerseData(
          number: 5,
          arabic: 'الشَّمْسُ وَالْقَمَرُ بِحُسْبَانٍ',
          french: 'Le soleil et la lune [évoluent] selon un calcul [précis].',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/055005.mp3',
        ),
        VerseData(
          number: 6,
          arabic: 'وَالنَّجْمُ وَالشَّجَرُ يَسْجُدَانِ',
          french: 'Et les étoiles et les arbres se prosternent.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/055006.mp3',
        ),
        VerseData(
          number: 7,
          arabic: 'وَالسَّمَاءَ رَفَعَهَا وَوَضَعَ الْمِيزَانَ',
          french: 'Et quant au ciel, Il l\'a élevé et Il a établi la balance.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/055007.mp3',
        ),
        VerseData(
          number: 8,
          arabic: 'أَلَّا تَطْغَوْا فِي الْمِيزَانِ',
          french: 'Afin que vous ne transgressiez pas dans la pesée.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/055008.mp3',
        ),
        VerseData(
          number: 9,
          arabic: 'وَأَقِيمُوا الْوَزْنَ بِالْقِسْطِ وَلَا تُخْسِرُوا الْمِيزَانَ',
          french: 'Et donnez la juste mesure et ne faites pas de perte dans la pesée.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/055009.mp3',
        ),
        VerseData(
          number: 10,
          arabic: 'وَالْأَرْضَ وَضَعَهَا لِلْأَنَامِ',
          french: 'Et quant à la terre, Il l\'a mise pour les créatures.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/055010.mp3',
        ),
      ],
    ),
    // Sourate 67 - Al-Mulk
    SurahData(
      id: 67,
      nameArabic: 'الملك',
      nameFrench: 'Al-Mulk',
      revelationPlace: 'Mecquoise',
      verseCount: 30,
      verses: [
        VerseData(
          number: 1,
          arabic: 'تَبَارَكَ الَّذِي بِيَدِهِ الْمُلْكُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ',
          french: 'Béni soit Celui dans la main de Qui est la royauté, et Il est Omnipotent.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/067001.mp3',
        ),
        VerseData(
          number: 2,
          arabic: 'الَّذِي خَلَقَ الْمَوْتَ وَالْحَيَاةَ لِيَبْلُوَكُمْ أَيُّكُمْ أَحْسَنُ عَمَلًا ۚ وَهُوَ الْعَزِيزُ الْغَفُورُ',
          french: 'Celui qui a créé la mort et la vie afin de vous éprouver (et de savoir) lequel de vous agit le mieux. Et Il est le Puissant, le Pardonneur.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/067002.mp3',
        ),
        VerseData(
          number: 3,
          arabic: 'الَّذِي خَلَقَ سَبْعَ سَمَاوَاتٍ طِبَاقًا ۖ مَا تَرَى فِي خَلْقِ الرَّحْمَٰنِ مِنْ تَفَاوُتٍ ۖ فَارْجِعِ الْبَصَرَ هَلْ تَرَى مِنْ فُطُورٍ',
          french: 'Celui qui a créé sept cieux superposés sans que tu voies de disproportion dans la création du Tout Miséricordieux. Ramène le regard : y vois-tu une brèche ?',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/067003.mp3',
        ),
        VerseData(
          number: 4,
          arabic: 'ثُمَّ ارْجِعِ الْبَصَرَ كَرَّتَيْنِ يَنقَلِبْ إِلَيْكَ الْبَصَرُ خَاسِئًا وَهُوَ حَسِيرٌ',
          french: 'Puis, retourne ton regard à deux fois : le regard te reviendra humilié et frustré.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/067004.mp3',
        ),
        VerseData(
          number: 5,
          arabic: 'وَلَقَدْ زَيَّنَّا السَّمَاءَ الدُّنْيَا بِمَصَابِيحَ وَجَعَلْنَاهَا رُجُومًا لِّلشَّيَاطِينِ ۖ وَأَعْتَدْنَا لَهُمْ عَذَابَ السَّعِيرِ',
          french: 'Et Nous avons certainement embelli le ciel le plus proche avec des lampes [étoiles] et Nous en avons fait des projectiles pour les diables. Et Nous leur avons préparé le châtiment de la Fournaise.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/067005.mp3',
        ),
        VerseData(
          number: 6,
          arabic: 'وَلِلَّذِينَ كَفَرُوا بِرَبِّهِمْ عَذَابُ جَهَنَّمَ ۖ وَبِئْسَ الْمَصِيرُ',
          french: 'Et pour ceux qui ont mécru en leur Seigneur, le châtiment de l\'Enfer. Et quelle mauvaise destination !',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/067006.mp3',
        ),
        VerseData(
          number: 7,
          arabic: 'إِذَا أُلْقُوا فِيهَا سَمِعُوا لَهَا شَهِيقًا وَهِيَ تَفُورُ',
          french: 'Quand ils y seront jetés, ils en entendront un gémissement, tandis qu\'elle bouillonne,',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/067007.mp3',
        ),
        VerseData(
          number: 8,
          arabic: 'تَكَادُ تَمَيَّزُ مِنَ الْغَيْظِ ۖ كُلَّمَا أُلْقِيَ فِيهَا فَوْجٌ سَأَلَهُمْ خَزَنَتُهَا أَلَمْ يَأْتِكُمْ نَذِيرٌ',
          french: 'Peu s\'en faut qu\'elle n\'éclate de rage. Toutes les fois qu\'un groupe y est jeté, ses gardiens leur demandent : « Un avertisseur n\'est-il pas venu vers vous ? »',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/067008.mp3',
        ),
        VerseData(
          number: 9,
          arabic: 'قَالُوا بَلَىٰ قَدْ جَاءَنَا نَذِيرٌ فَكَذَّبْنَا وَقُلْنَا مَا نَزَّلَ اللَّهُ مِن شَيْءٍ إِنْ أَنتُمْ إِلَّا فِي ضَلَالٍ كَبِيرٍ',
          french: 'Ils diront : « Si, un avertisseur est venu vers nous, mais nous avons traité de mensonge et avons dit : Dieu n\'a rien fait descendre, vous n\'êtes que dans un grand égarement. »',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/067009.mp3',
        ),
        VerseData(
          number: 10,
          arabic: 'وَقَالُوا لَوْ كُنَّا نَسْمَعُ أَوْ نَعْقِلُ مَا كُنَّا فِي أَصْحَابِ السَّعِيرِ',
          french: 'Et ils diront : « Si nous avions écouté ou raisonné, nous ne serions pas parmi les gens de la Fournaise. »',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/067010.mp3',
        ),
      ],
    ),
    // Sourate 112 - Al-Ikhlas
    SurahData(
      id: 112,
      nameArabic: 'الإخلاص',
      nameFrench: 'Al-Ikhlas',
      revelationPlace: 'Mecquoise',
      verseCount: 4,
      verses: [
        VerseData(
          number: 1,
          arabic: 'قُلْ هُوَ اللَّهُ أَحَدٌ',
          french: 'Dis : Il est Allah, Unique.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/112001.mp3',
        ),
        VerseData(
          number: 2,
          arabic: 'اللَّهُ الصَّمَدُ',
          french: 'Allah, Le Seul, L\'Absolu.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/112002.mp3',
        ),
        VerseData(
          number: 3,
          arabic: 'لَمْ يَلِدْ وَلَمْ يُولَدْ',
          french: 'Il n\'a pas engendré et n\'a pas été engendré.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/112003.mp3',
        ),
        VerseData(
          number: 4,
          arabic: 'وَلَمْ يَكُن لَّهُ كُفُوًا أَحَدٌ',
          french: 'Et nul n\'est égal à Lui.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/112004.mp3',
        ),
      ],
    ),
    // Sourate 113 - Al-Falaq
    SurahData(
      id: 113,
      nameArabic: 'الفلق',
      nameFrench: 'Al-Falaq',
      revelationPlace: 'Mecquoise',
      verseCount: 5,
      verses: [
        VerseData(
          number: 1,
          arabic: 'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ',
          french: 'Dis : Je cherche refuge auprès du Seigneur de l\'aube naissante',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/113001.mp3',
        ),
        VerseData(
          number: 2,
          arabic: 'مِن شَرِّ مَا خَلَقَ',
          french: 'contre le mal des êtres qu\'Il a créés,',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/113002.mp3',
        ),
        VerseData(
          number: 3,
          arabic: 'وَمِن شَرِّ غَاسِقٍ إِذَا وَقَبَ',
          french: 'contre le mal de l\'obscurité quand elle s\'approfondit,',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/113003.mp3',
        ),
        VerseData(
          number: 4,
          arabic: 'وَمِن شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ',
          french: 'contre le mal de celles qui soufflent sur les nœuds,',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/113004.mp3',
        ),
        VerseData(
          number: 5,
          arabic: 'وَمِن شَرِّ حَاسِدٍ إِذَا حَسَدَ',
          french: 'et contre le mal de l\'envieux quand il envie.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/113005.mp3',
        ),
      ],
    ),
    // Sourate 114 - An-Nas
    SurahData(
      id: 114,
      nameArabic: 'الناس',
      nameFrench: 'An-Nas',
      revelationPlace: 'Mecquoise',
      verseCount: 6,
      verses: [
        VerseData(
          number: 1,
          arabic: 'قُلْ أَعُوذُ بِرَبِّ النَّاسِ',
          french: 'Dis : Je cherche refuge auprès du Seigneur des hommes,',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/114001.mp3',
        ),
        VerseData(
          number: 2,
          arabic: 'مَلِكِ النَّاسِ',
          french: 'Le Souverain des hommes,',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/114002.mp3',
        ),
        VerseData(
          number: 3,
          arabic: 'إِلَٰهِ النَّاسِ',
          french: 'La Divinité des hommes,',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/114003.mp3',
        ),
        VerseData(
          number: 4,
          arabic: 'مِن شَرِّ الْوَسْوَاسِ الْخَنَّاسِ',
          french: 'contre le mal du tentateur qui s\'efface,',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/114004.mp3',
        ),
        VerseData(
          number: 5,
          arabic: 'الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ',
          french: 'qui insuffle des mauvaises pensées dans les poitrines des hommes,',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/114005.mp3',
        ),
        VerseData(
          number: 6,
          arabic: 'مِنَ الْجِنَّةِ وَالنَّاسِ',
          french: '(venant) des djinns et des hommes.',
          audioUrl: 'https://download.quranicaudio.com/quran/abdullah_al_juhany/114006.mp3',
        ),
      ],
    ),
  ];

  static SurahData? getSurahById(int id) {
    try {
      return sourates.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }
}