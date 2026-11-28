import type { Lang } from "./site";

export type IconName = "calendar" | "bell" | "offline" | "box" | "chart" | "text" | "users" | "shield" | "heart";

export type Dict = {
  lang: Lang;
  dir: "rtl" | "ltr";
  brand: string;
  brandAlt: string;
  meta: { title: string; description: string; ogLocale: string };
  nav: { features: string; caregiver: string; how: string; status: string; faq: string; skip: string; menu: string };
  switchLang: { label: string; short: string };
  hero: {
    badge: string;
    title: string;
    lead: string;
    ctaPrimary: string;
    ctaSecondary: string;
    playSoon: string;
    note: string;
    mockNote: string;
  };
  mock: {
    today: string;
    progress: string;
    items: { name: string; time: string; state: "done" | "next" | "later"; stateLabel: string }[];
    alarmTitle: string;
    alarmName: string;
    alarmDose: string;
    taken: string;
    snooze: string;
    skip: string;
    time: string;
  };
  features: {
    title: string;
    lead: string;
    items: { icon: IconName; title: string; body: string }[];
  };
  caregiver: {
    badge: string;
    title: string;
    lead: string;
    pillars: {
      icon: IconName;
      title: string;
      body: string;
    }[];
    demo: {
      title: string;
      patientName: string;
      patientRelation: string;
      statusTag: string;
      medName: string;
      medDose: string;
      criticalBadge: string;
      summary: string;
      timelineTitle: string;
      timeline: { time: string; text: string; state: "snooze" | "alert" | "call" }[];
      whatsappAction: string;
      takeOnBehalfAction: string;
      takeOnBehalfDone: string;
      footerNote: string;
    };
  };
  how: { title: string; steps: { title: string; body: string }[] };
  status: {
    title: string;
    lead: string;
    columns: { title: string; tone: "done" | "doing" | "later"; items: string[] }[];
  };
  privacy: { title: string; body: string; disclaimerTitle: string; disclaimer: string };
  privacyPage: {
    title: string;
    lead: string;
    backHome: string;
    sections: { heading: string; body: string }[];
  };
  notFound: {
    title: string;
    lead: string;
    backHome: string;
  };
  waitlist: {
    title: string;
    lead: string;
    label: string;
    placeholder: string;
    button: string;
    sending: string;
    success: string;
    error: string;
    invalid: string;
    mailtoText: string;
    mailtoSubject: string;
    fine: string;
    consentText: string;
    privacyLinkText: string;
  };
  faq: { title: string; items: { q: string; a: string }[] };
  footer: { tagline: string; contact: string; github: string; privacy: string; rights: string };
};

