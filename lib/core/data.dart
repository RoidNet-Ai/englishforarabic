/// Language packs. Each pack: sounds, graded lessons, dialogues, vocabulary and
/// a grammar quiz, explained in Arabic and English. Original content.
class Letter {
  const Letter(this.up, this.lo, this.en, this.ar, this.ex, this.exAr, this.exEn);
  final String up, lo, en, ar, ex, exAr, exEn;
}

class Lesson {
  const Lesson(this.titleEn, this.titleAr, this.en, this.ar, this.ex);
  final String titleEn, titleAr;
  final List<String> en, ar;
  final List<List<String>> ex; // [target, arabic, english]
}

class Dialog {
  const Dialog(this.titleEn, this.titleAr, this.lines);
  final String titleEn, titleAr;
  final List<List<String>> lines; // [target, arabic, english]
}

class Word {
  const Word(this.t, this.ar, this.en, this.topic);
  final String t, ar, en, topic;
}

class Gq {
  const Gq(this.stemEn, this.stemAr, this.opts, this.ok, this.explEn, this.explAr);
  final String stemEn, stemAr, explEn, explAr;
  final List<String> opts;
  final int ok;
}

class Pack {
  const Pack(this.id, this.nameEn, this.nameAr, this.sourceNote, this.letters, this.lessons,
      this.dialogues, this.words, this.quiz);
  final String id, nameEn, nameAr, sourceNote;
  final List<Letter> letters;
  final List<Lesson> lessons;
  final List<Dialog> dialogues;
  final List<Word> words;
  final List<Gq> quiz;
}

const packs = [english];

