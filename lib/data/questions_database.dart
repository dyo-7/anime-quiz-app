import 'dart:math';
import 'package:material_ui/material_ui.dart';
import '../models/category_model.dart';
import '../models/question_model.dart';
import 'questions_characters_extra.dart';
import 'questions_famous_extra.dart';
import 'questions_quotes_extra.dart';

/// Internal ready-to-use database containing 80 diverse bilingual anime questions
/// (27 Famous Anime, 27 Guess the Character, 26 Complete the Quote),
/// balanced across Easy (26), Medium (28), and Hard (26) difficulties.
class QuestionsDatabase {
  QuestionsDatabase._();

  static const List<AnimeQuestion> allQuestions = [
    // -------------------------------------------------------------------------
    // Category 1: Famous Anime (أنميات شهيرة) — 7 questions
    // -------------------------------------------------------------------------
    AnimeQuestion(
      id: 'q1',
      category: QuizCategory.famousAnime,
      difficulty: QuestionDifficulty.easy,
      animeTitleAr: 'ون بيس',
      animeTitleEn: 'One Piece',
      questionAr: 'ما اسم فاكهة الشيطان التي أكلها مونكي دي لوفي في بداية رحلته؟',
      questionEn: 'What is the name of the Devil Fruit Monkey D. Luffy ate?',
      optionsAr: [
        'فاكهة المطاط (غومو غومو نو مي)',
        'فاكهة اللهب (ميرا ميرا نو مي)',
        'فاكهة الرعد (غورو غورو نو مي)',
        'فاكهة الظلام (يامي يامي نو مي)',
      ],
      optionsEn: [
        'Gum-Gum Fruit (Gomu Gomu no Mi)',
        'Flame-Flame Fruit (Mera Mera no Mi)',
        'Rumble-Rumble Fruit (Goro Goro no Mi)',
        'Dark-Dark Fruit (Yami Yami no Mi)',
      ],
      correctIndex: 0,
      explanationAr:
          'أكل لوفي فاكهة غومو غومو نو مي عن طريق الخطأ، مما حوّل جسده إلى مطاط مرن.',
      explanationEn:
          'Luffy accidentally ate the Gomu Gomu no Mi, turning his body into rubber.',
      icon: Icons.sailing_rounded,
      accentColor: Color(0xFFFF4D8D),
    ),
    AnimeQuestion(
      id: 'q2',
      category: QuizCategory.famousAnime,
      difficulty: QuestionDifficulty.easy,
      animeTitleAr: 'ناروتو',
      animeTitleEn: 'Naruto',
      questionAr: 'ما اسم القرية التي ينتمي إليها ناروتو أوزوماكي؟',
      questionEn: 'Which hidden village does Naruto Uzumaki belong to?',
      optionsAr: [
        'قرية الرمل المخفية',
        'قرية الورق المخفية (كونوها)',
        'قرية الضباب المخفية',
        'قرية السحاب المخفية',
      ],
      optionsEn: [
        'Hidden Sand Village (Sunagakure)',
        'Hidden Leaf Village (Konohagakure)',
        'Hidden Mist Village (Kirigakure)',
        'Hidden Cloud Village (Kumogakure)',
      ],
      correctIndex: 1,
      explanationAr:
          'ينتمي ناروتو إلى قرية الورق المخفية (كونوهاغاكوري) ويحلم بأن يصبح الهوكاغي.',
      explanationEn:
          'Naruto hails from Konohagakure, the Hidden Leaf Village, dreaming of becoming Hokage.',
      icon: Icons.cyclone_rounded,
      accentColor: Color(0xFFFF8E3C),
    ),
    AnimeQuestion(
      id: 'q3',
      category: QuizCategory.famousAnime,
      difficulty: QuestionDifficulty.medium,
      animeTitleAr: 'هجوم العمالقة',
      animeTitleEn: 'Attack on Titan',
      questionAr: 'ما اسم الفيلق المسؤول عن الاستكشاف خارج الأسوار في هجوم العمالقة؟',
      questionEn:
          'Which military regiment ventures outside the walls in Attack on Titan?',
      optionsAr: [
        'الشرطة العسكرية',
        'فيلق الحامية',
        'فيلق الاستطلاع',
        'الحرس الملكي',
      ],
      optionsEn: [
        'Military Police Brigade',
        'Garrison Regiment',
        'Scout Regiment (Survey Corps)',
        'Royal Guard',
      ],
      correctIndex: 2,
      explanationAr:
          'فيلق الاستطلاع يخرج لمواجهة العمالقة واكتشاف أسرار العالم خارج الأسوار، وشعاره أجنحة الحرية.',
      explanationEn:
          'The Scout Regiment wears the Wings of Freedom and explores beyond the walls.',
      icon: Icons.shield_rounded,
      accentColor: Color(0xFF00C896),
    ),
    AnimeQuestion(
      id: 'q4',
      category: QuizCategory.famousAnime,
      difficulty: QuestionDifficulty.easy,
      animeTitleAr: 'مذكرة الموت',
      animeTitleEn: 'Death Note',
      questionAr: 'ما اسم الشينيغامي الذي أسقط مذكرة الموت إلى عالم البشر؟',
      questionEn: 'Which Shinigami dropped the Death Note into the human world?',
      optionsAr: ['ريم', 'ريوك', 'سيدوه', 'ميدورا'],
      optionsEn: ['Rem', 'Ryuk', 'Sidoh', 'Midora'],
      correctIndex: 1,
      explanationAr:
          'أسقط ريوك مذكرته بدافع الملل، ووجدها لايت ياغامي ليشعل صراعاً ذهنياً أسطورياً.',
      explanationEn:
          'Ryuk dropped his Death Note out of boredom, where Light Yagami eventually found it.',
      icon: Icons.menu_book_rounded,
      accentColor: Color(0xFF7C4DFF),
    ),
    AnimeQuestion(
      id: 'q5',
      category: QuizCategory.famousAnime,
      difficulty: QuestionDifficulty.medium,
      animeTitleAr: 'قاتل الشياطين',
      animeTitleEn: 'Demon Slayer',
      questionAr: 'ما أسلوب التنفس الذي تعلّمه تانجيرو كامادو في البداية قبل إتقان هينوكامي كاغورا؟',
      questionEn:
          'Which Breathing Style did Tanjiro Kamado train in first?',
      optionsAr: [
        'تنفس الرعد',
        'تنفس اللهب',
        'تنفس الضباب',
        'تنفس الماء',
      ],
      optionsEn: [
        'Thunder Breathing',
        'Flame Breathing',
        'Mist Breathing',
        'Water Breathing',
      ],
      correctIndex: 3,
      explanationAr:
          'تدرب تانجيرو على يد ساكونجي أوروكوداكي وأتقن تنفس الماء ليصبح قاتل شياطين.',
      explanationEn:
          'Trained by Sakonji Urokodaki, Tanjiro mastered Water Breathing first.',
      icon: Icons.water_drop_rounded,
      accentColor: Color(0xFF00B4D8),
    ),
    AnimeQuestion(
      id: 'q6',
      category: QuizCategory.famousAnime,
      difficulty: QuestionDifficulty.medium,
      animeTitleAr: 'جوجوتسو كايسن',
      animeTitleEn: 'Jujutsu Kaisen',
      questionAr: 'كم إصبعاً يملك ملك اللعنات ريومين سوكونا في القصة؟',
      questionEn: 'How many cursed fingers does Ryomen Sukuna have in total?',
      optionsAr: ['12 إصبعاً', '15 إصبعاً', '20 إصبعاً', '24 إصبعاً'],
      optionsEn: ['12 fingers', '15 fingers', '20 fingers', '24 fingers'],
      correctIndex: 2,
      explanationAr:
          'تم ختم قوة سوكونا في 20 إصبعاً ملعوناً متفرقة في أنحاء اليابان.',
      explanationEn:
          'Sukuna’s immense power was sealed across 20 indestructible cursed fingers.',
      icon: Icons.local_fire_department_rounded,
      accentColor: Color(0xFFFF3B5C),
    ),
    AnimeQuestion(
      id: 'q7',
      category: QuizCategory.famousAnime,
      difficulty: QuestionDifficulty.hard,
      animeTitleAr: 'الخيميائي المعدني الكامل',
      animeTitleEn: 'Fullmetal Alchemist: Brotherhood',
      questionAr: 'ما هو القانون الأساسي للخيمياء في أنمي Fullmetal Alchemist؟',
      questionEn: 'What is the fundamental law of Alchemy in Fullmetal Alchemist?',
      optionsAr: [
        'التوازن الروحي المطلق',
        'التبادل المتكافئ',
        'انصهار العناصر الخمسة',
        'تضحية الروح الخالدة',
      ],
      optionsEn: [
        'Absolute Spiritual Balance',
        'Equivalent Exchange',
        'Five-Element Fusion',
        'Eternal Soul Tribute',
      ],
      correctIndex: 1,
      explanationAr:
          'ينص التبادل المتكافئ على أنه لا يمكن الحصول على شيء دون التضحية بشيء ذي قيمة مماثلة.',
      explanationEn:
          'Equivalent Exchange states that to obtain something, something of equal value must be lost.',
      icon: Icons.balance_rounded,
      accentColor: Color(0xFFFFD166),
    ),

    // -------------------------------------------------------------------------
    // Category 2: Guess the Character (خمن الشخصية) — 7 questions
    // -------------------------------------------------------------------------
    AnimeQuestion(
      id: 'q8',
      category: QuizCategory.guessCharacter,
      difficulty: QuestionDifficulty.easy,
      animeTitleAr: 'دراغون بول',
      animeTitleEn: 'Dragon Ball',
      questionAr:
          'أمير سايان فخور وقوي، كان عدواً في البداية ثم أصبح أقوى حليف لغوكو. من هو؟',
      questionEn:
          'A proud Saiyan prince who started as a rival before becoming Goku’s greatest ally. Who is he?',
      optionsAr: ['بيكولو', 'فيجيتا', 'ترانكس', 'برولي'],
      optionsEn: ['Piccolo', 'Vegeta', 'Trunks', 'Broly'],
      correctIndex: 1,
      explanationAr:
          'فيجيتا هو أمير السايان الذي تدفعه كبرياؤه باستمرار لتجاوز حدوده ومنافسة غوكو.',
      explanationEn:
          'Vegeta, the Prince of all Saiyans, constantly pushes past his limits to surpass Goku.',
      icon: Icons.bolt_rounded,
      accentColor: Color(0xFF00E5FF),
    ),
    AnimeQuestion(
      id: 'q9',
      category: QuizCategory.guessCharacter,
      difficulty: QuestionDifficulty.easy,
      animeTitleAr: 'هنتر x هنتر',
      animeTitleEn: 'Hunter x Hunter',
      questionAr:
          'فتى بشعر أبيض فضي من عائلة قتلة مأجورين، سريع كالبرق وأعز صديق لغون. من هو؟',
      questionEn:
          'A silver-haired boy from an assassin family who fights with lightning and is Gon’s best friend. Who is he?',
      optionsAr: ['كورابيكا', 'ليوريو', 'كيلوا زولديك', 'هيسوكا'],
      optionsEn: ['Kurapika', 'Leorio', 'Killua Zoldyck', 'Hisoka'],
      correctIndex: 2,
      explanationAr:
          'كيلوا زولديك ورث مهارات الاغتيال منذ طفولته ويستخدم قدرة النين الكهربائية.',
      explanationEn:
          'Killua Zoldyck trained as an assassin from birth and developed electricity-based Nen.',
      icon: Icons.flash_on_rounded,
      accentColor: Color(0xFF7C4DFF),
    ),
    AnimeQuestion(
      id: 'q10',
      category: QuizCategory.guessCharacter,
      difficulty: QuestionDifficulty.medium,
      animeTitleAr: 'جوجوتسو كايسن',
      animeTitleEn: 'Jujutsu Kaisen',
      questionAr:
          'معلم قوي جداً يرتدي عصابة على عينيه ويملك تقنية "اللانهاية" و"العينين الست". من هو؟',
      questionEn:
          'A blindfolded teacher known as the strongest sorcerer, wielding Limitless and Six Eyes. Who is he?',
      optionsAr: [
        'نانامي كينتو',
        'غوجو ساتورو',
        'سوغورو غيتو',
        'ميغومي فوشيغورو',
      ],
      optionsEn: [
        'Kento Nanami',
        'Satoru Gojo',
        'Suguru Geto',
        'Megumi Fushiguro',
      ],
      correctIndex: 1,
      explanationAr:
          'غوجو ساتورو هو أقوى مستخدم جوجوتسو في عصره ويشتهر بثقته الكبيرة وروح الدعابة.',
      explanationEn:
          'Satoru Gojo is the strongest jujutsu sorcerer of the modern era.',
      icon: Icons.visibility_off_rounded,
      accentColor: Color(0xFF00E5FF),
    ),
    AnimeQuestion(
      id: 'q11',
      category: QuizCategory.guessCharacter,
      difficulty: QuestionDifficulty.easy,
      animeTitleAr: 'سباي x فاميلي',
      animeTitleEn: 'Spy x Family',
      questionAr:
          'طفلة صغيرة تحب الفول السوداني وتستطيع قراءة أفكار الآخرين، ابنة لويد ويور بالتبني. من هي؟',
      questionEn:
          'A cute girl who loves peanuts, can read minds, and is adopted by Loid and Yor. Who is she?',
      optionsAr: ['آنيا فورجر', 'بيكي بلاكبيل', 'فيونا فروست', 'يور براير'],
      optionsEn: ['Anya Forger', 'Becky Blackbell', 'Fiona Frost', 'Yor Briar'],
      correctIndex: 0,
      explanationAr:
          'آنيا فورجر هي الطفلة التلباثية الوحيدة التي تعرف السر الحقيقي لعائلتها الجديدة.',
      explanationEn:
          'Anya Forger is a telepath and the only one in the family who knows everyone’s secret.',
      icon: Icons.favorite_rounded,
      accentColor: Color(0xFFFF4D8D),
    ),
    AnimeQuestion(
      id: 'q12',
      category: QuizCategory.guessCharacter,
      difficulty: QuestionDifficulty.medium,
      animeTitleAr: 'كود غياس',
      animeTitleEn: 'Code Geass',
      questionAr:
          'طالب عبقري وأمير منفي يرتدي قناعاً ويُعرف باسم "زيرو" ويحصل على قوة الطاعة المطلقة. من هو؟',
      questionEn:
          'An exiled genius prince masked as "Zero" who gains the power of absolute obedience. Who is he?',
      optionsAr: [
        'سوزاكو كوروروغي',
        'لولوش لامبيروج',
        'شنايزل إل بريطانيا',
        'لولو أوكابي',
      ],
      optionsEn: [
        'Suzaku Kururugi',
        'Lelouch Lamperouge',
        'Schneizel el Britannia',
        'Rintaro Okabe',
      ],
      correctIndex: 1,
      explanationAr:
          'لولوش استخدم ذكاءه الاستراتيجي وقوة الغياس لتحدي إمبراطورية بريطانيا.',
      explanationEn:
          'Lelouch used his unmatched intellect and the Geass to lead the Black Knights.',
      icon: Icons.masks_rounded,
      accentColor: Color(0xFFB388FF),
    ),
    AnimeQuestion(
      id: 'q13',
      category: QuizCategory.guessCharacter,
      difficulty: QuestionDifficulty.hard,
      animeTitleAr: 'سولو ليفلينغ',
      animeTitleEn: 'Solo Leveling',
      questionAr:
          'صياد من الرتبة E لُقّب بأضعف صياد في العالم قبل أن يصبح الوحيد القادر على رفع مستواه. من هو؟',
      questionEn:
          'An E-rank hunter called humanity’s weakest before becoming the only one who can level up. Who is he?',
      optionsAr: [
        'سونغ جين وو',
        'توماس أندريه',
        'غو غون هي',
        'بايك يون هو',
      ],
      optionsEn: [
        'Sung Jinwoo',
        'Thomas Andre',
        'Go Gunhee',
        'Baek Yoonho',
      ],
      correctIndex: 0,
      explanationAr:
          'بعد نجاته من الزنزانة المزدوجة، اختاره النظام ليصبح ملك الظلال سونغ جين وو.',
      explanationEn:
          'After surviving the Double Dungeon, Sung Jinwoo became the System’s sole Player.',
      icon: Icons.trending_up_rounded,
      accentColor: Color(0xFF6C63FF),
    ),
    AnimeQuestion(
      id: 'q14',
      category: QuizCategory.guessCharacter,
      difficulty: QuestionDifficulty.medium,
      animeTitleAr: 'ون بانش مان',
      animeTitleEn: 'One Punch Man',
      questionAr:
          'بطل أصلع يرتدي رداءً أصفر، هزم كل أعدائه بلكمة واحدة بعد تدريب يومي بسيط. من هو؟',
      questionEn:
          'A bald hero in a yellow suit who defeats every monster in a single punch. Who is he?',
      optionsAr: ['جينوس', 'كينغ', 'سايتاما', 'بانغ'],
      optionsEn: ['Genos', 'King', 'Saitama', 'Bang'],
      correctIndex: 2,
      explanationAr:
          'تدرب سايتاما لثلاث سنوات (100 تمرين ضغط وبطن وقرفصاء وجري 10 كم) فأصبح لا يُقهر.',
      explanationEn:
          'Saitama achieved overwhelming strength through an absurdly simple daily workout.',
      icon: Icons.sports_mma_rounded,
      accentColor: Color(0xFFFFD166),
    ),

    // -------------------------------------------------------------------------
    // Category 3: Complete the Quote (أكمل المقولة) — 6 questions
    // -------------------------------------------------------------------------
    AnimeQuestion(
      id: 'q15',
      category: QuizCategory.completeQuote,
      difficulty: QuestionDifficulty.easy,
      animeTitleAr: 'ون بيس',
      animeTitleEn: 'One Piece',
      questionAr: '«سأصبح ملك _______!» — مونكي دي لوفي',
      questionEn: '"I’m going to be King of the _______!" — Monkey D. Luffy',
      optionsAr: ['النينجا', 'القراصنة', 'البحرية', 'الشامان'],
      optionsEn: ['Ninjas', 'Pirates', 'Marines', 'Shamans'],
      correctIndex: 1,
      explanationAr:
          'الجملة الأشهر في ون بيس يرددها لوفي بفخر أمام كل عدو وصديق منذ الحلقة الأولى.',
      explanationEn:
          'Luffy’s iconic declaration echoes throughout the entire One Piece journey.',
      icon: Icons.format_quote_rounded,
      accentColor: Color(0xFFFF7A3D),
    ),
    AnimeQuestion(
      id: 'q16',
      category: QuizCategory.completeQuote,
      difficulty: QuestionDifficulty.easy,
      animeTitleAr: 'أكاديمية بطلي',
      animeTitleEn: 'My Hero Academia',
      questionAr: 'أكمل شعار أول مايت الشهير: «تجاوز حدودك! ______!»',
      questionEn: 'Complete All Might’s iconic motto: "Go beyond! ______!"',
      optionsAr: ['بلاس ألترا', 'بانكاي', 'راسينغان', 'كاميهاميها'],
      optionsEn: ['Plus Ultra', 'Bankai', 'Rasengan', 'Kamehameha'],
      correctIndex: 0,
      explanationAr:
          'شعار أكاديمية يو إيه وأول مايت هو "Plus Ultra" ويعني المضي أبعد من كل الحدود.',
      explanationEn:
          '"Plus Ultra!" is U.A. High School’s motto inspiring heroes to break past every limit.',
      icon: Icons.rocket_launch_rounded,
      accentColor: Color(0xFF00E676),
    ),
    AnimeQuestion(
      id: 'q17',
      category: QuizCategory.completeQuote,
      difficulty: QuestionDifficulty.medium,
      animeTitleAr: 'ناروتو',
      animeTitleEn: 'Naruto',
      questionAr: '«لن أتراجع عن كلمتي أبداً... هذا هو طريقي في _______!» — ناروتو',
      questionEn:
          '"I never go back on my word... that’s my _______ way!" — Naruto',
      optionsAr: ['الحياة', 'الشرف', 'النينجا', 'القتال'],
      optionsEn: ['life', 'honor', 'nindo / ninja', 'warrior'],
      correctIndex: 2,
      explanationAr:
          'هذه المقولة تلخص نيندو (طريق النينجا) الخاص بناروتو وإصراره الذي لا ينكسر.',
      explanationEn:
          'Naruto’s unforgettable nindo defines his determination throughout the series.',
      icon: Icons.auto_fix_high_rounded,
      accentColor: Color(0xFFFF8E3C),
    ),
    AnimeQuestion(
      id: 'q18',
      category: QuizCategory.completeQuote,
      difficulty: QuestionDifficulty.medium,
      animeTitleAr: 'مذكرة الموت',
      animeTitleEn: 'Death Note',
      questionAr: '«سآخذ رقاقة بطاطس... ثم _______!» — لايت ياغامي',
      questionEn: '"I’ll take a potato chip... and _______!" — Light Yagami',
      optionsAr: ['أرميها', 'أخفيها', 'أكسرها', 'آكلها'],
      optionsEn: ['toss it', 'hide it', 'crush it', 'eat it'],
      correctIndex: 3,
      explanationAr:
          'أحد أكثر المشاهد الدرامية طرافة وشهرة في تاريخ الأنمي حين خدع لايت كاميرات المراقبة.',
      explanationEn:
          'One of the most famously over-the-top dramatic lines in anime history.',
      icon: Icons.fastfood_rounded,
      accentColor: Color(0xFF7C4DFF),
    ),
    AnimeQuestion(
      id: 'q19',
      category: QuizCategory.completeQuote,
      difficulty: QuestionDifficulty.hard,
      animeTitleAr: 'طوكيو غول',
      animeTitleEn: 'Tokyo Ghoul',
      questionAr: 'أكمل السؤال الشهير الذي يطرحه كانيكي: «كم يساوي 1000 ناقص _______؟»',
      questionEn:
          'Complete the chilling question asked by Kaneki: "What is 1000 minus _______?"',
      optionsAr: ['3', '7', '9', '13'],
      optionsEn: ['3', '7', '9', '13'],
      correctIndex: 1,
      explanationAr:
          'كانيكي تعلّم عدّ "1000 ناقص 7" ليحافظ على وعيه، وأصبح الرقم رمزاً لا يُنسى في الأنمي.',
      explanationEn:
          'Counting down from 1000 by 7s became the haunting signature motif of Kaneki’s change.',
      icon: Icons.calculate_rounded,
      accentColor: Color(0xFFFF3B5C),
    ),
    AnimeQuestion(
      id: 'q20',
      category: QuizCategory.completeQuote,
      difficulty: QuestionDifficulty.hard,
      animeTitleAr: 'شتاينز جيت',
      animeTitleEn: 'Steins;Gate',
      questionAr: '«إل... ساي... _______!» — أوكابي رينتارو',
      questionEn: '"El... Psy... _______!" — Rintaro Okabe',
      optionsAr: ['كونغرو', 'بريميرو', 'فينتو', 'ألتيما'],
      optionsEn: ['Kongroo', 'Primero', 'Vento', 'Ultima'],
      correctIndex: 0,
      explanationAr:
          '"El Psy Kongroo" هي العبارة السرية التي ينهي بها العالم المجنون أوكابي اتصالاته دائماً.',
      explanationEn:
          '"El Psy Kongroo" is Rintaro Okabe’s iconic secret sign-off phrase.',
      icon: Icons.access_time_filled_rounded,
      accentColor: Color(0xFF00E5FF),
    ),

    // -------------------------------------------------------------------------
    // 60 Additional Diverse Questions (q21–q80)
    // -------------------------------------------------------------------------
    ...extraFamousAnimeQuestions,
    ...extraCharacterQuestions,
    ...extraQuoteQuestions,
  ];

