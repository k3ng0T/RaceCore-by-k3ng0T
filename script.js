const translations = {
    en: {
        nav_home: "Home",
        nav_info: "Information",
        nav_faq: "Guide / FAQ",

        hero_desc: "An advanced Minecraft datapack that transforms your gameplay. Choose your race, master unique abilities, and dominate the world.",
        dl_datapack: "Download Datapack (en)",
        dl_resourcepack: "Download Datapack (ru)",

        // Info Section
        info_title: "Available Races",
        info_desc: "Choose your path and master unique abilities. Each race offers a completely different playstyle.",

        race_dwarf: "Dwarf",
        dwarf_trait1: "Reduced size (1.5 blocks)",
        dwarf_trait2: "Slower (-15% speed)",
        dwarf_trait3: "Haste underground:",
        dwarf_trait3_1: "Haste IV below Y 50",
        dwarf_trait3_2: "Haste VI below Y -25",

        race_vampire: "Vampire",
        vampire_day: "Daytime:",
        vampire_day1: "-15% Speed",
        vampire_day2: "-20% Strength",
        vampire_day3: "18 HP (-2 from normal)",
        vampire_night: "Nighttime:",
        vampire_night1: "+15% Speed",
        vampire_night2: "+20% Strength",
        vampire_night3: "24 HP (+4 from normal)",

        race_giant: "Giant",
        giant_trait1: "Larger size (2 blocks)",
        giant_trait1_1: "Jumps higher (1.5 blocks)",
        giant_trait2: "Resistance I",
        giant_trait3: "Reduced knockback (15%)",

        // FAQ Section
        faq_title: "Server Guide",
        faq_desc: "Essential commands for server administrators to manage the datapack.",
        cmd_start_title: "Start the Game",
        cmd_start_desc: "Initializes the datapack and prepares players.",
        cmd_roll_title: "Roll Races",
        cmd_roll_desc: "Randomly assigns a race to participants.",
        cmd_stop_title: "Stop the Game",
        cmd_stop_desc: "Ends the current game and cleans up.",

        footer_text: "RaceCore Datapack by k3ng0T &copy; 2026"
    },
    ru: {
        nav_home: "Главная",
        nav_info: "Информация",
        nav_faq: "Гайд / FAQ",

        hero_desc: "Продвинутый датапак для Minecraft, который изменит ваш геймплей. Выберите расу, освойте уникальные способности и доминируйте в мире.",
        dl_datapack: "Скачать Датапак (en)",
        dl_resourcepack: "Скачать Ресурспак (ru)",

        // Info Section
        info_title: "Доступные Расы",
        info_desc: "Выберите свой путь и освойте уникальные способности. Каждая раса предлагает совершенно разный стиль игры.",

        race_dwarf: "Дворф",
        dwarf_trait1: "Уменьшенный размер (1.5 блока)",
        dwarf_trait2: "Медленнее чем другие (-15% к скорости)",
        dwarf_trait3: "Спешка под землей:",
        dwarf_trait3_1: "Спешка IV ниже 50 высоты",
        dwarf_trait3_2: "Спешка VI ниже -25 высоты",

        race_vampire: "Вампир",
        vampire_day: "Днем:",
        vampire_day1: "-15% к скорости",
        vampire_day2: "-20% от силы",
        vampire_day3: "18 HP (на -2 от обычного)",
        vampire_night: "Ночь:",
        vampire_night1: "+15% к скорости",
        vampire_night2: "+20% к силе",
        vampire_night3: "24 HP (+4 от обычного)",

        race_giant: "Гигант",
        giant_trait1: "Выше размер (2 блока)",
        giant_trait1_1: "Прыгает выше (1.5 блока)",
        giant_trait2: "Сопротивление к урону I",
        giant_trait3: "Меньше отталкивается (15%)",

        // FAQ Section
        faq_title: "Руководство по серверу",
        faq_desc: "Основные команды для администраторов сервера для управления датапаком.",
        cmd_start_title: "Начать игру",
        cmd_start_desc: "Инициализирует датапак и подготавливает игроков.",
        cmd_roll_title: "Выбрать расы",
        cmd_roll_desc: "Случайным образом назначает расу участникам.",
        cmd_stop_title: "Остановить игру",
        cmd_stop_desc: "Завершает текущую игру и сбрасывает настройки.",

        footer_text: "Датапак RaceCore от k3ng0T &copy; 2026"
    }
};

let currentLang = 'en';

document.addEventListener('DOMContentLoaded', () => {
    // Language Switching Logic
    const langBtns = document.querySelectorAll('.lang-btn');

    langBtns.forEach(btn => {
        btn.addEventListener('click', (e) => {
            // Update active state
            langBtns.forEach(b => b.classList.remove('active'));
            e.target.classList.add('active');

            // Set language
            currentLang = e.target.id === 'lang-en' ? 'en' : 'ru';
            updateContent();
        });
    });

    // Smooth scrolling for anchor links is handled natively by CSS scroll-behavior: smooth.
    // We just apply the initial translation.
    updateContent();
});

function updateContent() {
    const elements = document.querySelectorAll('[data-i18n]');
    elements.forEach(el => {
        const key = el.getAttribute('data-i18n');
        if (translations[currentLang][key]) {
            if (el.tagName === 'P' || el.tagName === 'H2' || el.tagName === 'H3' || el.tagName === 'H4' || el.tagName === 'SPAN' || el.tagName === 'LI' || el.tagName === 'STRONG' || el.tagName === 'A' || el.tagName === 'BUTTON') {
                // If it's a link or button with an icon inside, preserve the inner HTML structure
                if (el.querySelector('svg')) {
                    const svg = el.querySelector('svg').outerHTML;
                    el.innerHTML = `${svg} ${translations[currentLang][key]}`;
                } else {
                    el.innerHTML = translations[currentLang][key];
                }
            }
        }
    });
}
