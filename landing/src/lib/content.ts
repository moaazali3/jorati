import type { Lang } from "./site";

export type IconName = "calendar" | "bell" | "offline" | "box" | "chart" | "text";

export type Dict = {
  lang: Lang;
  dir: "rtl" | "ltr";
  brand: string;
  brandAlt: string;
  meta: { title: string; description: string; ogLocale: string };
  nav: { features: string; how: string; status: string; faq: string; skip: string; menu: string };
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
  how: { title: string; steps: { title: string; body: string }[] };
  status: {
    title: string;
    lead: string;
    columns: { title: string; tone: "done" | "doing" | "later"; items: string[] }[];
  };
  privacy: { title: string; body: string; disclaimerTitle: string; disclaimer: string };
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
  };
  faq: { title: string; items: { q: string; a: string }[] };
  footer: { tagline: string; contact: string; github: string; rights: string };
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
    ],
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
          "إضافة الأدوية وجداولها المتقدمة",
          "تسجيل الجرعات (أُخذت / أُجلت / أُلغيت)",
          "متابعة المخزون والتنبيه قبل النفاد",
          "تقارير وإحصائيات الالتزام الدوائي",
          "واجهة عربي وإنجليزي متكاملة",
          "سيرفر سحابي ومزامنة لحفظ البيانات (PostgreSQL)",
          "لوحة رعاية ومتابعة للمرافقين (الاطمئنان على الوالد)",
        ],
      },
      {
        title: "بنشتغل عليه",
        tone: "doing",
        items: [
          "اختبار المنبهات على موبايلات شركات مختلفة",
          "تحسين تجربة الاستخدام لكبار السن",
          "تنبيهات الإشعارات الفورية للجرعات الحرجة",
          "بناء نسخة الـ APK النهائية وتوزيعها",
        ],
      },
      {
        title: "قريباً",
        tone: "later",
        items: [
          "النشر الرسمي على Google Play",
          "مزامنة أجهزة إضافية داخل العائلة",
        ],
      },
    ],
  },
  privacy: {
    title: "بياناتك بأمان تام",
    body: "بياناتك مشفرة ومحفوظة بأمان محلياً على جهازك وتعمل بدون إنترنت، مع إمكانية المزامنة السحابية المشفرة اختيارياً لتمكين ميزة متابعة المرافق والعائلة بأعلى درجات الخصوصية.",
    disclaimerTitle: "تنبيه مهم",
    disclaimer:
      "جرعتي أداة تذكير فقط، وليست نصيحة طبية. اتبع دايماً تعليمات دكتورك أو الصيدلي في الجرعات والمواعيد.",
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
    ],
  },
  footer: {
    tagline: "ميعاد دوائك في وقته.",
    contact: "تواصل معنا",
    github: "الكود على GitHub",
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
    ],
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
          "Inventory tracking and low-stock alerts",
          "Adherence analytics and reporting",
          "Full Arabic & English support",
          "Cloud synchronization & PostgreSQL database",
          "Caregiver live monitoring dashboard",
        ],
      },
      {
        title: "In progress",
        tone: "doing",
        items: [
          "Testing reminders across phone brands",
          "Polishing the design for older adults",
          "Critical dose caregiver push alerts",
          "Release APK build and beta testing",
        ],
      },
      {
        title: "Coming soon",
        tone: "later",
        items: [
          "Official Google Play launch",
          "Multi-family member sync",
        ],
      },
    ],
  },
  privacy: {
    title: "Your data stays safe",
    body: "Your data is securely stored locally on your device and works 100% offline, with optional encrypted cloud sync to power the caregiver peace-of-mind feature safely.",
    disclaimerTitle: "Important",
    disclaimer:
      "Jor'ati is a reminder tool, not medical advice. Always follow your doctor's or pharmacist's instructions for doses and timing.",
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
    ],
  },
  footer: {
    tagline: "Your medicine, right on time.",
    contact: "Contact",
    github: "Source on GitHub",
    rights: "All rights reserved",
  },
};

export const DICTS: Record<Lang, Dict> = { ar, en };