  /// Returns questions filtered by category and optional difficulty.
  static List<AnimeQuestion> getByCategory(
    QuizCategory category, {
    QuestionDifficulty? difficulty,
    bool shuffle = true,
  }) {
    final list = allQuestions.where((q) {
      final matchesCategory =
          category == QuizCategory.all || q.category == category;
      final matchesDifficulty =
          difficulty == null || q.difficulty == difficulty;
      return matchesCategory && matchesDifficulty;
    }).toList();
    if (shuffle) {
      list.shuffle(Random());
    }
    return list;
  }

  /// Returns 5 deterministic questions for the Daily Challenge based on today's date
  /// (and optional difficulty filter).
  static List<AnimeQuestion> getDailyChallengeQuestions({
    QuestionDifficulty? difficulty,
  }) {
    final now = DateTime.now();
    final seed = now.year * 10000 +
        now.month * 100 +
        now.day +
        (difficulty?.index ?? 0) * 100000;
    final pool = allQuestions
        .where((q) => difficulty == null || q.difficulty == difficulty)
        .toList();
    pool.shuffle(Random(seed));
    return pool.take(5).toList();
  }

  static int countForCategory(
    QuizCategory category, {
    QuestionDifficulty? difficulty,
  }) {
    return allQuestions.where((q) {
      final matchesCategory =
          category == QuizCategory.all || q.category == category;
      final matchesDifficulty =
          difficulty == null || q.difficulty == difficulty;
      return matchesCategory && matchesDifficulty;
    }).length;
  }

  static int countForDifficulty(QuestionDifficulty difficulty) {
    return allQuestions.where((q) => q.difficulty == difficulty).length;
  }
}