const ar: Dict = {
  lang: "ar",
  dir: "rtl",
  brand: "جرعتي",
  brandAlt: "Jor'ati",
  meta: {
    title: "جرعتي — منبّه أدوية بسيط وواضح بالعربي",
    description:
      "جرعتي تطبيق أندرويد لتذكيرك بمواعيد الدواء، معمول لكبار السن ولمن يرعاهم. جداول مرنة، يشتغل بدون إنترنت، وبالعربي أولاً. قيد التطوير حالياً.",
    ogLocale: "ar_EG",
  },
  nav: {
    features: "المميزات",
    caregiver: "شبكة أمان المرافق",
    how: "إزاي بيشتغل",
    status: "وصلنا فين",
    faq: "أسئلة",
    skip: "تخطّى إلى المحتوى",
    menu: "القائمة",
  },
  switchLang: { label: "English version", short: "EN" },
  hero: {
    badge: "قيد التطوير · تطبيق أندرويد",
    title: "ميعاد دوائك في وقته",
    lead: "منبّه أدوية بسيط وواضح، معمول لكبار السن ولمن بيرعاهم. بتضيف الدوا والجدول مرة واحدة، وجرعتي تفكّرك في ميعادها وتشتغل من غير إنترنت.",
    ctaPrimary: "أبلغني عند الإطلاق",
    ctaSecondary: "إزاي بيشتغل؟",
    playSoon: "قريباً على Google Play",
    note: "لسه بنختبره. مفيش وعود فاضية، وقسم «وصلنا فين» تحت بيقولك الحقيقة.",
    mockNote: "تصميم توضيحي لشكل التطبيق، وممكن يتغيّر قبل الإطلاق.",
  },
  mock: {
    today: "النهارده",
    progress: "٢ من ٤ جرعات",
    items: [
      { name: "فيتامين د", time: "٠٨:٠٠ ص", state: "done", stateLabel: "اتاخدت" },
      { name: "أوميغا ٣", time: "٠٢:٠٠ م", state: "next", stateLabel: "الجاية" },
      { name: "كالسيوم", time: "٠٩:٠٠ م", state: "later", stateLabel: "لسه" },
    ],
    alarmTitle: "حان وقت دوائك",
    alarmName: "أوميغا ٣",
    alarmDose: "كبسولة واحدة بعد الأكل",
    taken: "تم الأخذ",
    snooze: "أجّل ١٠ دقايق",
    skip: "تخطّى",
    time: "٠٢:٠٠",
  },
  features: {
    title: "كل اللي محتاجه، من غير تعقيد",
    lead: "كل حاجة معمولة عشان تتفهم من أول نظرة، وبأزرار كبيرة وكلام بسيط.",
    items: [
      {
        icon: "calendar",
        title: "جداول مرنة",
        body: "كل يوم، أو أيام معيّنة في الأسبوع، أو كل عدد ساعات، أو كل عدد أيام، أو دورات، أو تواريخ تختارها بنفسك للأدوية غير المنتظمة.",
      },
      {
        icon: "bell",
        title: "تنبيه تتصرف فيه فوراً",
        body: "من الإشعار نفسه تضغط «تم الأخذ» أو «أجّل» أو «تخطّى»، من غير ما تفتح التطبيق.",
      },
      {
        icon: "offline",
        title: "بدون إنترنت",
        body: "أدويتك وجرعاتك محفوظة على موبايلك. التذكير مش مربوط بالنت.",
      },
      {
        icon: "box",
        title: "متابعة المخزون",
        body: "سجّل عدد الحبوب اللي عندك، وجرعتي تنبّهك قبل ما تخلص.",
      },
      {
        icon: "chart",
        title: "متابعة الالتزام",
        body: "شوف إيه اللي اتاخد وإيه اللي اتفوّت، عشان تعرف التزامك ماشي إزاي.",
      },
      {
        icon: "text",
        title: "عربي أولاً",
        body: "واجهة من اليمين لليسار بالكامل، وخط كبير، وألوان واضحة، وأزرار سهلة الضغط.",
      },
      {
        icon: "users",
        title: "شبكة أمان المرافق",
        body: "لو بترعى والدك أو والدتك، هتعرف لو الدوا اتاخد أو اتأجل، وتتدخل فوراً لو اتفوّتت جرعة مهمة.",
      },
    ],
  },
  caregiver: {
    badge: "تطبيق فائق المرونة · Resilient Safety Net",
    title: "المرافق مش بس متفرّج.. شبكة أمان ذكية لوالدك وعائلتك",
    lead:
      "المنبّه العادي لو رن والمريض نايم أو طفّاه عشان يسكته، الجرعة بتضيع. في جرعتي صممنا التطبيق كـ Resilient Application لا يعتمد على الصدفة؛ تتبّع ذكي لتفاعل المريض مع المنبه، وتصعيد فوري للمرافق لو كانت الجرعة حرجة.",
    pillars: [
      {
        icon: "shield",
        title: "تحديد أهمية الدواء (حرجة vs عادية)",
        body: "أدوية الضغط والقلب والسيولة أدوية مصيرية ما ينفعش تفوت. جرعتي بتتيح لك تحديد أهمية كل دواء، عشان التنبيهات والتصعيد يكون للحاجات اللي فارقة بجد.",
      },
      {
        icon: "bell",
        title: "تتبّع التفاعل الحقيقي مع المنبه",
        body: "المرافق بيشوف التفاصيل كاملة: هل والده ضغط «تم الأخذ»، هل عمل «غفوة» مرتين وبعدين لغى، ولا المنبه رن ومحدش لمس الموبايل خالص؟",
      },
      {
        icon: "users",
        title: "تصعيد ذكي وتدخّل بلمسة واحدة",
        body: "لو الجرعة الحرجة اتفوّتت أو اتلغت، المرافق بيستلم إشعار فوري مع زر مباشر للاطمئنان عبر واتساب أو مكالمة هاتفية، أو تسجيل أخذ الجرعة نيابة عنه.",
      },
      {
        icon: "offline",
        title: "استقلالية للمريض ومزامنة سحابية آمنة",
        body: "المريض بيستخدم التطبيق باستقلالية تامة وبدون نت والتنبيه بيرن محلياً بصوت واضح. وبمجرد توفر اتصال، البيانات بتتزامن لحظياً للمرافق في نفس التطبيق.",
      },
    ],
    demo: {
      title: "لوحة اطمئنان المرافق (Peace-of-Mind)",
      patientName: "الحاج أحمد (الوالد)",
      patientRelation: "متابعة من نفس التطبيق",
      statusTag: "تنبيه: جرعة حرجة متأخرة ⚠️",
      medName: "كونكور ٥ ملجم (ضغط الدم)",
      medDose: "قرص واحد صباحاً مع كوب ماء",
      criticalBadge: "جرعة حرجة 🔴",
      summary: "رن المنبه ٠٨:٠٠ ص، تم التأجيل مرتين (٠٨:١٠ و ٠٨:٢٠)، ثم تم إيقاف التنبيه دون تأكيد الأخذ.",
      timelineTitle: "سجل التفاعل الحي مع التنبيه:",
      timeline: [
        { time: "٠٨:٠٠ ص", text: "رن منبه الجرعة الصباحية على هاتف الوالد", state: "snooze" },
        { time: "٠٨:١٠ ص", text: "تم تأجيل المنبه (غفوة أولى)", state: "snooze" },
        { time: "٠٨:٢٠ ص", text: "تم تأجيل المنبه (غفوة ثانية)", state: "snooze" },
        { time: "٠٨:٣٠ ص", text: "تم إيقاف المنبه ولم تسجل الجرعة! (تصعيد فوري للمرافق)", state: "alert" },
      ],
      whatsappAction: "اطمئن على الوالد عبر واتساب",
      takeOnBehalfAction: "تأكيد أخذ الجرعة نيابة عنه",
      takeOnBehalfDone: "تم تسجيل الأخذ بواسطة الابن",
      footerNote: "يمكن للمرافق الاتصال فوراً بالوالد أو تسجيل إعطائه الدواء بنفسه.",
    },
  },
  how: {
    title: "ثلاث خطوات وخلاص",
    steps: [
      { title: "ضيف دواءك", body: "اكتب اسمه، واختار الجدول: كل يوم، أو أيام معيّنة، أو كل كام ساعة." },
      { title: "جرعتي تجهّز المنبّهات", body: "التطبيق يحسب مواعيد الجرعات الجاية ويضبط التنبيهات على موبايلك." },
      { title: "اضغط من الإشعار", body: "لما يرن، اضغط «تم الأخذ» أو «أجّل». والباقي على جرعتي." },
    ],
  },
  status: {
    title: "وصلنا فين؟",
    lead: "التطبيق شغال ومتجرب، وده اللي اتبنى واللي بنجهزه دلوقتي.",
    columns: [
      {
        title: "اتبنى وشغال دلوقتي",
        tone: "done",
        items: [
          "إضافة الأدوية وجداول الجرعات بمواعيد مرنة",
          "تسجيل الجرعات (أُخذت / أُجلت / أُلغيت)",
          "تنبيهات المنبه المحلية على الهاتف بدون إنترنت",
          "متابعة كمية الدواء والتنبيه عند قرب انتهاء المخزون",
          "تقارير وإحصائيات الالتزام الدوائي على جهازك",
          "واجهة واضحة بخط كبير بالعربي والإنجليزي",
        ],
      },
      {
        title: "بنشتغل عليه",
        tone: "doing",
        items: [
          "اختبار دقة المنبه في الخلفية على أجهزة مختلفة (سامسونج، شاومي، أوبو)",
          "تحسين سهولة الاستخدام وحجم الأزرار لكبار السن",
          "إعداد ملف التثبيت المباشر (APK)",
        ],
      },
      {
        title: "في خطتنا لاحقاً",
        tone: "later",
        items: [
          "متابعة المرافق واطمئنان العائلة على الجرعات",
          "مزامنة احتياطية بين أجهزة العائلة",
          "النشر الرسمي على متجر Google Play",
        ],
      },
    ],
  },
  privacy: {
    title: "بياناتك محفوظة على جهازك فقط",
    body: "أدويتك وجدولك وسجل جرعاتك كلها محفوظة محلياً على موبايلك ولا تغادره. التطبيق يعمل بدون إنترنت ولا يتطلب تسجيل حساب.",
    disclaimerTitle: "تنبيه مهم",
    disclaimer:
      "جرعتي أداة تذكير فقط، وليست نصيحة طبية. اتبع دايماً تعليمات دكتورك أو الصيدلي في الجرعات والمواعيد.",
  },
  privacyPage: {
    title: "سياسة الخصوصية",
    lead: "نحن نحترم خصوصيتك وخصوصية عائلتك بالكامل. هذه الصفحة توضح بشفافية وبكلام بسيط كيف نتعامل مع بياناتك.",
    backHome: "العودة للرئيسية",
    sections: [
      {
        heading: "ما الذي تجمعه هذه الصفحة؟",
        body: "إذا قمت بالتسجيل في قائمة الانتظار، نجمع فقط عنوان البريد الإلكتروني الذي تكتبه بنفسك. لا نجمع اسمك، ولا موقعك، ولا أي بيانات شخصية أخرى.",
      },
      {
        heading: "كيف نستخدم بريدك الإلكتروني؟",
        body: "نستخدم بريدك فقط لإرسال إشعار واحد عند إطلاق التطبيق أو توفر النسخة التجريبية. لن نرسل لك أي رسائل إعلانية ولن نبيع أو نشارك بريدك مع أي طرف ثالث إطلاقاً.",
      },
      {
        heading: "تطبيق جرعتي يعمل محلياً وبدون إنترنت",
        body: "التطبيق نفسه مصمم ليعمل بدون إنترنت (Offline-first). قائمة أدويتك، ومواعيد جرعاتك، وتنبيهاتك، وسجل التزامك كلها تُحفظ محلياً على هاتفك ولا تُرفع إلى أي خوادم خارجية.",
      },
      {
        heading: "طلب حذف بياناتك",
        body: "يمكنك في أي وقت طلب حذف بريدك الإلكتروني من قائمة الانتظار نهائياً عبر مراسلتنا مباشرة على moaazali3@gmail.com وسيتم الحذف فوراً.",
      },
    ],
  },
  notFound: {
    title: "الصفحة غير موجودة",
    lead: "عذراً، الرابط الذي تحاول الوصول إليه غير موجود أو تم نقله.",
    backHome: "العودة إلى الصفحة الرئيسية",
  },
  waitlist: {
    title: "عايز تعرف أول ما ينزل؟",
    lead: "اكتب إيميلك وهنبلغك لما النسخة الأولى تبقى جاهزة. رسالة واحدة بس، ومفيش إزعاج.",
    label: "البريد الإلكتروني",
    placeholder: "name@example.com",
    button: "أبلغني",
    sending: "جاري الإرسال…",
    success: "تمام! سجّلنا إيميلك وهنبلغك عند الإطلاق.",
    error: "حصلت مشكلة. جرّب تاني بعد شوية.",
    invalid: "اكتب إيميل صحيح من فضلك.",
    mailtoText: "أو ابعت لنا رسالة مباشرة",
    mailtoSubject: "أبلغوني عند إطلاق جرعتي",
    fine: "بنستخدم إيميلك لرسالة الإطلاق فقط.",
    consentText: "بتسجيل بريدك، أنت توافق على",
    privacyLinkText: "سياسة الخصوصية",
  },
  faq: {
    title: "أسئلة شائعة",
    items: [
      {
        q: "إمتى هينزل؟",
        a: "لسه قيد التطوير ومفيش ميعاد محدد. سجّل إيميلك فوق وهنبلغك، ولينك Google Play هيتحط هنا أول ما يتجهّز.",
      },
      {
        q: "هيشتغل على الآيفون؟",
        a: "لا، حالياً أندرويد بس. مفيش خطة معلنة لنسخة آيفون.",
      },
      {
        q: "هل المنبّه مضمون على كل الموبايلات؟",
        a: "مش هنوعدك بـ١٠٠٪. بعض موبايلات أندرويد (زي شاومي وأوبو وهواوي) بتقفل التطبيقات في الخلفية لتوفير البطارية. جرعتي معمولة عشان تتعامل مع ده، وفيها شاشة بتقولك تظبط إيه، وبنختبرها دلوقتي على موبايلات مختلفة.",
      },
      {
        q: "هل يشتغل من غير إنترنت؟",
        a: "أيوه. الأدوية والجداول والتنبيهات كلها على موبايلك ومش محتاجة نت.",
      },
      {
        q: "هل يغني عن الدكتور أو الصيدلي؟",
        a: "لا. جرعتي بتفكّرك بس. الجرعات والمواعيد بتتحدد من دكتورك أو الصيدلي.",
      },
      {
        q: "إزاي ميزة المرافق بتشتغل وتطمني على والدي؟",
        a: "جرعتي بيجمع بين استقلالية المريض وشبكة أمان العائلة. المنبه بيرن على هاتف والدك حتى لو مفيش إنترنت. لو كانت الجرعة مصنفة كـ «حرجة» (زي أدوية القلب أو الضغط) ووالدك أجّل المنبه أو لغاه وما اخدش الدوا، التطبيق بيصعّد تنبيه فوري لهاتفك كمرافق، وبزر واحد تقدر تطمن عليه عبر واتساب أو تسجل إنك أعطيته الجرعة نيابة عنه.",
      },
      {
        q: "هل المرافق بيحتاج ينزل تطبيق مختلف؟",
        a: "لا، نفس تطبيق «جرعتي» للطرفين. تقدر تربط حساب والدك برمز مشاركة بسيط وتتنقل بسلاسة بين وضع المريض ووضع المرافق.",
      },
    ],
  },
  footer: {
    tagline: "ميعاد دوائك في وقته.",
    contact: "تواصل معنا",
    github: "الكود على GitHub",
    privacy: "سياسة الخصوصية",
    rights: "جميع الحقوق محفوظة",
  },
};