const english = Pack(
  'eng',
  'English',
  'الإنجليزية',
  'Own knowledge, spot-check against a published English grammar before release.',
  [
    Letter('p and b', '', 'English has p (پ). Arabic has no p, so speakers say b. Put your lips together and release air: pen, not ben.', 'الإنجليزية فيها p (پ) والعربية لا، فيقول المتكلمون b. أطبق الشفتين وأطلق الهواء: pen لا ben.', 'pen / ben', 'قلم', 'pen'),
    Letter('v and f', '', 'v is voiced (ڤ) with the top teeth on the bottom lip. f is the same without voice (ف).', 'v مجهورة (ڤ) بأسنان علوية على الشفة السفلى. وf نفسها بلا جهر (ف).', 'very / ferry', 'جداً / عبّارة', 'very, ferry'),
    Letter('th (think)', '', 'Like Arabic ث. Tongue between the teeth, no voice.', 'مثل ث. اللسان بين الأسنان بلا جهر.', 'think', 'يفكر', 'think'),
    Letter('th (this)', '', 'Like Arabic ذ. Tongue between the teeth, with voice.', 'مثل ذ. اللسان بين الأسنان مع جهر.', 'this', 'هذا', 'this'),
    Letter('ng', '', 'One sound, like ن from the throat. Do not add a g: sing, not sin-g.', 'صوت واحد مثل ن من الحلق. لا تضف g: sing.', 'sing', 'يغني', 'sing'),
    Letter('r', '', 'English r does not roll. Curl the tongue back without touching. Arabic ر is rolled.', 'r الإنجليزية لا تُكرَّر. اقلب اللسان دون لمس. ور العربية مكرّرة.', 'red', 'أحمر', 'red'),
    Letter('w', '', 'Round the lips like و: water, window.', 'دوّر الشفتين مثل و: water.', 'water', 'ماء', 'water'),
    Letter('h', '', 'A breath like Arabic ه, never like ح. Say hand, not hand with a rough throat.', 'نفَس مثل ه لا مثل ح.', 'hand', 'يد', 'hand'),
    Letter('Short vowels', '', 'English has more vowels than Arabic: i in sit (short), e in bed, a in cat, o in hot, u in cup, oo in book. Arabic has three short vowels, so keep them apart.', 'في الإنجليزية حركات أكثر من العربية: i في sit وe في bed وa في cat. للعربية ثلاث حركات قصيرة فافصل بينها.', 'sit / set / sat', 'يجلس / مجموعة / جلس', 'sat'),
    Letter('Long vowels', '', 'Long vowels are held longer: ee in see, oo in food, ar in car, or in more. Short and long change meaning: ship and sheep.', 'الحركات الطويلة تُمدّ: ee في see وoo في food. والقصيرة والطويلة تغيّران المعنى: ship وsheep.', 'ship / sheep', 'سفينة / خروف', 'ship, sheep'),
    Letter('Consonant clusters', '', 'English groups consonants: street, spring, strong. Arabic adds a vowel; try not to: say street, not istreet.', 'تجمع الإنجليزية الحروف الساكنة: street وspring. والعربية تضيف حركة فحاول ألا تفعل: street لا istreet.', 'street', 'شارع', 'street'),
    Letter('Silent letters', '', 'Many letters are silent: knife (k), write (w), island (s), listen (t). Spelling is not phonetic, so learn each word.', 'كثير من الحروف صامتة: knife وwrite وisland وlisten. والإملاء غير صوتي فتعلّم كل كلمة.', 'knife', 'سكين', 'knife'),
    Letter('-ed endings', '', 'The past -ed is said three ways: /t/ in walked, /d/ in played, /id/ in wanted.', 'لاحقة الماضي ‎-ed تُنطق ثلاث طرق: t في walked وd في played وid في wanted.', 'walked, played, wanted', 'مشى، لعب، أراد', 'walked, played, wanted'),
    Letter('Word stress', '', 'One syllable is louder in each word: TAble, beGIN, PHOtograph. Stress changes vowels in the other syllables.', 'مقطع واحد أعلى صوتاً في كل كلمة: TAble وbeGIN. والنبر يغيّر حركات المقاطع الأخرى.', 'table, begin', 'طاولة، يبدأ', 'table, begin'),
    Letter('Sentence intonation', '', 'Statements fall at the end. Yes-no questions rise. Wh-questions usually fall.', 'الجمل الخبرية تهبط في آخرها وأسئلة نعم/لا تصعد وأسئلة wh تهبط عادة.', 'Are you ready?', 'هل أنت جاهز؟', 'Are you ready?'),
    Letter('s endings', '', 'The plural and he/she -s is /s/ after p t k f (cats), /z/ after voiced sounds (dogs), /iz/ after s sh ch j (buses).', 'لاحقة ‎-s تُنطق s بعد p t k f (cats) وz بعد الأصوات المجهورة (dogs) وiz بعد s sh ch j (buses).', 'cats, dogs, buses', 'قطط، كلاب، حافلات', 'cats, dogs, buses'),
    Letter('The alphabet', '', 'English has 26 letters, written left to right. Capital letters start sentences and names, and the word I is always capital.', 'للإنجليزية 26 حرفاً تُكتب من اليسار إلى اليمين. والحرف الكبير في بداية الجملة والأسماء وكلمة I دائماً كبيرة.', 'A B C', 'أ ب ج', 'A B C'),
  ],
  [
    Lesson('To be: am, is, are', 'الكينونة: am وis وare', ['Arabic leaves out "to be" in the present. English needs it: I am a student, he is tall, they are here.', 'I am, you are, he/she/it is, we are, they are. Contractions: I\'m, you\'re, he\'s, we\'re, they\'re.', 'Negative: add not. I am not, he is not (isn\'t), they are not (aren\'t). Question: swap the order: Are you ready?'], ['العربية تحذف "يكون" في المضارع. أما الإنجليزية فتحتاجها: I am a student.', 'I am, you are, he/she/it is, we are, they are. والاختصارات: I\'m وyou\'re وhe\'s.', 'النفي: أضف not. والسؤال: بدّل الترتيب: Are you ready?'], [['I am a student.', 'أنا طالب.', 'I am a student.'], ['She is at home.', 'هي في البيت.', 'She is at home.'], ['Are you ready?', 'هل أنت جاهز؟', 'Are you ready?']]),
    Lesson('Articles: a, an, the', 'الأدوات: a وan وthe', ['Use a before a consonant sound (a book) and an before a vowel sound (an apple). Use the for a thing already known.', 'Arabic has only one article: ال. English has the, a and an, and often no article at all: Water is important.', 'No article with general plurals or names of languages: I like books. I speak English.'], ['استخدم a قبل صوت ساكن (a book) وan قبل صوت حركة (an apple) وthe لشيء معروف.', 'للعربية أداة واحدة: ال. وللإنجليزية the وa وan وأحياناً لا أداة: Water is important.', 'لا أداة مع الجمع العام وأسماء اللغات: I like books. I speak English.'], [['a book, an apple', 'كتاب، تفاحة', 'a book, an apple'], ['The book is on the table.', 'الكتاب على الطاولة.', 'The book is on the table.'], ['I like coffee.', 'أحب القهوة.', 'I like coffee.']]),
    Lesson('Adjectives come first', 'الصفة قبل الاسم', ['In English the adjective comes before the noun and never changes: a big house, big houses. Arabic puts it after and agrees with the noun.', 'With "be" the adjective comes after: The house is big.', 'Order for several: opinion, size, age, colour: a lovely small old red car.'], ['في الإنجليزية تأتي الصفة قبل الاسم ولا تتغير: a big house وbig houses. والعربية بعد الاسم وتطابقه.', 'مع be تأتي بعدها: The house is big.', 'الترتيب عند التعدد: رأي، حجم، عمر، لون: a lovely small old red car.'], [['a big house', 'بيت كبير', 'a big house'], ['The coffee is hot.', 'القهوة ساخنة.', 'The coffee is hot.'], ['a small red car', 'سيارة حمراء صغيرة', 'a small red car']]),
    Lesson('Plural nouns', 'جمع الأسماء', ['Most plurals add -s: book, books. After s, sh, ch, x add -es: bus, buses. Consonant + y becomes -ies: city, cities.', 'Irregular: man, men; woman, women; child, children; foot, feet; person, people.', 'English has no dual form. Use two: two books.'], ['أغلب الجموع تضيف ‎-s: books. وبعد s وsh وch وx تضيف ‎-es: buses. وحرف + y تصبح ‎-ies: cities.', 'شاذة: man وmen وwoman وwomen وchild وchildren وfoot وfeet.', 'لا مثنى في الإنجليزية. استخدم two: two books.'], [['one book, two books', 'كتاب، كتابان', 'one book, two books'], ['three children', 'ثلاثة أطفال', 'three children'], ['two buses', 'حافلتان', 'two buses']]),
    Lesson('Present simple', 'المضارع البسيط', ['Use the base verb, and add -s for he, she, it: I work, she works. Use it for habits and facts.', 'Negative and questions use do/does: I do not work. Does she work? After does the verb has no -s.', 'Adverbs of frequency go before the verb: always, usually, often, sometimes, never. I always drink tea.'], ['استخدم الفعل الأصلي وأضف ‎-s مع he وshe وit: I work وshe works. للعادات والحقائق.', 'النفي والسؤال بـ do/does: I do not work. Does she work؟ وبعد does لا ‎-s.', 'ظروف التكرار قبل الفعل: always وusually وoften وsometimes وnever.'], [['I work in a shop.', 'أعمل في متجر.', 'I work in a shop.'], ['She does not drink coffee.', 'هي لا تشرب القهوة.', 'She does not drink coffee.'], ['Do you speak English?', 'هل تتكلم الإنجليزية؟', 'Do you speak English?']]),
    Lesson('There is, there are, have', 'There is وthere are وhave', ['There is + singular, there are + plural: There is a book. There are two books.', 'Have means to own: I have a car. He has a car. English has no "عندي"; use have.', 'Negative and question with do: I do not have a car. Do you have a car?'], ['There is + مفرد وthere are + جمع: There is a book. There are two books.', 'have للملكية: I have a car. He has a car. ولا يوجد "عندي"؛ استخدم have.', 'النفي والسؤال بـ do: I do not have a car. Do you have a car؟'], [['There is a shop near here.', 'يوجد متجر قريب.', 'There is a shop near here.'], ['I have two brothers.', 'لدي أخوان.', 'I have two brothers.'], ['Do you have a pen?', 'هل لديك قلم؟', 'Do you have a pen?']]),
    Lesson('Question words', 'أدوات الاستفهام', ['who, what, where, when, why, how, which, how much, how many. They start the question: Where do you live?', 'After the question word use do/does + subject + verb: What do you want?', 'Use how many with count nouns (how many books) and how much with uncountable (how much water).'], ['who وwhat وwhere وwhen وwhy وhow وwhich. وتبدأ السؤال: Where do you live؟', 'بعد أداة الاستفهام: do/does + فاعل + فعل: What do you want؟', 'how many مع المعدود وhow much مع غير المعدود.'], [['What is your name?', 'ما اسمك؟', 'What is your name?'], ['Where do you work?', 'أين تعمل؟', 'Where do you work?'], ['How much is this?', 'بكم هذا؟', 'How much is this?']]),
    Lesson('Past simple', 'الماضي البسيط', ['Regular verbs add -ed: work, worked; play, played. Use the same form for all people.', 'Irregular verbs change: go, went; eat, ate; see, saw; have, had; be, was/were.', 'Negative and questions use did + base verb: I did not go. Did you go?'], ['الأفعال المنتظمة تضيف ‎-ed: worked وplayed. والصيغة نفسها لكل الأشخاص.', 'أفعال شاذة: go وwent وeat وate وsee وsaw وhave وhad.', 'النفي والسؤال بـ did + الفعل الأصلي: I did not go. Did you go؟'], [['I worked yesterday.', 'عملت أمس.', 'I worked yesterday.'], ['She went to school.', 'ذهبت إلى المدرسة.', 'She went to school.'], ['Did you eat?', 'هل أكلت؟', 'Did you eat?']]),
  ],
  [
    Dialog('Meeting someone', 'التعارف', [['Hello, my name is Ali.', 'مرحباً، اسمي علي.', 'Hello, my name is Ali.'], ['Nice to meet you, Ali. I am Sara.', 'تشرفت يا علي. أنا سارة.', 'Nice to meet you, Ali. I am Sara.'], ['Where are you from?', 'من أين أنت؟', 'Where are you from?'], ['I am from Egypt. And you?', 'أنا من مصر. وأنت؟', 'I am from Egypt. And you?'], ['I am from London.', 'أنا من لندن.', 'I am from London.']]),
    Dialog('At a café', 'في المقهى', [['Hi. What would you like?', 'مرحباً. ماذا تريد؟', 'Hi. What would you like?'], ['A coffee and a glass of water, please.', 'قهوة وكأس ماء من فضلك.', 'A coffee and a glass of water, please.'], ['Would you like milk?', 'هل تريد حليباً؟', 'Would you like milk?'], ['No, thank you.', 'لا، شكراً.', 'No, thank you.'], ['Can I have the bill, please?', 'هل يمكنني الحصول على الحساب؟', 'Can I have the bill, please?']]),
    Dialog('Asking the way', 'السؤال عن الطريق', [['Excuse me, where is the station?', 'عفواً، أين المحطة؟', 'Excuse me, where is the station?'], ['Go straight, then turn right.', 'امش مباشرة ثم انعطف يميناً.', 'Go straight, then turn right.'], ['Is it far?', 'هل هي بعيدة؟', 'Is it far?'], ['No, it is about five minutes on foot.', 'لا، حوالي خمس دقائق مشياً.', 'No, it is about five minutes on foot.'], ['Thank you very much.', 'شكراً جزيلاً.', 'Thank you very much.']]),
    Dialog('At the doctor', 'عند الطبيب', [['What is the problem?', 'ما المشكلة؟', 'What is the problem?'], ['I have a headache and a fever.', 'لدي صداع وحمى.', 'I have a headache and a fever.'], ['How long have you felt like this?', 'منذ متى تشعر بذلك؟', 'How long have you felt like this?'], ['Since yesterday.', 'منذ أمس.', 'Since yesterday.'], ['Take this medicine twice a day.', 'خذ هذا الدواء مرتين في اليوم.', 'Take this medicine twice a day.']]),
  ],
  [
    Word('hello', 'مرحباً', 'a word to greet someone', 'greet'),
    Word('goodbye', 'مع السلامة', 'a word when leaving', 'greet'),
    Word('please', 'من فضلك', 'a polite word when asking', 'greet'),
    Word('thank you', 'شكراً', 'words to show thanks', 'greet'),
    Word('sorry', 'آسف', 'a word when you make a mistake', 'greet'),
    Word('yes', 'نعم', 'the opposite of no', 'greet'),
    Word('no', 'لا', 'the opposite of yes', 'greet'),
    Word('welcome', 'أهلاً بك', 'a friendly word for a guest', 'greet'),
    Word('excuse me', 'عفواً', 'words to get attention', 'greet'),
    Word('good morning', 'صباح الخير', 'a greeting before noon', 'greet'),
    Word('one', 'واحد', 'the number 1', 'num'),
    Word('two', 'اثنان', 'the number 2', 'num'),
    Word('three', 'ثلاثة', 'the number 3', 'num'),
    Word('four', 'أربعة', 'the number 4', 'num'),
    Word('five', 'خمسة', 'the number 5', 'num'),
    Word('six', 'ستة', 'the number 6', 'num'),
    Word('seven', 'سبعة', 'the number 7', 'num'),
    Word('eight', 'ثمانية', 'the number 8', 'num'),
    Word('nine', 'تسعة', 'the number 9', 'num'),
    Word('ten', 'عشرة', 'the number 10', 'num'),
    Word('mother', 'أم', 'your female parent', 'fam'),
    Word('father', 'أب', 'your male parent', 'fam'),
    Word('brother', 'أخ', 'a boy with the same parents', 'fam'),
    Word('sister', 'أخت', 'a girl with the same parents', 'fam'),
    Word('child', 'طفل', 'a young person', 'fam'),
    Word('friend', 'صديق', 'a person you like and know well', 'fam'),
    Word('family', 'عائلة', 'parents and children', 'fam'),
    Word('grandfather', 'جد', 'the father of a parent', 'fam'),
    Word('grandmother', 'جدة', 'the mother of a parent', 'fam'),
    Word('son', 'ابن', 'a male child', 'fam'),
    Word('water', 'ماء', 'a clear liquid to drink', 'food'),
    Word('bread', 'خبز', 'food made from flour', 'food'),
    Word('milk', 'حليب', 'a white drink from cows', 'food'),
    Word('tea', 'شاي', 'a hot drink from leaves', 'food'),
    Word('coffee', 'قهوة', 'a hot brown drink', 'food'),
    Word('cheese', 'جبن', 'food made from milk', 'food'),
    Word('egg', 'بيضة', 'food from a hen', 'food'),
    Word('apple', 'تفاحة', 'a round fruit', 'food'),
    Word('meat', 'لحم', 'food from animals', 'food'),
    Word('rice', 'أرز', 'small white grains you cook', 'food'),
    Word('salt', 'ملح', 'white seasoning', 'food'),
    Word('sugar', 'سكر', 'a sweet white powder', 'food'),
    Word('fish', 'سمك', 'an animal that lives in water', 'food'),
    Word('chicken', 'دجاج', 'a bird we eat', 'food'),
    Word('soup', 'شوربة', 'a hot liquid food', 'food'),
    Word('fruit', 'فاكهة', 'sweet food from plants', 'food'),
    Word('house', 'بيت', 'a building where people live', 'place'),
    Word('school', 'مدرسة', 'a place to learn', 'place'),
    Word('hospital', 'مستشفى', 'a place for sick people', 'place'),
    Word('station', 'محطة', 'a place for trains', 'place'),
    Word('street', 'شارع', 'a road in a town', 'place'),
    Word('city', 'مدينة', 'a big town', 'place'),
    Word('village', 'قرية', 'a very small town', 'place'),
    Word('sea', 'بحر', 'a large area of salt water', 'place'),
    Word('mountain', 'جبل', 'a very high hill', 'place'),
    Word('airport', 'مطار', 'a place for planes', 'place'),
    Word('shop', 'متجر', 'a place that sells things', 'place'),
    Word('market', 'سوق', 'a place to buy food and goods', 'place'),
    Word('go', 'يذهب', 'to move to a place', 'verb'),
    Word('come', 'يأتي', 'to move towards the speaker', 'verb'),
    Word('eat', 'يأكل', 'to put food in your mouth', 'verb'),
    Word('drink', 'يشرب', 'to take a liquid into your mouth', 'verb'),
    Word('read', 'يقرأ', 'to look at words and understand', 'verb'),
    Word('write', 'يكتب', 'to make words on paper', 'verb'),
    Word('see', 'يرى', 'to look with your eyes', 'verb'),
    Word('take', 'يأخذ', 'to get something in your hand', 'verb'),
    Word('give', 'يعطي', 'to hand something to someone', 'verb'),
    Word('know', 'يعرف', 'to have facts in your mind', 'verb'),
    Word('want', 'يريد', 'to wish for something', 'verb'),
    Word('love', 'يحب', 'to like very much', 'verb'),
    Word('speak', 'يتكلم', 'to say words', 'verb'),
    Word('learn', 'يتعلم', 'to get knowledge', 'verb'),
    Word('wait', 'ينتظر', 'to stay until something happens', 'verb'),
    Word('open', 'يفتح', 'to move a door so it is not shut', 'verb'),
    Word('close', 'يغلق', 'to shut', 'verb'),
    Word('work', 'يعمل', 'to do a job', 'verb'),
    Word('sleep', 'ينام', 'to rest with your eyes closed', 'verb'),
    Word('live', 'يسكن', 'to have your home in a place', 'verb'),
    Word('big', 'كبير', 'large in size', 'adj'),
    Word('small', 'صغير', 'little in size', 'adj'),
    Word('beautiful', 'جميل', 'very nice to look at', 'adj'),
    Word('good', 'جيد', 'of high quality', 'adj'),
    Word('bad', 'سيئ', 'not good', 'adj'),
    Word('new', 'جديد', 'made or bought recently', 'adj'),
    Word('old', 'قديم', 'not new', 'adj'),
    Word('hot', 'ساخن', 'with a high temperature', 'adj'),
    Word('cold', 'بارد', 'with a low temperature', 'adj'),
    Word('long', 'طويل', 'with a large length', 'adj'),
    Word('short', 'قصير', 'with a small length', 'adj'),
    Word('expensive', 'غالٍ', 'costing a lot of money', 'adj'),
    Word('easy', 'سهل', 'not difficult', 'adj'),
    Word('difficult', 'صعب', 'not easy', 'adj'),
    Word('today', 'اليوم', 'this day', 'time'),
    Word('tomorrow', 'غداً', 'the day after today', 'time'),
    Word('yesterday', 'أمس', 'the day before today', 'time'),
    Word('now', 'الآن', 'at this moment', 'time'),
    Word('morning', 'صباح', 'the early part of the day', 'time'),
    Word('evening', 'مساء', 'the end of the day', 'time'),
    Word('night', 'ليل', 'when it is dark', 'time'),
    Word('week', 'أسبوع', 'seven days', 'time'),
    Word('month', 'شهر', 'about four weeks', 'time'),
    Word('year', 'سنة', 'twelve months', 'time'),
    Word('hour', 'ساعة', 'sixty minutes', 'time'),
    Word('red', 'أحمر', 'the colour of blood', 'colour'),
    Word('blue', 'أزرق', 'the colour of the sky', 'colour'),
    Word('green', 'أخضر', 'the colour of grass', 'colour'),
    Word('yellow', 'أصفر', 'the colour of the sun', 'colour'),
    Word('white', 'أبيض', 'the colour of snow', 'colour'),
    Word('black', 'أسود', 'the colour of night', 'colour'),
    Word('what', 'ماذا', 'a word to ask about things', 'q'),
    Word('who', 'من', 'a word to ask about people', 'q'),
    Word('where', 'أين', 'a word to ask about place', 'q'),
    Word('how', 'كيف', 'a word to ask about way', 'q'),
    Word('why', 'لماذا', 'a word to ask about reason', 'q'),
    Word('when', 'متى', 'a word to ask about time', 'q'),
    Word('how much', 'كم (غير معدود)', 'a question about price or amount', 'q'),
    Word('which', 'أي', 'a word to ask about choice', 'q'),
    Word('book', 'كتاب', 'pages with words', 'thing'),
    Word('table', 'طاولة', 'a flat top on legs', 'thing'),
    Word('door', 'باب', 'you open it to go in', 'thing'),
    Word('window', 'نافذة', 'glass in a wall', 'thing'),
    Word('car', 'سيارة', 'a vehicle with four wheels', 'thing'),
    Word('phone', 'هاتف', 'you use it to call people', 'thing'),
    Word('money', 'مال', 'coins and notes', 'thing'),
    Word('name', 'اسم', 'what people call you', 'thing'),
  ],
  [
    Gq('Choose the correct sentence (to be)', 'اختر الجملة الصحيحة (الكينونة)', ['She is a teacher.', 'She a teacher.', 'She are a teacher.', 'She am a teacher.'], 0, 'English needs "is" in the present.', 'الإنجليزية تحتاج is في المضارع.'),
    Gq('I eat ___ apple every day.', 'I eat ___ apple every day.', ['a', 'an', 'two', 'many'], 1, 'Use an before a vowel sound.', 'استخدم an قبل صوت حركة.'),
    Gq('She has ___ book.', 'She has ___ book.', ['many', 'an', 'a', 'two'], 2, 'Use a before a consonant sound.', 'استخدم a قبل صوت ساكن.'),
    Gq('Where does the adjective go?', 'أين تأتي الصفة؟', ['after the noun', 'at the end of the sentence', 'after the verb always', 'before the noun'], 3, 'A big house, not a house big.', 'a big house لا a house big.'),
    Gq('Plural of child', 'جمع child', ['children', 'childs', 'childes', 'childrens'], 0, 'Irregular plural.', 'جمع شاذ.'),
    Gq('Plural of city', 'جمع city', ['citis', 'cities', 'citys', 'cityes'], 1, 'Consonant + y becomes -ies.', 'حرف + y تصبح ‎-ies.'),
    Gq('Plural of bus', 'جمع bus', ['busies', 'bus', 'buses', 'buss'], 2, 'After s add -es.', 'بعد s أضف ‎-es.'),
    Gq('She ___ tea every day.', 'She ___ tea every day.', ['drink', 'drinking', 'drinked', 'drinks'], 3, 'he/she/it takes -s.', 'he/she/it تأخذ ‎-s.'),
    Gq('I ___ not like coffee.', 'I ___ not like coffee.', ['do', 'does', 'am', 'is'], 0, 'Use do with I.', 'استخدم do مع I.'),
    Gq('___ she work here?', '___ she work here؟', ['Are', 'Does', 'Do', 'Is'], 1, 'Does with she, and the verb has no -s.', 'Does مع she والفعل بلا ‎-s.'),
    Gq('There ___ two books on the table.', 'There ___ two books on the table.', ['am', 'be', 'are', 'is'], 2, 'There are + plural.', 'There are + جمع.'),
    Gq('I ___ a car. (to own)', 'I ___ a car. (أملك)', ['has', 'am', 'do', 'have'], 3, 'Use have to own.', 'استخدم have للملكية.'),
    Gq('Which is the question for a price?', 'أي سؤال للسعر؟', ['How much is it?', 'How many is it?', 'What is it?', 'Who is it?'], 0, 'How much for price and uncountables.', 'How much للسعر.'),
    Gq('Choose the correct question', 'اختر السؤال الصحيح', ['Where do you lives?', 'Where do you live?', 'Where you live?', 'Where live you?'], 1, 'Question word + do + subject + verb.', 'أداة + do + فاعل + فعل.'),
    Gq('Past of work', 'ماضي work', ['works', 'working', 'worked', 'worken'], 2, 'Regular verbs add -ed.', 'المنتظمة تضيف ‎-ed.'),
    Gq('Past of go', 'ماضي go', ['goed', 'gone to', 'going', 'went'], 3, 'Irregular: go, went.', 'شاذ: go وwent.'),
    Gq('Past of eat', 'ماضي eat', ['ate', 'eated', 'eaten up', 'eating'], 0, 'Irregular: eat, ate.', 'شاذ: eat وate.'),
    Gq('Choose the correct negative past', 'اختر النفي الصحيح في الماضي', ['I no go did.', 'I did not go.', 'I did not went.', 'I not did go.'], 1, 'did + base verb.', 'did + الفعل الأصلي.'),
    Gq('Which sound is like Arabic ث?', 'أي صوت مثل ث؟', ['sh', 'ng', 'th in think', 'th in this'], 2, 'Voiceless th is ث.', 'th بلا جهر هي ث.'),
    Gq('Which sound is like Arabic ذ?', 'أي صوت مثل ذ؟', ['th in think', 'f', 'v', 'th in this'], 3, 'Voiced th is ذ.', 'th مجهورة هي ذ.'),
    Gq('Which pair differs only by p and b?', 'أي زوج يختلف في p وb فقط؟', ['pen, Ben', 'ship, sheep', 'very, ferry', 'sit, set'], 0, 'Arabic speakers often say b for p.', 'يقول العرب b بدل p.'),
    Gq('How is ng in sing said?', 'كيف تُنطق ng في sing؟', ['only g', 'one nasal sound', 'n then g', 'only n'], 1, 'One sound, no hard g.', 'صوت واحد بلا g.'),
    Gq('Which word has a silent k?', 'أي كلمة فيها k صامتة؟', ['key', 'milk', 'knife', 'kitchen'], 2, 'Knife: the k is silent.', 'k في knife صامتة.'),
  ],
);
