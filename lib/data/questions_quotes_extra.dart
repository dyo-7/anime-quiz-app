import 'package:material_ui/material_ui.dart';
import '../models/category_model.dart';
import '../models/question_model.dart';

/// 20 new Complete the Quote questions (q61–q80): 6 Easy, 6 Medium, 8 Hard.
const List<AnimeQuestion> extraQuoteQuestions = [
  // Easy (6)
  AnimeQuestion(
    id: 'q61',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.easy,
    animeTitleAr: 'هجوم العمالقة',
    animeTitleEn: 'Attack on Titan',
    questionAr: 'شعار فيلق الاستطلاع الشهير: «قدّموا _______!» (شينزو وو ساساغيو!)',
    questionEn: 'Complete the Scout Regiment battle cry: "Dedicate your _______!"',
    optionsAr: ['أسلحتكم', 'قلوبكم', 'دروعكم', 'خيولكم'],
    optionsEn: ['weapons', 'hearts', 'shields', 'horses'],
    correctIndex: 1,
    explanationAr:
        '"شينزو وو ساساغيو!" تعني قدّموا قلوبكم من أجل حرية البشرية.',
    explanationEn:
        '"Shinzou wo Sasageyo!" means "Dedicate your hearts!" and rallies the Scouts.',
    icon: Icons.favorite_rounded,
    accentColor: Color(0xFF00C896),
  ),
  AnimeQuestion(
    id: 'q62',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.easy,
    animeTitleAr: 'دراغون بول',
    animeTitleEn: 'Dragon Ball',
    questionAr: 'أكمل اسم الضربة الأيقونية لغوكو: «كامي... هامي... _______!»',
    questionEn: 'Complete Goku’s signature energy wave: "Kame... hame... _______!"',
    optionsAr: ['ها!', 'فاير!', 'بوم!', 'نو!'],
    optionsEn: ['HA!', 'FIRE!', 'BOOM!', 'NO!'],
    correctIndex: 0,
    explanationAr:
        'تعلّم غوكو تقنية كاميهاميها من المعلم روشي وأصبحت رمز الأنمي الأشهر في العالم.',
    explanationEn:
        'Taught by Master Roshi, the Kamehameha is the most iconic attack in anime history.',
    icon: Icons.flash_on_rounded,
    accentColor: Color(0xFF00E5FF),
  ),
  AnimeQuestion(
    id: 'q63',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.easy,
    animeTitleAr: 'بوكيمون',
    animeTitleEn: 'Pokémon',
    questionAr: 'شعار بوكيمون الخالد: «يجب أن أمسك _______!»',
    questionEn: 'Complete the classic Pokémon tagline: "Gotta catch _______!"',
    optionsAr: ['أقواها', 'نصفها', 'بها جميعاً', 'أندرها'],
    optionsEn: ['the strongest', 'half of them', '’em all', 'the rarest'],
    correctIndex: 2,
    explanationAr:
        'عبارة "Gotta Catch ’Em All" رافقت سلسلة بوكيمون منذ انطلاقتها الأولى.',
    explanationEn:
        '"Gotta Catch ’Em All!" has been the franchise’s iconic slogan from day one.',
    icon: Icons.catching_pokemon_rounded,
    accentColor: Color(0xFFFFD166),
  ),
  AnimeQuestion(
    id: 'q64',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.easy,
    animeTitleAr: 'ناروتو',
    animeTitleEn: 'Naruto',
    questionAr: 'أكمل الترجمة الشهيرة للازمة ناروتو «داتيبايو!»: «_______!»',
    questionEn: 'Complete Naruto’s famous catchphrase: "Believe _______!"',
    optionsAr: ['توقفوا!', 'صدّقوا ذلك!', 'انتظروا!', 'اهربوا!'],
    optionsEn: ['him', 'it', 'us', 'them'],
    correctIndex: 1,
    explanationAr:
        '"Believe it!" هي الترجمة الشهيرة للازمة ناروتو اليابانية "داتيبايو!".',
    explanationEn:
        '"Believe it!" is the classic English rendering of Naruto’s iconic "Dattebayo!"',
    icon: Icons.sentiment_very_satisfied_rounded,
    accentColor: Color(0xFFFF8E3C),
  ),
  AnimeQuestion(
    id: 'q65',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.easy,
    animeTitleAr: 'دراغون بول Z',
    animeTitleEn: 'Dragon Ball Z',
    questionAr: 'أكمل الجملة الشهيرة لفيجيتا: «مستوى قوته أكثر من _______!»',
    questionEn: 'Complete Vegeta’s viral line: "It’s over _______!"',
    optionsAr: ['1000', '5000', '9000', '100000'],
    optionsEn: ['1,000', '5,000', '9,000', '100,000'],
    correctIndex: 2,
    explanationAr:
        'في الدبلجة الإنجليزية صرخ فيجيتا: "It’s over 9000!" لتصبح من أشهر ميمز الإنترنت.',
    explanationEn:
        'Vegeta crushing his scouter while shouting "It’s over 9,000!" became a legendary meme.',
    icon: Icons.trending_up_rounded,
    accentColor: Color(0xFFFF4D8D),
  ),
  AnimeQuestion(
    id: 'q66',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.easy,
    animeTitleAr: 'سباي x فاميلي',
    animeTitleEn: 'Spy x Family',
    questionAr: 'أكمل صرخة الحماس اللطيفة لآنيا فورجر: «واكو _______!»',
    questionEn: 'Complete Anya Forger’s excited catchphrase: "Waku _______!"',
    optionsAr: ['بوكو', 'واكو', 'نوكو', 'بينكو'],
    optionsEn: ['Poku', 'Waku', 'Noku', 'Pinku'],
    correctIndex: 1,
    explanationAr:
        'تقول آنيا "واكو واكو!" عندما تشعر بالحماس الشديد تجاه مغامرات التجسس.',
    explanationEn:
        '"Waku waku!" is Anya’s adorable way of expressing excitement.',
    icon: Icons.star_rounded,
    accentColor: Color(0xFFFF4D8D),
  ),

  // Medium (6)
  AnimeQuestion(
    id: 'q67',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.medium,
    animeTitleAr: 'ناروتو',
    animeTitleEn: 'Naruto',
    questionAr:
        '«من يخالف القواعد حثالة، لكن من يتخلى عن أصدقائه _______!» — كاكاشي',
    questionEn:
        '"Those who break the rules are scum, but those who abandon their friends are _______!" — Kakashi',
    optionsAr: ['أضعف منهم', 'أسوأ من الحثالة', 'مجرد جبناء', 'خارج الفريق'],
    optionsEn: [
      'weaker than them',
      'worse than scum',
      'simply cowards',
      'off the team',
    ],
    correctIndex: 1,
    explanationAr:
        'تعلّم كاكاشي هذا الدرس الخالد من صديقه أوبيتو وعلّمه لتلاميذه في الفريق السابع.',
    explanationEn:
        'Kakashi inherited this unforgettable philosophy from Obito and passed it to Team 7.',
    icon: Icons.group_rounded,
    accentColor: Color(0xFF00E5FF),
  ),
  AnimeQuestion(
    id: 'q68',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.medium,
    animeTitleAr: 'قاتل الشياطين',
    animeTitleEn: 'Demon Slayer',
    questionAr: 'أكمل وصية كيوجورو رينغوكو لتانجيرو: «أشعل _______!»',
    questionEn: 'Complete Rengoku’s inspiring final motto: "Set your _______ ablaze!"',
    optionsAr: ['سيفك', 'طريقك', 'قلبك', 'غضبك'],
    optionsEn: ['sword', 'path', 'heart', 'fury'],
    correctIndex: 2,
    explanationAr:
        '"أشعل قلبك!" أصبحت شعار تانجيرو الأبدي للاستمرار مهما اشتدت الصعوبات.',
    explanationEn:
        '"Set your heart ablaze!" echoes throughout Tanjiro’s battles afterward.',
    icon: Icons.whatshot_rounded,
    accentColor: Color(0xFFFF7A3D),
  ),
  AnimeQuestion(
    id: 'q69',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.medium,
    animeTitleAr: 'ون بيس',
    animeTitleEn: 'One Piece',
    questionAr: 'صرخة المارشال دي تيتش الشهيرة: «أحلام الناس... _______!»',
    questionEn: 'Complete Blackbeard’s memorable line: "People’s dreams... _______!"',
    optionsAr: ['تنتهي سريعاً', 'لا تنتهي أبداً', 'ثمنها غالٍ', 'مجرد أوهام'],
    optionsEn: [
      'fade quickly',
      'never end',
      'cost too much',
      'are illusions',
    ],
    correctIndex: 1,
    explanationAr:
        'في جزيرة جايا ألقى اللحية السوداء هذه المقولة الأيقونية أمام لوفي وزورو.',
    explanationEn:
        'Blackbeard delivered this iconic truth on Jaya right in front of Luffy and Zoro.',
    icon: Icons.cloud_rounded,
    accentColor: Color(0xFF7C4DFF),
  ),
  AnimeQuestion(
    id: 'q70',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.medium,
    animeTitleAr: 'جوجوتسو كايسن',
    animeTitleEn: 'Jujutsu Kaisen',
    questionAr:
        'أكمل مقولة غوجو ساتورو الواثقة: «في السماء والأرض، وحدي أنا _______!»',
    questionEn:
        'Complete Gojo Satoru’s iconic quote: "Throughout Heaven and Earth, I alone am the _______!"',
    optionsAr: ['الأقوى هنا', 'المكرّم', 'الخالد', 'الملعون'],
    optionsEn: ['strongest', 'Honored One', 'immortal', 'cursed one'],
    correctIndex: 1,
    explanationAr:
        'رددها غوجو بعد إيقاظ تقنيته العكسية في مواجهته المصيرية ضد توجي فوشيغورو.',
    explanationEn:
        'Gojo declared himself "the Honored One" right after awakening Reverse Cursed Technique.',
    icon: Icons.auto_awesome_rounded,
    accentColor: Color(0xFF00E5FF),
  ),
  AnimeQuestion(
    id: 'q71',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.medium,
    animeTitleAr: 'ون بانش مان',
    animeTitleEn: 'One Punch Man',
    questionAr:
        'رد سايتاما الساخر على الأعداء المتغطرسين: «أنا مجرد بطل على سبيل _______!»',
    questionEn:
        'Complete Saitama’s humble self-introduction: "I’m just a guy who’s a hero for _______!"',
    optionsAr: ['الشهرة', 'المال', 'الهواية', 'الانتقام'],
    optionsEn: ['fame', 'money', 'fun', 'revenge'],
    correctIndex: 2,
    explanationAr:
        'رغم قوته المطلقة يصف سايتاما نفسه ببساطة بأنه بطل يمارس ذلك كهواية.',
    explanationEn:
        'Despite unbeatable strength, Saitama calmly insists he is a hero purely for fun.',
    icon: Icons.mood_rounded,
    accentColor: Color(0xFFFFD166),
  ),
  AnimeQuestion(
    id: 'q72',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.medium,
    animeTitleAr: 'المحقق كونان',
    animeTitleEn: 'Detective Conan',
    questionAr: 'أكمل العبارة الشهيرة لكونان: «هناك حقيقة واحدة _______!»',
    questionEn: 'Complete Conan’s signature line: "There is always only one _______!"',
    optionsAr: ['خطة', 'حقيقة', 'بصمة', 'مخرج'],
    optionsEn: ['plan', 'truth', 'clue', 'exit'],
    correctIndex: 1,
    explanationAr:
        '"شينجيتسو وا إتسومو هيتوتسو" — "هناك حقيقة واحدة دائماً!" هي شعار كونان الأشهر.',
    explanationEn:
        '"One truth prevails!" is Conan Edogawa’s trademark deduction catchphrase.',
    icon: Icons.lightbulb_rounded,
    accentColor: Color(0xFF00B4D8),
  ),

  // Hard (8)
  AnimeQuestion(
    id: 'q73',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.hard,
    animeTitleAr: 'هنتر x هنتر',
    animeTitleEn: 'Hunter x Hunter',
    questionAr:
        'نصيحة جين فريكس لغون على قمة شجرة العالم: «عليك أن تستمتع بـ_______!»',
    questionEn:
        'Complete Ging Freecss’s advice to Gon: "You should enjoy the little _______!"',
    optionsAr: ['الانتصارات', 'الانعطافات الجانبية', 'المكافآت', 'الأسرار'],
    optionsEn: ['victories', 'detours', 'rewards', 'secrets'],
    correctIndex: 1,
    explanationAr:
        'يوضح جين أن الأهم من الوصول إلى الهدف هو الاستمتاع بالتفاصيل والرحلة نفسها.',
    explanationEn:
        'Ging tells Gon that what matters most is found along the detours, not just the goal.',
    icon: Icons.alt_route_rounded,
    accentColor: Color(0xFF00C896),
  ),
  AnimeQuestion(
    id: 'q74',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.hard,
    animeTitleAr: 'كود غياس',
    animeTitleEn: 'Code Geass',
    questionAr:
        'مقولة لولوش الفلسفية: «الوحيدون الذين يجب أن يطلقوا النار هم المستعدون لأن _______!»',
    questionEn:
        'Complete Lelouch’s line: "The only ones who should kill are those who are prepared to be _______!"',
    optionsAr: ['يُنسَوْا', 'يُقْتَلُوا', 'يُحاسَبُوا', 'يُهْزَمُوا'],
    optionsEn: ['forgotten', 'killed', 'judged', 'defeated'],
    correctIndex: 1,
    explanationAr:
        'افتتح بها لولوش ثورته كـ"زيرو" ورددها أيضاً في ذروة النهاية الخالدة للأنمي.',
    explanationEn:
        'This line bookends Lelouch’s entire rebellion from the first episode to the finale.',
    icon: Icons.gps_fixed_rounded,
    accentColor: Color(0xFFB388FF),
  ),
  AnimeQuestion(
    id: 'q75',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.hard,
    animeTitleAr: 'الخيميائي المعدني الكامل',
    animeTitleEn: 'Fullmetal Alchemist: Brotherhood',
    questionAr:
        'أكمل مقولة إدوارد إلريك الأخيرة: «درسٌ بلا ألم لا معنى له، فلا يمكنك كسب شيء دون _______!»',
    questionEn:
        'Complete Edward Elric’s quote: "A lesson without pain is meaningless. You cannot gain something without _______ something!"',
    optionsAr: ['فهم', 'التضحية بـ', 'انتظار', 'تحدي'],
    optionsEn: ['understanding', 'sacrificing', 'waiting for', 'challenging'],
    correctIndex: 1,
    explanationAr:
        'تعكس هذه المقولة روح التبادل المتكافئ التي تمثل قلب قصة الأخوين إلريك.',
    explanationEn:
        'Edward’s closing reflection ties Equivalent Exchange directly to human growth.',
    icon: Icons.balance_rounded,
    accentColor: Color(0xFFFFD166),
  ),
  AnimeQuestion(
    id: 'q76',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.hard,
    animeTitleAr: 'ملحمة فينلاند (Vinland Saga)',
    animeTitleEn: 'Vinland Saga',
    questionAr: 'وصية ثورز الخالدة لابنه ثورفين: «ليس لديك _______ يا ثورفين!»',
    questionEn: 'Complete Thors’s unforgettable lesson: "You have no _______, Thorfinn!"',
    optionsAr: ['حدود', 'أعداء', 'خوف', 'ملوك'],
    optionsEn: ['limits', 'enemies', 'fear', 'kings'],
    correctIndex: 1,
    explanationAr:
        '"المحارب الحقيقي لا يحتاج إلى سيف، وليس لديك أي أعداء." من أعمق لحظات الأنمي.',
    explanationEn:
        '"A true warrior needs no sword—no one has any enemies" anchors the entire story.',
    icon: Icons.spa_rounded,
    accentColor: Color(0xFF00E676),
  ),
  AnimeQuestion(
    id: 'q77',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.hard,
    animeTitleAr: 'هايكيو!!',
    animeTitleEn: 'Haikyuu!!',
    questionAr:
        'هتاف مدرب كاراسونو أوكاي: «لا تنظروا للأسفل! كرة الطائرة رياضة تنظر فيها دائماً _______!»',
    questionEn:
        'Complete Coach Ukai’s classic volleyball quote: "Volleyball is a sport where you’re always looking _______!"',
    optionsAr: ['للأسفل', 'للخلف', 'للأعلى', 'للجانب'],
    optionsEn: ['down', 'back', 'up', 'aside'],
    correctIndex: 2,
    explanationAr:
        'في لحظة حاسمة صرخ أوكاي: "لا تنظروا للأسفل! كرة الطائرة رياضة تنظر فيها دائماً للأعلى!"',
    explanationEn:
        'Coach Ukai yelled: "Don’t look down! Volleyball is a sport where you’re always looking up!"',
    icon: Icons.sports_volleyball_rounded,
    accentColor: Color(0xFFFF7A3D),
  ),
  AnimeQuestion(
    id: 'q78',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.hard,
    animeTitleAr: 'بليتش',
    animeTitleEn: 'Bleach',
    questionAr:
        'مقولة سوسكي آيزن الساخرة عن الإعجاب: «الإعجاب هو أبعد شعور عن _______!»',
    questionEn:
        'Complete Aizen’s chilling line: "Admiration is the emotion furthest from _______!"',
    optionsAr: ['الخوف', 'الفهم', 'الولاء', 'الكراهية'],
    optionsEn: ['fear', 'understanding', 'loyalty', 'hatred'],
    correctIndex: 1,
    explanationAr:
        'ألقى آيزن هذه الجملة الباردة أثناء كشف خيانته لهيتسوغايا توشيرو.',
    explanationEn:
        'Aizen spoke these icy words during his stunning betrayal of Soul Society.',
    icon: Icons.psychology_alt_rounded,
    accentColor: Color(0xFF7C4DFF),
  ),
  AnimeQuestion(
    id: 'q79',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.hard,
    animeTitleAr: 'كاوبوي بيبوب',
    animeTitleEn: 'Cowboy Bebop',
    questionAr: 'الجملة الأخيرة التي تظهر في ختام أنمي Cowboy Bebop: «ستحمل ذلك _______!»',
    questionEn: 'Complete Cowboy Bebop’s famous closing card: "You’re gonna carry that _______!"',
    optionsAr: ['السر', 'الحلم', 'العبء', 'الندم'],
    optionsEn: ['secret', 'dream', 'weight', 'regret'],
    correctIndex: 2,
    explanationAr:
        '"You’re Gonna Carry That Weight" أصبحت من أكثر الخاتمات تأثيراً في تاريخ الأنمي.',
    explanationEn:
        '"You’re Gonna Carry That Weight" remains one of anime’s most haunting final lines.',
    icon: Icons.nights_stay_rounded,
    accentColor: Color(0xFFFFD166),
  ),
  AnimeQuestion(
    id: 'q80',
    category: QuizCategory.completeQuote,
    difficulty: QuestionDifficulty.hard,
    animeTitleAr: 'هجوم العمالقة',
    animeTitleEn: 'Attack on Titan',
    questionAr:
        'صرخة إروين سميث قبل الهجمة الانتحارية: «جنودي، _______! جنودي، اصرخوا!»',
    questionEn:
        'Complete Erwin Smith’s legendary speech: "My soldiers, _______! My soldiers, scream out!"',
    optionsAr: ['اثبتوا', 'اغضبوا', 'اهربوا', 'أطيعوا'],
    optionsEn: ['stand firm', 'rage', 'retreat', 'obey'],
    correctIndex: 1,
    explanationAr:
        'خطاب القائد إروين أمام العملاق القرد يُعدّ من أعظم المشاهد التحفيزية في الأنمي.',
    explanationEn:
        'Erwin’s "My soldiers, rage!" charge against the Beast Titan is pure anime cinema.',
    icon: Icons.campaign_rounded,
    accentColor: Color(0xFFFF3B5C),
  ),
];