const en: Dict = {
  lang: "en",
  dir: "ltr",
  brand: "Jor'ati",
  brandAlt: "جرعتي",
  meta: {
    title: "Jor'ati — A clear, simple medication reminder for Android",
    description:
      "Jor'ati is an Android app that reminds you when to take your medicine. Built for older adults and the people who care for them: flexible schedules, works offline, Arabic-first. In development.",
    ogLocale: "en_US",
  },
  nav: {
    features: "Features",
    caregiver: "Caregiver & Safety",
    how: "How it works",
    status: "Status",
    faq: "FAQ",
    skip: "Skip to content",
    menu: "Menu",
  },
  switchLang: { label: "النسخة العربية", short: "عربي" },
  hero: {
    badge: "In development · Android app",
    title: "Your medicine, right on time",
    lead: "A clear, simple medication reminder built for older adults and the people who care for them. Add a medicine and its schedule once, and Jor'ati reminds you at the right time, even without internet.",
    ctaPrimary: "Notify me at launch",
    ctaSecondary: "How it works",
    playSoon: "Coming soon to Google Play",
    note: "We're still testing it. No empty promises, and the Status section below tells you the truth.",
    mockNote: "Illustrative design of the app. It may change before launch.",
  },
  mock: {
    today: "Today",
    progress: "2 of 4 doses",
    items: [
      { name: "Vitamin D", time: "8:00 AM", state: "done", stateLabel: "Taken" },
      { name: "Omega-3", time: "2:00 PM", state: "next", stateLabel: "Next" },
      { name: "Calcium", time: "9:00 PM", state: "later", stateLabel: "Later" },
    ],
    alarmTitle: "Time for your medicine",
    alarmName: "Omega-3",
    alarmDose: "One capsule after a meal",
    taken: "Taken",
    snooze: "Snooze 10 min",
    skip: "Skip",
    time: "2:00",
  },
  features: {
    title: "Everything you need, nothing you don't",
    lead: "Every screen is made to be understood at a glance, with big buttons and plain words.",
    items: [
      {
        icon: "calendar",
        title: "Flexible schedules",
        body: "Every day, specific weekdays, every X hours, every X days, on/off cycles, or dates you pick yourself for irregular medicines.",
      },
      {
        icon: "bell",
        title: "Act right from the alert",
        body: "Tap Taken, Snooze or Skip in the notification itself, without opening the app.",
      },
      {
        icon: "offline",
        title: "Works offline",
        body: "Your medicines and doses live on your phone. Reminders don't depend on the internet.",
      },
      {
        icon: "box",
        title: "Stock tracking",
        body: "Enter how many pills you have, and Jor'ati warns you before you run out.",
      },
      {
        icon: "chart",
        title: "Adherence tracking",
        body: "See what was taken and what was missed, so you know how you're doing.",
      },
      {
        icon: "text",
        title: "Arabic-first",
        body: "Full right-to-left layout, large text, clear colours and easy-to-tap buttons. English is fully supported too.",
      },
      {
        icon: "users",
        title: "Caregiver Safety Net",
        body: "If caring for an elderly parent, track whether doses were taken or snoozed, and step in immediately if a critical dose is missed.",
      },
    ],
  },
  caregiver: {
    badge: "Resilient Safety Net · Built for Families",
    title: "Caregivers Aren't Just Spectators — A Real Safety Net for Parents",
    lead:
      "A normal reminder fails if the patient is asleep, snoozes repeatedly, or silences the alarm without taking the dose. In Jorati, we designed a Resilient Application: local alarms that never fail for the patient, paired with deep interaction tracking and instant escalation for family caregivers.",
    pillars: [
      {
        icon: "shield",
        title: "Medication Criticality (Critical vs Routine)",
        body: "Blood pressure, cardiac, and blood-thinner medications cannot be missed. Jorati lets you designate criticality so escalations only trigger for doses that truly matter.",
      },
      {
        icon: "bell",
        title: "Deep Interaction Tracking",
        body: "Caregivers see the real story: did your parent confirm 'Taken', did they snooze twice and dismiss, or did the alarm ring completely unacknowledged?",
      },
      {
        icon: "users",
        title: "Smart Escalation & 1-Tap Intervention",
        body: "When a critical dose is missed or repeatedly dismissed, caregivers receive an urgent notification with a 1-tap WhatsApp check-in or phone call, plus 'Take on Behalf'.",
      },
      {
        icon: "offline",
        title: "Offline Patient Independence & Safe Sync",
        body: "The patient uses the app with zero internet dependency and loud local alarms. As soon as a connection is available, status syncs securely to the caregiver in the same app.",
      },
    ],
    demo: {
      title: "Caregiver Peace-of-Mind View",
      patientName: "Father (Ahmed)",
      patientRelation: "Monitored directly in the same app",
      statusTag: "Attention: Critical Dose Missed ⚠️",
      medName: "Concor 5mg (Blood Pressure)",
      medDose: "1 tablet in morning with water",
      criticalBadge: "Critical Dose 🔴",
      summary: "Alarm rang at 08:00 AM, snoozed twice (08:10 & 08:20), then silenced without dose confirmation.",
      timelineTitle: "Live Alarm Interaction Log:",
      timeline: [
        { time: "08:00 AM", text: "Morning critical dose alarm sounded on father's device", state: "snooze" },
        { time: "08:10 AM", text: "Alarm snoozed (1st snooze)", state: "snooze" },
        { time: "08:20 AM", text: "Alarm snoozed (2nd snooze)", state: "snooze" },
        { time: "08:30 AM", text: "Alarm silenced without confirmation! (Escalated to caregiver)", state: "alert" },
      ],
      whatsappAction: "Check in with Father via WhatsApp",
      takeOnBehalfAction: "Confirm Taken on Behalf",
      takeOnBehalfDone: "Dose recorded by caregiver",
      footerNote: "Caregivers can immediately reach out or record that they administered the dose in person.",
    },
  },
  how: {
    title: "Three steps, that's it",
    steps: [
      { title: "Add your medicine", body: "Type its name and pick a schedule: daily, certain weekdays, or every few hours." },
      { title: "Jor'ati sets the alarms", body: "The app works out your upcoming doses and schedules the reminders on your phone." },
      { title: "Tap from the alert", body: "When it rings, tap Taken or Snooze. Jor'ati handles the rest." },
    ],
  },
  status: {
    title: "Where are we?",
    lead: "The app is live and being actively tested. Here's what's built and what's next.",
    columns: [
      {
        title: "Built and working",
        tone: "done",
        items: [
          "Adding medicines and flexible schedules",
          "Dose logging (Taken / Snoozed / Skipped)",
          "Local reminders on your phone without internet",
          "Inventory tracking and low-stock alerts",
          "Adherence analytics and history on your device",
          "Clear, senior-friendly Arabic and English interfaces",
        ],
      },
      {
        title: "In progress",
        tone: "doing",
        items: [
          "Testing background alarms across phone brands (Samsung, Xiaomi, Oppo)",
          "Fine-tuning ergonomics and button sizing for older adults",
          "Direct APK download package for Android",
        ],
      },
      {
        title: "Coming later",
        tone: "later",
        items: [
          "Caregiver follow-up and peace-of-mind alerts",
          "Family sync between devices",
          "Official release on Google Play",
        ],
      },
    ],
  },
  privacy: {
    title: "Your data stays on your phone",
    body: "Your medicines, schedule, and dose history are stored strictly on your device. Jor'ati runs entirely offline and requires no account.",
    disclaimerTitle: "Important",
    disclaimer:
      "Jor'ati is a reminder tool, not medical advice. Always follow your doctor's or pharmacist's instructions for doses and timing.",
  },
  privacyPage: {
    title: "Privacy Policy",
    lead: "We completely respect your privacy and your family's dignity. This page plainly explains how your data is handled.",
    backHome: "Back to Home",
    sections: [
      {
        heading: "What does this website collect?",
        body: "If you join the waitlist, we only collect the email address you type in. We do not collect your name, location, or any other personal details.",
      },
      {
        heading: "How is your email used?",
        body: "We only use your email to send a single notification when the app or beta is ready. We will never send marketing spam, nor will we sell or share your address.",
      },
      {
        heading: "Jor'ati app works offline-first",
        body: "The app itself is designed to work completely offline. Your medicines, dose times, reminders, and adherence history remain stored safely on your phone and are not uploaded to external servers.",
      },
      {
        heading: "Requesting data deletion",
        body: "You can ask to have your email removed from the waitlist at any time by emailing us at moaazali3@gmail.com, and it will be deleted immediately.",
      },
    ],
  },
  notFound: {
    title: "Page Not Found",
    lead: "Sorry, the page you are looking for does not exist or has been moved.",
    backHome: "Back to Home",
  },
  waitlist: {
    title: "Want to know when it's out?",
    lead: "Leave your email and we'll tell you when the first version is ready. One message, no spam.",
    label: "Email address",
    placeholder: "name@example.com",
    button: "Notify me",
    sending: "Sending…",
    success: "Done! We saved your email and will let you know at launch.",
    error: "Something went wrong. Please try again in a bit.",
    invalid: "Please enter a valid email.",
    mailtoText: "Or send us a message directly",
    mailtoSubject: "Notify me when Jor'ati launches",
    fine: "We only use your email for the launch message.",
    consentText: "By submitting, you agree to our",
    privacyLinkText: "Privacy Policy",
  },
  faq: {
    title: "Frequently asked questions",
    items: [
      {
        q: "When will it be released?",
        a: "It's still in development and there's no fixed date. Leave your email above and we'll let you know. The Google Play link will appear here as soon as it's ready.",
      },
      {
        q: "Will it work on iPhone?",
        a: "No, Android only for now. There's no announced plan for an iPhone version.",
      },
      {
        q: "Are the reminders guaranteed on every phone?",
        a: "We won't promise 100%. Some Android phones (such as Xiaomi, Oppo and Huawei) shut down background apps to save battery. Jor'ati is built to deal with that and includes a screen that tells you what to adjust, and we're testing it on different phones right now.",
      },
      {
        q: "Does it work without internet?",
        a: "Yes. Medicines, schedules and alerts all live on your phone and need no connection.",
      },
      {
        q: "Does it replace my doctor or pharmacist?",
        a: "No. Jor'ati only reminds you. Doses and timing come from your doctor or pharmacist.",
      },
      {
        q: "How does the Caregiver safety net work in practice?",
        a: "Jor'ati blends patient autonomy with family reassurance. The alarm sounds locally on your parent's phone even without internet. If a dose marked as 'critical' (such as cardiac or blood pressure pills) is snoozed repeatedly or silenced without intake confirmation, the app immediately escalates an alert to your phone. With one tap, you can check in via WhatsApp or mark that you administered the dose on their behalf.",
      },
      {
        q: "Does the caregiver need to install a separate app?",
        a: "No, both patient and caregiver use the exact same Jor'ati app. You simply link via an invite code and switch smoothly between Patient and Caregiver modes.",
      },
    ],
  },
  footer: {
    tagline: "Your medicine, right on time.",
    contact: "Contact",
    github: "Source on GitHub",
    privacy: "Privacy Policy",
    rights: "All rights reserved",
  },
};

export const DICTS: Record<Lang, Dict> = { ar, en };
