import 'package:material_ui/material_ui.dart';
import '../models/category_model.dart';
import '../models/question_model.dart';

/// 20 new Guess the Character questions (q41–q60): 6 Easy, 7 Medium, 7 Hard.
const List<AnimeQuestion> extraCharacterQuestions = [
  // Easy (6)
  AnimeQuestion(
    id: 'q41',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.easy,
    animeTitleAr: 'ون بيس',
    animeTitleEn: 'One Piece',
    questionAr:
        'سياف بشعر أخضر يقاتل بأسلوب السيوف الثلاثة ويضيع طريقه باستمرار. من هو؟',
    questionEn:
        'A green-haired swordsman who wields three swords and gets lost everywhere. Who is he?',
    optionsAr: ['سانجي', 'رورونوا زورو', 'ميهوك', 'شانكس'],
    optionsEn: ['Sanji', 'Roronoa Zoro', 'Mihawk', 'Shanks'],
    correctIndex: 1,
    explanationAr:
        'زورو هو أول عضو ينضم لطاقم لوفي ويحلم بأن يصبح أعظم سياف في العالم.',
    explanationEn:
        'Roronoa Zoro is the first mate of the Straw Hats aiming to be the world’s greatest swordsman.',
    icon: Icons.sports_kabaddi_rounded,
    accentColor: Color(0xFF00E676),
  ),
  AnimeQuestion(
    id: 'q42',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.easy,
    animeTitleAr: 'ناروتو',
    animeTitleEn: 'Naruto',
    questionAr:
        'معلم الفريق السابع ذو الشعر الفضي، يُعرف بـ"نينجا النسخ" ويقرأ رواياته باستمرار. من هو؟',
    questionEn:
        'The silver-haired leader of Team 7 known as the "Copy Ninja." Who is he?',
    optionsAr: ['كاكاشي هاتاكي', 'جيرايا', 'مايت غاي', 'إيروكا'],
    optionsEn: ['Kakashi Hatake', 'Jiraiya', 'Might Guy', 'Iruka'],
    correctIndex: 0,
    explanationAr:
        'كاكاشي نسخ أكثر من ألف تقنية بفضل عين الشارينغان وأصبح الهوكاغي السادس لاحقاً.',
    explanationEn:
        'Kakashi famously copied over 1,000 jutsu and later became the Sixth Hokage.',
    icon: Icons.visibility_rounded,
    accentColor: Color(0xFF00E5FF),
  ),
  AnimeQuestion(
    id: 'q43',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.easy,
    animeTitleAr: 'قاتل الشياطين',
    animeTitleEn: 'Demon Slayer',
    questionAr:
        'شقيقة تانجيرو الصغيرة التي تحولت إلى شيطانة لكنها تحمي البشر وتنام داخل صندوق خشبي. من هي؟',
    questionEn:
        'Tanjiro’s younger sister who became a demon yet protects humans from inside a wooden box. Who is she?',
    optionsAr: ['شينوبو كوتشو', 'نيزوكو كامادو', 'كاناو تسويوري', 'ميتسوري'],
    optionsEn: ['Shinobu Kocho', 'Nezuko Kamado', 'Kanao Tsuyuri', 'Mitsuri'],
    correctIndex: 1,
    explanationAr:
        'نيزوكو استعادت إرادتها ورفضت أكل البشر بفضل محبتها القوية لأخيها تانجيرو.',
    explanationEn:
        'Nezuko fiercely resists her demonic urges to defend her brother and innocent humans.',
    icon: Icons.local_florist_rounded,
    accentColor: Color(0xFFFF4D8D),
  ),
  AnimeQuestion(
    id: 'q44',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.easy,
    animeTitleAr: 'هجوم العمالقة',
    animeTitleEn: 'Attack on Titan',
    questionAr:
        'مقاتلة استثنائية ترتدي وشاحاً أحمر أهداه لها إيرين وتحميه مهما كان الثمن. من هي؟',
    questionEn:
        'A fiercely skilled soldier wearing the red scarf Eren gave her. Who is she?',
    optionsAr: ['آني ليونهارت', 'هيستوريا ريس', 'ميكاسا أكرمان', 'ساشا براوس'],
    optionsEn: ['Annie Leonhart', 'Historia Reiss', 'Mikasa Ackerman', 'Sasha Braus'],
    correctIndex: 2,
    explanationAr:
        'ميكاسا أكرمان تُعد من أقوى جنود البشرية وولاؤها لوشاحها الأحمر لا يتزعزع.',
    explanationEn:
        'Mikasa Ackerman is one of humanity’s strongest fighters and treasures her red scarf.',
    icon: Icons.favorite_border_rounded,
    accentColor: Color(0xFFFF3B5C),
  ),
  AnimeQuestion(
    id: 'q45',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.easy,
    animeTitleAr: 'مذكرة الموت',
    animeTitleEn: 'Death Note',
    questionAr:
        'محقق عبقري غريب الأطوار يمشي حافي القدمين ويعشق الحلويات ويطارد "كيرا". من هو؟',
    questionEn:
        'A barefoot, sweet-loving genius detective determined to catch Kira. Who is he?',
    optionsAr: ['نير', 'ميلو', 'إل (L)', 'سويتشيرو ياغامي'],
    optionsEn: ['Near', 'Mello', 'L Lawliet', 'Soichiro Yagami'],
    correctIndex: 2,
    explanationAr:
        'إل (L) يجلس بوضعيته المميزة ويحل أصعب الجرائم في العالم بحجج منطقية مذهلة.',
    explanationEn:
        'L is the world’s greatest detective, famous for his crouching posture and love of cake.',
    icon: Icons.psychology_rounded,
    accentColor: Color(0xFF7C4DFF),
  ),
  AnimeQuestion(
    id: 'q46',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.easy,
    animeTitleAr: 'المحقق كونان',
    animeTitleEn: 'Detective Conan',
    questionAr:
        'محقق مراهق شهير تقلص جسده إلى طفل بسبب عقار غامض من المنظمة السوداء. من هو؟',
    questionEn:
        'A teenage detective shrunk into a child by a mysterious poison from the Black Organization. Who is he?',
    optionsAr: ['هيجي هاتوري', 'شينتشي كودو', 'كايتو كيد', 'تورو أمورو'],
    optionsEn: ['Heiji Hattori', 'Shinichi Kudo', 'Kaito Kid', 'Toru Amuro'],
    correctIndex: 1,
    explanationAr:
        'بعد تقليص جسده، اتخذ شينتشي كودو اسم "كونان إيدوغاوا" ليواصل حل القضايا سراً.',
    explanationEn:
        'Shinichi Kudo adopts the alias Conan Edogawa while hunting down the Black Organization.',
    icon: Icons.search_rounded,
    accentColor: Color(0xFF00B4D8),
  ),

  // Medium (7)
  AnimeQuestion(
    id: 'q47',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.medium,
    animeTitleAr: 'هجوم العمالقة',
    animeTitleEn: 'Attack on Titan',
    questionAr:
        'قائد فرقة العمليات الخاصة المهووس بالنظافة، يُلقب بـ"أقوى جندي في البشرية". من هو؟',
    questionEn:
        'A clean-freak squad captain known as "humanity’s strongest soldier." Who is he?',
    optionsAr: ['إروين سميث', 'ليفاي أكرمان', 'جان كيرشتاين', 'راينر براون'],
    optionsEn: ['Erwin Smith', 'Levi Ackerman', 'Jean Kirstein', 'Reiner Braun'],
    correctIndex: 1,
    explanationAr:
        'ليفاي أكرمان مشهور بدقة ضرباته السريعة جداً ونظافته الفائقة حتى في ساحة المعركة.',
    explanationEn:
        'Captain Levi Ackerman combines blistering blade speed with a fierce obsession for cleanliness.',
    icon: Icons.cleaning_services_rounded,
    accentColor: Color(0xFF00C896),
  ),
  AnimeQuestion(
    id: 'q48',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.medium,
    animeTitleAr: 'ناروتو شيبودن',
    animeTitleEn: 'Naruto Shippuden',
    questionAr:
        'عبقري من عشيرة أوتشيها ضحى بسمعته وحياته لحماية قريته وأخيه الصغير ساسكي. من هو؟',
    questionEn:
        'An Uchiha prodigy who sacrificed his reputation to secretly protect his village and brother. Who is he?',
    optionsAr: ['مادارا أوتشيها', 'أوبيتو أوتشيها', 'إيتاتشي أوتشيها', 'شيسوي'],
    optionsEn: ['Madara Uchiha', 'Obito Uchiha', 'Itachi Uchiha', 'Shisui'],
    correctIndex: 2,
    explanationAr:
        'إيتاتشي حمل عبء الظلام بصمت ليبقى السلام في كونوها ويحمي ساسكي.',
    explanationEn:
        'Itachi Uchiha endured hatred in silence to preserve Konoha’s peace and save Sasuke.',
    icon: Icons.dark_mode_rounded,
    accentColor: Color(0xFFFF3B5C),
  ),
  AnimeQuestion(
    id: 'q49',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.medium,
    animeTitleAr: 'قاتل الشياطين',
    animeTitleEn: 'Demon Slayer',
    questionAr:
        'هاشيرا اللهب المبتسم والشجاع الذي ضحى بحياته لحماية ركاب قطار موغن. من هو؟',
    questionEn:
        'The passionate Flame Hashira who gave his life protecting everyone on the Mugen Train. Who is he?',
    optionsAr: [
      'تنغن أوزوي',
      'كيوجورو رينغوكو',
      'غيو توميوكا',
      'مويتشيرو توكيتو',
    ],
    optionsEn: [
      'Tengen Uzui',
      'Kyojuro Rengoku',
      'Giyu Tomioka',
      'Muichiro Tokito',
    ],
    correctIndex: 1,
    explanationAr:
        'رينغوكو ألهم تانجيرو ورفاقه بوصيته الخالدة: "أشعل قلبك".',
    explanationEn:
        'Rengoku left an unforgettable legacy with his parting words: "Set your heart ablaze."',
    icon: Icons.local_fire_department_rounded,
    accentColor: Color(0xFFFF8E3C),
  ),
  AnimeQuestion(
    id: 'q50',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.medium,
    animeTitleAr: 'ون بيس',
    animeTitleEn: 'One Piece',
    questionAr:
        'طبيب لطيف هو رنة أكل فاكهة الإنسان ويتغير حجمه حسب المعركة. من هو؟',
    questionEn:
        'A sweet reindeer doctor who ate the Human-Human Fruit and sails with Luffy. Who is he?',
    optionsAr: ['بروك', 'أوسوب', 'توني توني تشوبر', 'فرانكي'],
    optionsEn: ['Brook', 'Usopp', 'Tony Tony Chopper', 'Franky'],
    correctIndex: 2,
    explanationAr:
        'تشوبر يطمح لصناعة دواء يشفي كل الأمراض في العالم بفضل وصية الدكتور هيريلوك.',
    explanationEn:
        'Chopper dreams of developing a panacea that can cure any illness in the world.',
    icon: Icons.healing_rounded,
    accentColor: Color(0xFFFF4D8D),
  ),
  AnimeQuestion(
    id: 'q51',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.medium,
    animeTitleAr: 'أكاديمية بطلي',
    animeTitleEn: 'My Hero Academia',
    questionAr:
        'طالب يجمع بين النار والجليد وله ندبة حول عينه اليسرى، ابن البطل إنديفور. من هو؟',
    questionEn:
        'A student wielding both fire and ice with a scar over his left eye. Who is he?',
    optionsAr: ['باكوغو', 'شوتو تودوروكي', 'كيريشيما', 'دينكي كاميناري'],
    optionsEn: ['Bakugo', 'Shoto Todoroki', 'Kirishima', 'Denki Kaminari'],
    correctIndex: 1,
    explanationAr:
        'يمتلك شوتو تودوروكي قدرة "نصف بارد نصف ساخن" وتعلّم قبول قوته الكاملة.',
    explanationEn:
        'Shoto Todoroki learned to embrace both halves of his Half-Cold Half-Hot Quirk.',
    icon: Icons.ac_unit_rounded,
    accentColor: Color(0xFF00E5FF),
  ),
  AnimeQuestion(
    id: 'q52',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.medium,
    animeTitleAr: 'سباي x فاميلي',
    animeTitleEn: 'Spy x Family',
    questionAr:
        'جاسوس بارع من ويستاليس يُعرف بلقب "توايلايت" وينتحل شخصية طبيب نفسي. من هو؟',
    questionEn:
        'A master spy codenamed "Twilight" who goes undercover as a psychiatrist. Who is he?',
    optionsAr: ['يوري براير', 'لويد فورجر', 'فرانكي فرانكلين', 'هينري هندرسون'],
    optionsEn: ['Yuri Briar', 'Loid Forger', 'Franky Franklin', 'Henry Henderson'],
    correctIndex: 1,
    explanationAr:
        'ينفذ لويد فورجر مهمة "ستريكس" لحفظ السلام عبر تكوين عائلة مزيفة سرعان ما أحبها.',
    explanationEn:
        'Loid Forger builds a fake family for Operation Strix to keep peace between nations.',
    icon: Icons.badge_rounded,
    accentColor: Color(0xFF00C896),
  ),
  AnimeQuestion(
    id: 'q53',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.medium,
    animeTitleAr: 'رجل المنشار (Chainsaw Man)',
    animeTitleEn: 'Chainsaw Man',
    questionAr:
        'فتى فقير اندمج مع كلبه الشيطاني الصغير "بوتشيتا" ليحصل على قوة المناشير. من هو؟',
    questionEn:
        'A boy who merged with his tiny chainsaw devil companion Pochita. Who is he?',
    optionsAr: ['أكي هاياكاوا', 'دينجي', 'كيشيبي', 'يوشيدا'],
    optionsEn: ['Aki Hayakawa', 'Denji', 'Kishibe', 'Yoshida'],
    correctIndex: 1,
    explanationAr:
        'حلم دينجي البسيط هو حياة طبيعية ووجبة شهية قبل أن تنقلب حياته كلياً كصياد شياطين.',
    explanationEn:
        'Denji starts with humble dreams before becoming Public Safety’s wild Chainsaw Man.',
    icon: Icons.precision_manufacturing_rounded,
    accentColor: Color(0xFFFF7A3D),
  ),

  // Hard (7)
  AnimeQuestion(
    id: 'q54',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.hard,
    animeTitleAr: 'هنتر x هنتر',
    animeTitleEn: 'Hunter x Hunter',
    questionAr:
        'ملك نمل الكيميرا شديد الذكاء الذي يتغير قلبه بعد لقائه بفتاة عمياء تلعب الغونغي. من هو؟',
    questionEn:
        'The ruthless Chimera Ant King transformed by his Gungi matches with a blind girl. Who is he?',
    optionsAr: ['نيفربيتو', 'ميرويم', 'يوبي', 'كرولو لوسيلفر'],
    optionsEn: ['Neferpitou', 'Meruem', 'Youpi', 'Chrollo Lucilfer'],
    correctIndex: 1,
    explanationAr:
        'علاقة ميرويم بكوموغي هي من أعظم قصص التطور الإنساني في تاريخ الأنمي.',
    explanationEn:
        'Meruem’s bond with Komugi turned a terrifying tyrant into a deeply tragic figure.',
    icon: Icons.grid_on_rounded,
    accentColor: Color(0xFF00E676),
  ),
  AnimeQuestion(
    id: 'q55',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.hard,
    animeTitleAr: 'جوجوتسو كايسن',
    animeTitleEn: 'Jujutsu Kaisen',
    questionAr:
        'صياد جوجوتسو يمتلك صفر طاقة ملعونة لكنه يملك جسداً خارقاً وهزم غوجو مؤقتاً. من هو؟',
    questionEn:
        'A sorcerer killer with zero cursed energy but superhuman strength via Heavenly Restriction. Who is he?',
    optionsAr: ['توجي فوشيغورو', 'ماكي زينين', 'ماهيتو', 'تشوسو'],
    optionsEn: ['Toji Fushiguro', 'Maki Zenin', 'Mahito', 'Choso'],
    correctIndex: 0,
    explanationAr:
        'توجي فوشيغورو (والد ميغومي) هو أحد أخطر الشخصيات في تاريخ جوجوتسو كايسن.',
    explanationEn:
        'Toji Fushiguro nearly ended Satoru Gojo using pure speed, tactics, and cursed tools.',
    icon: Icons.hardware_rounded,
    accentColor: Color(0xFF7C4DFF),
  ),
  AnimeQuestion(
    id: 'q56',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.hard,
    animeTitleAr: 'ملحمة فينلاند (Vinland Saga)',
    animeTitleEn: 'Vinland Saga',
    questionAr:
        'القائد الداهية الذي قتل والد ثورفين وتصرف لاحقاً كمعلّم غير مباشر له. من هو؟',
    questionEn:
        'The cunning mercenary leader who killed Thors yet shaped Thorfinn’s entire journey. Who is he?',
    optionsAr: ['كنوت', 'آشيلاد', 'ثوركيل', 'بيورن'],
    optionsEn: ['Canute', 'Askeladd', 'Thorkell', 'Bjorn'],
    correctIndex: 1,
    explanationAr:
        'آشيلاد (لوكيوس أرتوريوس كاستوس) من أكثر الشخصيات تعقيداً وذكاءً في Vinland Saga.',
    explanationEn:
        'Askeladd is one of seinen anime’s sharpest strategists and most complex anti-heroes.',
    icon: Icons.shield_moon_rounded,
    accentColor: Color(0xFFFFD166),
  ),
  AnimeQuestion(
    id: 'q57',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.hard,
    animeTitleAr: 'بيرسيرك (Berserk)',
    animeTitleEn: 'Berserk',
    questionAr:
        'مقاتل يلقب بـ"السياف الأسود" يحمل سيفاً عملاقاً يُدعى "قاتل التنانين". من هو؟',
    questionEn:
        'Known as the Black Swordsman, wielding the massive blade "Dragon Slayer." Who is he?',
    optionsAr: ['غريفيث', 'غاتس', 'سكل نايت', 'جودو'],
    optionsEn: ['Griffith', 'Guts', 'Skull Knight', 'Judeau'],
    correctIndex: 1,
    explanationAr:
        'غاتس يجسد الإرادة الحديدية في مواجهة القدر المظلم وسيفه الأثقل من أي سلاح بشري.',
    explanationEn:
        'Guts embodies relentless human defiance while swinging the colossal Dragon Slayer.',
    icon: Icons.gavel_rounded,
    accentColor: Color(0xFFFF3B5C),
  ),
  AnimeQuestion(
    id: 'q58',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.hard,
    animeTitleAr: 'ون بيس',
    animeTitleEn: 'One Piece',
    questionAr:
        'أستاذ التاريخ وعالمة الآثار الوحيدة الناجية من جزيرة أوهارا في طاقم لوفي. من هي؟',
    questionEn:
        'The archaeologist and sole survivor of Ohara who can read the Poneglyphs. Who is she?',
    optionsAr: ['نامي', 'نيكو روبن', 'فيفى', 'بوا هانكوك'],
    optionsEn: ['Nami', 'Nico Robin', 'Vivi', 'Boa Hancock'],
    correctIndex: 1,
    explanationAr:
        'نيكو روبن تطمح لاكتشاف سر القرن المفقود وتستخدم فاكهة هانا هانا نو مي.',
    explanationEn:
        'Nico Robin searches for the Rio Poneglyph to uncover the truth of the Void Century.',
    icon: Icons.menu_book_rounded,
    accentColor: Color(0xFFB388FF),
  ),
  AnimeQuestion(
    id: 'q59',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.hard,
    animeTitleAr: 'بليتش',
    animeTitleEn: 'Bleach',
    questionAr:
        'القائد السابق للفرقة الخامسة الذي خطط لكل أحداث القصة تقريباً وخدع مجتمع الأرواح. من هو؟',
    questionEn:
        'The former Squad 5 captain who orchestrated an elaborate illusion across Soul Society. Who is he?',
    optionsAr: ['كيسكي أوراهارا', 'سوسكي آيزن', 'غين إيتشيمارو', 'بياكويا كوتشيكي'],
    optionsEn: ['Kisuke Urahara', 'Sosuke Aizen', 'Gin Ichimaru', 'Byakuya Kuchiki'],
    correctIndex: 1,
    explanationAr:
        'سوسكي آيزن اشتهر بذكائه المرعب وسيفه كيو كا سويغيتسو القادر على التنويم الكامل.',
    explanationEn:
        'Sosuke Aizen’s Kyoka Suigetsu placed nearly everyone under complete hypnosis.',
    icon: Icons.remove_red_eye_rounded,
    accentColor: Color(0xFF7C4DFF),
  ),
  AnimeQuestion(
    id: 'q60',
    category: QuizCategory.guessCharacter,
    difficulty: QuestionDifficulty.hard,
    animeTitleAr: 'جينتاما (Gintama)',
    animeTitleEn: 'Gintama',
    questionAr:
        'ساموراي كسول بشعر فضي يعشق الحليب بالفراولة والحلويات، ويدير مكتب يوروزويا. من هو؟',
    questionEn:
        'A lazy silver-haired samurai obsessed with strawberry milk who runs Yorozuya. Who is he?',
    optionsAr: [
      'توشيرو هيجيكاتا',
      'كوتارو كاتسورا',
      'غينتوكي ساكاتا',
      'سوغو أوكيتا',
    ],
    optionsEn: [
      'Toshiro Hijikata',
      'Kotaro Katsura',
      'Gintoki Sakata',
      'Sogo Okita',
    ],
    correctIndex: 2,
    explanationAr:
        'غينتوكي ساكاتا بطل حرب سابق معروف بلقب "الشياطين الأبيض" رغم مظهره الساخر.',
    explanationEn:
        'Gintoki Sakata was once feared as the "White Demon" before becoming a laid-back freelancer.',
    icon: Icons.icecream_rounded,
    accentColor: Color(0xFF00E5FF),
  ),
];
