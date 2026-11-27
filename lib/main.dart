<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ذوق خاص | موسوعة المطبخ الموصلي الأصيل</title>
  
  <!-- Google Fonts: Tajawal & Amiri for authentic Arabic culinary typography -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Amiri:ital,wght@0,400;0,700;1,400&family=Tajawal:wght@400;500;700;800;900&display=swap" rel="stylesheet">
  
  <!-- Tailwind CSS -->
  <script src="https://cdn.tailwindcss.com"></script>
  <script>
    tailwind.config = {
      theme: {
        extend: {
          colors: {
            alabaster: '#FAF6F0',
            marble: '#FFFFFF',
            sand: '#E6D9C6',
            sandLight: '#F3ECE1',
            tigris: '#163832',
            tigrisLight: '#1F4E46',
            tigrisDark: '#0D2420',
            saffron: '#C88A2E',
            saffronLight: '#FDF6E9',
            terracotta: '#A8442A',
            terracottaLight: '#FCEEEB',
            ink: '#1E1B18',
            muted: '#635B52'
          },
          fontFamily: {
            sans: ['Tajawal', 'sans-serif'],
            serif: ['Amiri', 'serif']
          },
          boxShadow: {
            'mosul': '0 10px 30px -5px rgba(22, 56, 50, 0.08), 0 4px 12px -2px rgba(200, 138, 46, 0.06)',
            'mosul-hover': '0 20px 40px -10px rgba(22, 56, 50, 0.16), 0 8px 20px -4px rgba(200, 138, 46, 0.12)',
          }
        }
      }
    };
  </script>

  <style>
    :root {
      --bg-alabaster: #FAF6F0;
      --tigris-teal: #163832;
      --gold-saffron: #C88A2E;
      --terracotta: #A8442A;
    }

    body {
      background-color: var(--bg-alabaster);
      color: #1E1B18;
      font-family: 'Tajawal', sans-serif;
      overflow-x: hidden;
    }

    /* Subtle Mosuli Alabaster Geometric Watermark Pattern */
    .mosuli-pattern {
      background-color: #FAF6F0;
      background-image: radial-gradient(rgba(200, 138, 46, 0.14) 1px, transparent 1px),
                        radial-gradient(rgba(22, 56, 50, 0.08) 1px, #FAF6F0 1px);
      background-size: 36px 36px;
      background-position: 0 0, 18px 18px;
    }

    .hero-arch-bg {
      background: linear-gradient(135deg, #163832 0%, #102B26 55%, #1E4A42 100%);
      position: relative;
      overflow: hidden;
    }

    /* STRICT REQUIREMENT: Step-by-step cooking instructions MUST be exactly 15px */
    .step-instruction-15px {
      font-size: 15px !important;
      line-height: 1.9 !important;
      font-weight: 500;
    }

    /* Custom Scrollbar */
    ::-webkit-scrollbar {
      width: 8px;
      height: 8px;
    }
    ::-webkit-scrollbar-track {
      background: #F3ECE1;
    }
    ::-webkit-scrollbar-thumb {
      background: #C88A2E;
      border-radius: 9999px;
    }
    ::-webkit-scrollbar-thumb:hover {
      background: #163832;
    }

    /* Smooth Card Entrance */
    @keyframes fadeUp {
      from {
        opacity: 0;
        transform: translateY(14px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }
    .animate-fade-up {
      animation: fadeUp 0.45s cubic-bezier(0.16, 1, 0.3, 1) forwards;
    }

    /* Gentle steam animation on logo */
    @keyframes floatSteam {
      0%, 100% { transform: translateY(0px); opacity: 0.75; }
      50% { transform: translateY(-3px); opacity: 1; }
    }
    .steam-path {
      animation: floatSteam 3s ease-in-out infinite;
    }
  </style>
</head>
<body class="mosuli-pattern min-h-screen flex flex-col selection:bg-saffron selection:text-white">

  <!-- Toast Notification Container (Replaces alert/confirm) -->
  <div id="toast-container" class="fixed bottom-5 left-5 z-[100] flex flex-col gap-2 pointer-events-none"></div>

  <!-- Top Navigation Header -->
  <header class="sticky top-0 z-40 bg-white/95 backdrop-blur-md border-b border-sand shadow-sm">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 h-20 flex items-center justify-between gap-3">
      
      <!-- Custom Brand Logo + Title -->
      <a href="#" onclick="resetAllFilters(); return false;" class="flex items-center gap-3.5 group focus:outline-none">
        <div id="navbar-logo-slot" class="w-13 h-13 sm:w-14 sm:h-14 shrink-0 transition-transform duration-300 group-hover:scale-105">
          <!-- Injected Custom Professional Mosuli SVG Icon -->
        </div>
        <div>
          <div class="flex items-center gap-2">
            <h1 class="font-serif text-2xl sm:text-3xl font-bold text-tigris tracking-tight leading-none">ذوق خاص</h1>
            <span class="hidden sm:inline-flex items-center px-2 py-0.5 rounded-full text-[11px] font-bold bg-saffronLight text-saffron border border-saffron/30">
              الموصل الحدباء
            </span>
          </div>
          <p class="text-xs sm:text-sm text-muted font-medium mt-1">موسوعة المطبخ الموصلي الأصيل</p>
        </div>
      </a>

      <!-- Desktop & Mobile Action Buttons -->
      <div class="flex items-center gap-2 sm:gap-3">
        <!-- Calorie Studio Button -->
        <button onclick="openCalorieStudio()" class="inline-flex items-center gap-2 px-3.5 sm:px-4 py-2.5 rounded-2xl bg-saffronLight hover:bg-saffron text-tigris hover:text-white border border-saffron/40 font-bold text-xs sm:text-sm transition-all shadow-sm cursor-pointer">
          <svg class="w-4 h-4 sm:w-5 sm:h-5 shrink-0" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <path stroke-linecap="round" stroke-linejoin="round" d="M15.362 5.214A8.252 8.252 0 0112 21 8.25 8.25 0 016.038 7.048 8.287 8.287 0 009 9.6a8.983 8.983 0 013.361-6.867 8.21 8.21 0 003 2.48z" />
            <path stroke-linecap="round" stroke-linejoin="round" d="M12 18a3.75 3.75 0 00.495-7.467 5.99 5.99 0 00-1.925 3.546 5.974 5.974 0 01-2.133-1A3.75 3.75 0 0012 18z" />
          </svg>
          <span>حاسبة السعرات</span>
        </button>

        <!-- Favorites Quick Button -->
        <button onclick="toggleFavoritesFilter()" id="header-fav-btn" class="inline-flex items-center gap-1.5 px-3 sm:px-4 py-2.5 rounded-2xl bg-white hover:bg-terracottaLight text-ink hover:text-terracotta border border-sand font-bold text-xs sm:text-sm transition-all shadow-sm cursor-pointer">
          <span id="header-fav-heart">🤍</span>
          <span class="hidden md:inline">المفضلة</span>
          <span id="fav-count-badge" class="px-1.5 py-0.2 rounded-full bg-sandLight text-tigris text-xs font-extrabold">0</span>
        </button>

        <!-- Add Custom Recipe Button -->
        <button onclick="openAddRecipeModal()" class="inline-flex items-center gap-1.5 px-3.5 sm:px-4 py-2.5 rounded-2xl bg-tigris hover:bg-tigrisLight text-white font-bold text-xs sm:text-sm transition-all shadow-sm cursor-pointer">
          <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15" />
          </svg>
          <span class="hidden sm:inline">أضف طبخة</span>
        </button>
      </div>
    </div>
  </header>

  <!-- Hero Section -->
  <section class="hero-arch-bg text-white py-10 sm:py-14 px-4 sm:px-6 lg:px-8 border-b-4 border-saffron">
    <!-- Decorative Background Mosuli Arches -->
    <svg class="absolute inset-0 w-full h-full opacity-10 pointer-events-none" viewBox="0 0 1200 400" preserveAspectRatio="none">
      <path d="M0,400 L0,180 Q150,40 300,180 L300,400 Z" fill="none" stroke="#E8B862" stroke-width="3"/>
      <path d="M300,400 L300,180 Q450,40 600,180 L600,400 Z" fill="none" stroke="#E8B862" stroke-width="3"/>
      <path d="M600,400 L600,180 Q750,40 900,180 L900,400 Z" fill="none" stroke="#E8B862" stroke-width="3"/>
      <path d="M900,400 L900,180 Q1050,40 1200,180 L1200,400 Z" fill="none" stroke="#E8B862" stroke-width="3"/>
    </svg>

    <div class="max-w-7xl mx-auto relative z-10 flex flex-col lg:flex-row items-center justify-between gap-8">
      <div class="text-center lg:text-right max-w-2xl">
        <div class="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full bg-white/10 backdrop-blur-sm border border-saffron/40 text-amber-200 text-xs sm:text-sm font-bold mb-4">
          <span>✨ أصالة المطبخ الموصلي العريق</span>
          <span class="text-saffron">•</span>
          <span>تعليم خطوة بخطوة بحجم 15px</span>
        </div>
        <h2 class="font-serif text-3xl sm:text-5xl font-bold leading-tight text-white mb-4">
          نكهة أم الربيعين في كل وصفة مع <span class="text-amber-300">ذوق خاص</span>
        </h2>
        <p class="text-stone-200 text-sm sm:text-base leading-relaxed mb-6">
          اكتشف أسرار الكبة الموصلية الكبيرة، الدولمة اليبرق، الباجة، العروك، والحلويات التراثية. كل طبخة مشروحة خطوة بخطوة بوضوح تام، مع حساب دقيق للسعرات الحرارية أسفل كل طبق.
        </p>

        <!-- Search Bar inside Hero -->
        <div class="relative max-w-xl mx-auto lg:mx-0">
          <input 
            type="text" 
            id="search-input" 
            oninput="handleSearch(this.value)"
            placeholder="ابحث عن أكلة موصلية أو مكون (مثل: كبة، دولمة، برغل، زعفران)..." 
            class="w-full pr-12 pl-24 py-4 rounded-2xl bg-white text-ink placeholder-muted text-sm sm:text-base font-medium shadow-lg focus:outline-none focus:ring-4 focus:ring-saffron/40"
          />
          <svg class="w-5 h-5 text-saffron absolute right-4 top-1/2 -translate-y-1/2" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-5.197-5.197m0 0A7.5 7.5 0 105.196 5.196a7.5 7.5 0 0010.607 10.607z" />
          </svg>
          <button id="clear-search-btn" onclick="clearSearch()" class="hidden absolute left-3 top-1/2 -translate-y-1/2 px-2.5 py-1 rounded-xl bg-sandLight text-tigris text-xs font-bold hover:bg-sand">
            مسح
          </button>
        </div>
      </div>

      <!-- Hero Emblem Showcase Card -->
      <div class="bg-white/10 backdrop-blur-md border border-saffron/30 rounded-3xl p-6 sm:p-7 flex flex-col items-center text-center max-w-sm w-full shadow-2xl">
        <div id="hero-logo-slot" class="w-24 h-24 sm:w-28 sm:h-28 mb-3 drop-shadow-xl">
          <!-- Injected Large Brand Logo -->
        </div>
        <h3 class="font-serif text-2xl font-bold text-amber-300">ذوق خاص</h3>
        <p class="text-xs text-stone-200 mt-1 mb-4">دليلك الذكي للطبخ الموصلي وحساب السعرات</p>
        <div class="grid grid-cols-3 gap-2 w-full pt-3 border-t border-white/15 text-center">
          <div>
            <div id="stat-total-dishes" class="text-xl font-extrabold text-white">12</div>
            <div class="text-[11px] text-amber-200">أكلة موصلية</div>
          </div>
          <div class="border-x border-white/15">
            <div class="text-xl font-extrabold text-amber-300">15px</div>
            <div class="text-[11px] text-stone-200">خط الخطوات</div>
          </div>
          <div>
            <div class="text-xl font-extrabold text-white">100%</div>
            <div class="text-[11px] text-amber-200">حساب السعرات</div>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- Main Content Container -->
  <main class="flex-1 max-w-7xl w-full mx-auto px-4 sm:px-6 lg:px-8 py-8 sm:py-10">
    
    <!-- Category Filter Pills & Sort Controls -->
    <div class="flex flex-col md:flex-row md:items-center justify-between gap-4 mb-8">
      <div id="category-filters" class="flex items-center gap-2 overflow-x-auto pb-2 md:pb-0 no-scrollbar">
        <!-- Category buttons injected dynamically -->
      </div>

      <div class="flex items-center gap-2 self-end md:self-auto">
        <label for="sort-select" class="text-xs font-bold text-muted whitespace-nowrap">ترتيب حسب:</label>
        <select id="sort-select" onchange="handleSort(this.value)" class="px-3.5 py-2 rounded-xl bg-white border border-sand text-xs sm:text-sm font-bold text-tigris focus:outline-none focus:border-saffron cursor-pointer">
          <option value="featured">الأكثر شهرة في الموصل</option>
          <option value="cal-asc">الأقل سعرات حرارية</option>
          <option value="cal-desc">الأعلى سعرات حرارية</option>
          <option value="time-asc">الأسرع تحضيراً</option>
        </select>
      </div>
    </div>

    <!-- Results Count Banner -->
    <div class="flex items-center justify-between mb-6">
      <p id="results-summary" class="text-sm font-bold text-tigris">
        عرض جميع الأكلات الموصلية الأصيلة (12 طبق)
      </p>
      <span class="hidden sm:inline-flex items-center gap-1.5 text-xs font-medium text-muted bg-white px-3 py-1.5 rounded-full border border-sand">
        <span class="w-2 h-2 rounded-full bg-saffron"></span>
        يمكنك تعديل عدد الحصص أسفل كل أكلة لحساب السعرات مباشرة
      </span>
    </div>

    <!-- Dishes Grid -->
    <div id="dishes-grid" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-7">
      <!-- Dish cards with integrated calorie calculator footer injected here -->
    </div>

    <!-- Empty State -->
    <div id="empty-state" class="hidden text-center py-16 px-4 bg-white rounded-3xl border border-sand shadow-mosul">
      <div class="w-16 h-16 mx-auto mb-4 rounded-2xl bg-saffronLight text-saffron flex items-center justify-center text-3xl">
        🍲
      </div>
      <h3 class="font-serif text-2xl font-bold text-tigris mb-2">لم نجد طبخة مطابقة لبحثك</h3>
      <p class="text-sm text-muted max-w-md mx-auto mb-6">جرب البحث بكلمة أخرى أو أعد ضبط التصنيفات لاستعراض كافة أطباق المطبخ الموصلي.</p>
      <button onclick="resetAllFilters()" class="px-6 py-3 rounded-2xl bg-tigris text-white font-bold text-sm hover:bg-tigrisLight transition-all cursor-pointer">
        عرض جميع الأكلات الموصلية
      </button>
    </div>

  </main>

  <!-- Footer -->
  <footer class="bg-tigrisDark text-stone-300 border-t-4 border-saffron mt-12">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10 flex flex-col md:flex-row items-center justify-between gap-6">
      <div class="flex items-center gap-3.5">
        <div id="footer-logo-slot" class="w-12 h-12 shrink-0"></div>
        <div>
          <h4 class="font-serif text-xl font-bold text-white">ذوق خاص — المطبخ الموصلي</h4>
          <p class="text-xs text-stone-400 mt-0.5">توثيق تراث الموصل الغذائي خطوة بخطوة مع حساب السعرات الحرارية</p>
        </div>
      </div>
      <div class="flex flex-wrap items-center justify-center gap-4 text-xs text-stone-300">
        <span class="px-3 py-1.5 rounded-full bg-white/5 border border-white/10">📏 خط التعليمات: 15px</span>
        <span class="px-3 py-1.5 rounded-full bg-white/5 border border-white/10">🔥 حاسبة سعرات مدمجة</span>
        <span class="px-3 py-1.5 rounded-full bg-white/5 border border-white/10">🕌 منارة الحدباء • نينوى</span>
      </div>
    </div>
  </footer>

  <!-- ===================================================================== -->
  <!-- MODAL 1: RECIPE DETAIL & 15PX STEP-BY-STEP COOKING GUIDE              -->
  <!-- ===================================================================== -->
  <div id="recipe-modal" class="fixed inset-0 z-50 hidden bg-tigrisDark/75 backdrop-blur-sm overflow-y-auto p-3 sm:p-6">
    <div class="min-h-full flex items-start justify-center py-2 sm:py-6">
      <div id="recipe-modal-card" class="bg-alabaster w-full max-w-4xl rounded-3xl border-2 border-saffron/40 shadow-2xl overflow-hidden animate-fade-up">
        <!-- Dynamic Recipe Detail Content Injected Here -->
      </div>
    </div>
  </div>

  <!-- ===================================================================== -->
  <!-- MODAL 2: INTERACTIVE MOSULI CALORIE CALCULATOR STUDIO                 -->
  <!-- ===================================================================== -->
  <div id="calorie-modal" class="fixed inset-0 z-50 hidden bg-tigrisDark/75 backdrop-blur-sm overflow-y-auto p-3 sm:p-6">
    <div class="min-h-full flex items-center justify-center py-4">
      <div class="bg-white w-full max-w-2xl rounded-3xl border-2 border-saffron/50 shadow-2xl overflow-hidden animate-fade-up">
        <!-- Header -->
        <div class="bg-tigris text-white px-6 py-5 flex items-center justify-between border-b-2 border-saffron">
          <div class="flex items-center gap-3">
            <span class="w-10 h-10 rounded-2xl bg-saffron/20 border border-saffron flex items-center justify-center text-xl">🔥</span>
            <div>
              <h3 class="font-serif text-2xl font-bold text-amber-300">حاسبة السعرات الموصلية الذكية</h3>
              <p class="text-xs text-stone-200">احسب سعرات وجبتك الموصلية مع الإضافات التقليدية بدقة</p>
            </div>
          </div>
          <button onclick="closeCalorieStudio()" class="w-10 h-10 rounded-2xl bg-white/10 hover:bg-white/20 text-white flex items-center justify-center transition-colors cursor-pointer" aria-label="إغلاق">
            ✕
          </button>
        </div>

        <!-- Body -->
        <div class="p-6 space-y-6">
          <!-- Dish Selector -->
          <div>
            <label class="block text-sm font-bold text-tigris mb-2">1. اختر الأكلة الموصلية:</label>
            <select id="calc-dish-select" onchange="updateCalorieStudio()" class="w-full p-3.5 rounded-2xl bg-alabaster border border-sand font-bold text-tigris text-sm sm:text-base focus:outline-none focus:border-saffron">
              <!-- Populated by JS -->
            </select>
          </div>

          <!-- Servings Stepper -->
          <div class="bg-alabaster p-4 rounded-2xl border border-sand flex flex-col sm:flex-row sm:items-center justify-between gap-4">
            <div>
              <div class="text-sm font-bold text-tigris">2. عدد الحصص أو القطع:</div>
              <div id="calc-unit-label" class="text-xs text-muted mt-0.5">حصة واحدة قياسية</div>
            </div>
            <div class="flex items-center gap-3 self-end sm:self-auto">
              <button onclick="changeStudioServings(-0.5)" class="w-10 h-10 rounded-xl bg-white border border-sand hover:border-saffron text-tigris font-extrabold text-lg shadow-sm cursor-pointer">-</button>
              <span id="calc-servings-val" class="w-14 text-center font-extrabold text-xl text-tigris">1</span>
              <button onclick="changeStudioServings(0.5)" class="w-10 h-10 rounded-xl bg-tigris text-white hover:bg-tigrisLight font-extrabold text-lg shadow-sm cursor-pointer">+</button>
            </div>
          </div>

          <!-- Traditional Mosuli Add-ons -->
          <div>
            <label class="block text-sm font-bold text-tigris mb-2.5">3. إضافات السفرة الموصلية (اختياري):</label>
            <div id="calc-addons-grid" class="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
              <!-- Addon checkboxes injected by JS -->
            </div>
          </div>

          <!-- Result Summary Card -->
          <div class="bg-gradient-to-l from-tigris to-tigrisLight text-white rounded-2xl p-5 border border-saffron/40 shadow-lg">
            <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 pb-4 border-b border-white/15">
              <div>
                <div class="text-xs text-amber-200 font-bold">إجمالي السعرات الحرارية للوجبة</div>
                <div class="flex items-baseline gap-2 mt-1">
                  <span id="calc-total-kcal" class="text-4xl font-black text-amber-300">690</span>
                  <span class="text-sm font-bold text-stone-200">سعرة حرارية (kcal)</span>
                </div>
              </div>
              <div class="text-right sm:text-left">
                <span id="calc-daily-pct" class="inline-block px-3 py-1 rounded-full bg-white/15 text-amber-200 text-xs font-bold">
                  35% من الاحتياج اليومي (2000 سعرة)
                </span>
              </div>
            </div>

            <!-- Macros Bar -->
            <div class="grid grid-cols-3 gap-3 pt-4 text-center">
              <div class="bg-white/10 rounded-xl p-2.5">
                <div class="text-[11px] text-stone-300">بروتين</div>
                <div id="calc-macro-protein" class="text-base font-extrabold text-white mt-0.5">32 جم</div>
              </div>
              <div class="bg-white/10 rounded-xl p-2.5">
                <div class="text-[11px] text-stone-300">كربوهيدرات</div>
                <div id="calc-macro-carbs" class="text-base font-extrabold text-amber-300 mt-0.5">58 جم</div>
              </div>
              <div class="bg-white/10 rounded-xl p-2.5">
                <div class="text-[11px] text-stone-300">دهون</div>
                <div id="calc-macro-fat" class="text-base font-extrabold text-white mt-0.5">34 جم</div>
              </div>
            </div>
          </div>

          <div class="flex items-center justify-end gap-3">
            <button onclick="copyCalorieSummary()" class="px-5 py-2.5 rounded-xl bg-saffronLight hover:bg-saffron text-tigris hover:text-white border border-saffron/40 font-bold text-sm transition-colors cursor-pointer">
              📋 نسخ تفاصيل السعرات
            </button>
            <button onclick="closeCalorieStudio()" class="px-5 py-2.5 rounded-xl bg-tigris text-white font-bold text-sm hover:bg-tigrisLight cursor-pointer">
              تم
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- ===================================================================== -->
  <!-- MODAL 3: ADD CUSTOM MOSULI RECIPE MODAL                               -->
  <!-- ===================================================================== -->
  <div id="add-recipe-modal" class="fixed inset-0 z-50 hidden bg-tigrisDark/75 backdrop-blur-sm overflow-y-auto p-3 sm:p-6">
    <div class="min-h-full flex items-center justify-center py-4">
      <div class="bg-white w-full max-w-2xl rounded-3xl border-2 border-saffron/50 shadow-2xl overflow-hidden animate-fade-up">
        <div class="bg-tigris text-white px-6 py-5 flex items-center justify-between border-b-2 border-saffron">
          <div>
            <h3 class="font-serif text-2xl font-bold text-amber-300">أضف طبخة موصلية جديدة</h3>
            <p class="text-xs text-stone-200">شارك وصفة العائلة الموصلية مع حساب السعرات وخطوات 15px</p>
          </div>
          <button onclick="closeAddRecipeModal()" class="w-10 h-10 rounded-2xl bg-white/10 hover:bg-white/20 text-white flex items-center justify-center cursor-pointer">✕</button>
        </div>

        <form id="add-recipe-form" onsubmit="submitNewRecipe(event)" class="p-6 space-y-4">
          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label class="block text-xs font-bold text-tigris mb-1">اسم الأكلة الموصلية *</label>
              <input type="text" id="new-title" required placeholder="مثال: كبة جريش موصلية" class="w-full p-3 rounded-xl bg-alabaster border border-sand text-sm font-medium focus:outline-none focus:border-saffron" />
            </div>
            <div>
              <label class="block text-xs font-bold text-tigris mb-1">التصنيف *</label>
              <select id="new-category" class="w-full p-3 rounded-xl bg-alabaster border border-sand text-sm font-bold text-tigris focus:outline-none focus:border-saffron">
                <option value="الأطباق الرئيسية">الأطباق الرئيسية</option>
                <option value="الكبب والمعجنات">الكبب والمعجنات</option>
                <option value="الشوربات والمرق">الشوربات والمرق</option>
                <option value="الحلويات الموصلية">الحلويات الموصلية</option>
              </select>
            </div>
          </div>

          <div class="grid grid-cols-3 gap-3">
            <div>
              <label class="block text-xs font-bold text-tigris mb-1">السعرات للحصة *</label>
              <input type="number" id="new-calories" required min="50" max="3000" value="480" class="w-full p-3 rounded-xl bg-alabaster border border-sand text-sm font-bold focus:outline-none focus:border-saffron" />
            </div>
            <div>
              <label class="block text-xs font-bold text-tigris mb-1">وقت التحضير (دقيقة)</label>
              <input type="number" id="new-prep" required min="5" max="300" value="30" class="w-full p-3 rounded-xl bg-alabaster border border-sand text-sm font-bold focus:outline-none focus:border-saffron" />
            </div>
            <div>
              <label class="block text-xs font-bold text-tigris mb-1">وقت الطبخ (دقيقة)</label>
              <input type="number" id="new-cook" required min="5" max="480" value="45" class="w-full p-3 rounded-xl bg-alabaster border border-sand text-sm font-bold focus:outline-none focus:border-saffron" />
            </div>
          </div>

          <div>
            <label class="block text-xs font-bold text-tigris mb-1">نبذة عن الطبق</label>
            <input type="text" id="new-desc" required placeholder="وصف مختصر يبرز نكهة الطبق الموصلية..." class="w-full p-3 rounded-xl bg-alabaster border border-sand text-sm focus:outline-none focus:border-saffron" />
          </div>

          <div>
            <label class="block text-xs font-bold text-tigris mb-1">المقادير (اكتب كل مكون في سطر منفصل) *</label>
            <textarea id="new-ingredients" rows="3" required placeholder="2 كوب برغل ناعم&#10;500 غرام لحم غنم مفروم&#10;1 ملعقة صغيرة بهارات كبة موصلية" class="w-full p-3 rounded-xl bg-alabaster border border-sand text-sm focus:outline-none focus:border-saffron"></textarea>
          </div>

          <div>
            <label class="block text-xs font-bold text-tigris mb-1">طريقة التحضير خطوة بخطوة (ستظهر بخط 15px - كل خطوة بسطر) *</label>
            <textarea id="new-steps" rows="4" required placeholder="نغسل البرغل جيداً وننقعه بالماء الدافئ لمدة ربع ساعة.&#10;نعجن البرغل مع اللحم والبهارات حتى نحصل على عجينة متماسكة.&#10;نحشو الأقراص باللحم المعصج واللوز ونطبخها على نار هادئة." class="w-full p-3 rounded-xl bg-alabaster border border-sand text-sm focus:outline-none focus:border-saffron"></textarea>
          </div>

          <div>
            <label class="block text-xs font-bold text-tigris mb-1">سر النفس الموصلي (اختياري)</label>
            <input type="text" id="new-secret" placeholder="مثال: إضافة رشة هيل مطحون ودهن حر عند التقديم" class="w-full p-3 rounded-xl bg-alabaster border border-sand text-sm focus:outline-none focus:border-saffron" />
          </div>

          <div class="flex items-center justify-end gap-3 pt-2">
            <button type="button" onclick="closeAddRecipeModal()" class="px-5 py-2.5 rounded-xl bg-sandLight text-tigris font-bold text-sm hover:bg-sand cursor-pointer">إلغاء</button>
            <button type="submit" class="px-6 py-2.5 rounded-xl bg-tigris text-white font-bold text-sm hover:bg-tigrisLight shadow-md cursor-pointer">حفظ وإضافة للموسوعة</button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <!-- ===================================================================== -->
  <!-- JAVASCRIPT APPLICATION LOGIC                                          -->
  <!-- ===================================================================== -->
  <script>
    // =========================================================================
    // 1. CUSTOM PROFESSIONAL BRAND ICON (AL-HADBA MINARET + MOSULI ARCH & DOME)
    // =========================================================================
    function getBrandLogoSVG(uniqueId = 'main') {
      return `
        <svg viewBox="0 0 120 120" class="w-full h-full" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="شعار ذوق خاص للمطبخ الموصلي">
          <defs>
            <linearGradient id="goldRim-${uniqueId}" x1="0%" y1="0%" x2="100%" y2="100%">
              <stop offset="0%" stop-color="#F3D08A"/>
              <stop offset="50%" stop-color="#C88A2E"/>
              <stop offset="100%" stop-color="#9A6316"/>
            </linearGradient>
            <linearGradient id="tigrisGrad-${uniqueId}" x1="0%" y1="0%" x2="0%" y2="100%">
              <stop offset="0%" stop-color="#1F4E46"/>
              <stop offset="100%" stop-color="#0E2723"/>
            </linearGradient>
            <linearGradient id="alabasterGlow-${uniqueId}" x1="0%" y1="0%" x2="0%" y2="100%">
              <stop offset="0%" stop-color="#FFFDF9"/>
              <stop offset="100%" stop-color="#F2E6D3"/>
            </linearGradient>
          </defs>

          <!-- Outer Octagonal Mosuli Alabaster Star Medallion -->
          <g transform="translate(60,60)">
            <rect x="-44" y="-44" width="88" height="88" rx="18" fill="url(#goldRim-${uniqueId})" />
            <rect x="-44" y="-44" width="88" height="88" rx="18" fill="url(#goldRim-${uniqueId})" transform="rotate(45)" />
            <circle cx="0" cy="0" r="46" fill="url(#tigrisGrad-${uniqueId})" stroke="#F3D08A" stroke-width="2.5"/>
            <circle cx="0" cy="0" r="41" fill="none" stroke="#C88A2E" stroke-width="0.9" stroke-dasharray="3 2.5"/>
          </g>

          <!-- Traditional Mosuli Pointed Arch (قنطرة موصلية) -->
          <path d="M 33 88 L 33 56 Q 33 34 60 24 Q 87 34 87 56 L 87 88 Z" 
                fill="url(#alabasterGlow-${uniqueId})" stroke="url(#goldRim-${uniqueId})" stroke-width="2.2"/>

          <!-- Gentle Culinary Aroma Steam -->
          <path class="steam-path" d="M 46 46 Q 43 41 46 36" fill="none" stroke="#C88A2E" stroke-width="1.6" stroke-linecap="round"/>
          <path class="steam-path" style="animation-delay:0.8s" d="M 74 46 Q 77 41 74 36" fill="none" stroke="#C88A2E" stroke-width="1.6" stroke-linecap="round"/>

          <!-- Iconic Tilted Al-Hadba Minaret Silhouette inside Arch -->
          <g transform="translate(2, 0)">
            <!-- Minaret Base -->
            <rect x="52" y="71" width="14" height="12" rx="1.5" fill="#163832" stroke="#C88A2E" stroke-width="1"/>
            <!-- Characteristic Graceful Curve / Tilt of Al-Hadba -->
            <path d="M 54 71 Q 52 54 55 37 L 63 37 Q 61 54 64 71 Z" fill="#163832"/>
            <!-- Decorative Brick Rings on Minaret -->
            <line x1="53.5" y1="63" x2="63.5" y2="63" stroke="#E8B862" stroke-width="1.1"/>
            <line x1="53.5" y1="55" x2="62.8" y2="55" stroke="#E8B862" stroke-width="1.1"/>
            <line x1="54.2" y1="47" x2="62.2" y2="47" stroke="#E8B862" stroke-width="1.1"/>
            <!-- Minaret Balcony & Cupola -->
            <rect x="53.5" y="34.5" width="11" height="2.8" rx="1" fill="#C88A2E"/>
            <path d="M 55.5 34.5 Q 59 27.5 62.5 34.5 Z" fill="#A8442A"/>
          </g>

          <!-- Ornate Golden Mosuli Serving Platter / Dome Base -->
          <path d="M 27 86 Q 60 95 93 86 L 88 92 Q 60 100 32 92 Z" fill="url(#goldRim-${uniqueId})"/>
          <circle cx="60" cy="96" r="2.5" fill="#FFFDF9"/>
        </svg>
      `;
    }

    // Inject brand logo into Header, Hero, Footer, and Browser Tab Favicon
    function initBrandIdentity() {
      document.getElementById('navbar-logo-slot').innerHTML = getBrandLogoSVG('nav');
      document.getElementById('hero-logo-slot').innerHTML = getBrandLogoSVG('hero');
      document.getElementById('footer-logo-slot').innerHTML = getBrandLogoSVG('foot');

      // Set dynamic SVG favicon so browser tab has the custom logo
      const rawSvg = getBrandLogoSVG('fav').trim();
      const encoded = encodeURIComponent(rawSvg);
      const link = document.createElement('link');
      link.rel = 'icon';
      link.type = 'image/svg+xml';
      link.href = `data:image/svg+xml,${encoded}`;
      document.head.appendChild(link);
    }

    // =========================================================================
    // 2. BESPOKE SVG CULINARY ARTWORK FOR EACH MOSULI DISH
    // =========================================================================
    function getDishIllustrationSVG(artType, uid) {
      const commonBg = `
        <defs>
          <radialGradient id="platterGlow-${uid}" cx="50%" cy="50%" r="55%">
            <stop offset="0%" stop-color="#FFFDF8"/>
            <stop offset="70%" stop-color="#F5EBDC"/>
            <stop offset="100%" stop-color="#E5D3B8"/>
          </radialGradient>
          <linearGradient id="copperRim-${uid}" x1="0%" y1="0%" x2="100%" y2="100%">
            <stop offset="0%" stop-color="#E5A952"/>
            <stop offset="50%" stop-color="#B97524"/>
            <stop offset="100%" stop-color="#7D4912"/>
          </linearGradient>
        </defs>
        <rect width="400" height="210" fill="url(#platterGlow-${uid})"/>
        <!-- Subtle Mosuli Arch Frame -->
        <path d="M 20 210 L 20 75 Q 200 -25 380 75 L 380 210" fill="none" stroke="#C88A2E" stroke-opacity="0.22" stroke-width="2"/>
        <circle cx="200" cy="112" r="84" fill="#163832" fill-opacity="0.06"/>
      `;

      const artworks = {
        kibbeh: `
          ${commonBg}
          <!-- Copper Mosuli Tray -->
          <ellipse cx="200" cy="120" rx="122" ry="64" fill="url(#copperRim-${uid})" stroke="#6E3F0D" stroke-width="2"/>
          <ellipse cx="200" cy="117" rx="112" ry="56" fill="#FDF8F0" stroke="#C88A2E" stroke-width="1.5"/>
          <!-- Giant Flat Round Mosuli Kibbeh -->
          <ellipse cx="200" cy="116" rx="92" ry="44" fill="#C48845" stroke="#8C5820" stroke-width="2.5"/>
          <ellipse cx="200" cy="115" rx="83" ry="38" fill="#D59B56" stroke="#A66B29" stroke-width="1.2" stroke-dasharray="5 3"/>
          <!-- Sliced Sectors -->
          <line x1="118" y1="115" x2="282" y2="115" stroke="#8C5820" stroke-width="1.4"/>
          <line x1="200" y1="77" x2="200" y2="153" stroke="#8C5820" stroke-width="1.4"/>
          <line x1="142" y1="88" x2="258" y2="142" stroke="#8C5820" stroke-width="1.4"/>
          <line x1="258" y1="88" x2="142" y2="142" stroke="#8C5820" stroke-width="1.4"/>
          <!-- Roasted Almonds, Pine Nuts & Pomegranate Garnish -->
          <ellipse cx="182" cy="102" rx="6" ry="3" fill="#FFF3D6" transform="rotate(-20 182 102)"/>
          <ellipse cx="218" cy="103" rx="6" ry="3" fill="#FFF3D6" transform="rotate(25 218 103)"/>
          <ellipse cx="176" cy="126" rx="6" ry="3" fill="#FFF3D6" transform="rotate(15 176 126)"/>
          <ellipse cx="222" cy="127" rx="6" ry="3" fill="#FFF3D6" transform="rotate(-15 222 127)"/>
          <circle cx="200" cy="115" r="9" fill="#2E6F40"/>
          <circle cx="197" cy="113" r="3" fill="#B8292F"/>
          <circle cx="203" cy="116" r="3" fill="#B8292F"/>
          <circle cx="199" cy="118" r="2.5" fill="#B8292F"/>
        `,
        dolma: `
          ${commonBg}
          <!-- Large Platter -->
          <ellipse cx="200" cy="126" rx="124" ry="60" fill="#163832" stroke="#C88A2E" stroke-width="3"/>
          <ellipse cx="200" cy="123" rx="114" ry="52" fill="#FAF4EA"/>
          <!-- Mound of Stuffed Vine Leaves (يبرق), Eggplants & Onions -->
          <path d="M 110 130 Q 200 42 290 130 Z" fill="#4E6E35"/>
          <!-- Stuffed Onions & Eggplants -->
          <ellipse cx="155" cy="118" rx="18" ry="12" fill="#F2DEC4" stroke="#C49A6C" stroke-width="1.5"/>
          <ellipse cx="242" cy="116" rx="19" ry="13" fill="#4A2545" stroke="#2D1329" stroke-width="1.5"/>
          <ellipse cx="200" cy="95" rx="20" ry="13" fill="#5B2C54" stroke="#2D1329" stroke-width="1.5"/>
          <!-- Rolled Vine Leaves -->
          <rect x="145" y="126" width="32" height="10" rx="5" fill="#5D823F" stroke="#3B5724" stroke-width="1.2" transform="rotate(-8 145 126)"/>
          <rect x="184" y="122" width="34" height="10" rx="5" fill="#688F47" stroke="#3B5724" stroke-width="1.2"/>
          <rect x="224" y="125" width="32" height="10" rx="5" fill="#5D823F" stroke="#3B5724" stroke-width="1.2" transform="rotate(9 224 125)"/>
          <rect x="165" y="106" width="30" height="9" rx="4.5" fill="#688F47" stroke="#3B5724" stroke-width="1.2" transform="rotate(-14 165 106)"/>
          <rect x="208" y="104" width="30" height="9" rx="4.5" fill="#5D823F" stroke="#3B5724" stroke-width="1.2" transform="rotate(14 208 104)"/>
          <!-- Pomegranate & Lemon Slices -->
          <circle cx="132" cy="135" r="10" fill="#F4D03F" stroke="#D4AC0D" stroke-width="1.5"/>
          <circle cx="268" cy="135" r="10" fill="#F4D03F" stroke="#D4AC0D" stroke-width="1.5"/>
          <circle cx="200" cy="137" r="4" fill="#A82424"/>
          <circle cx="192" cy="139" r="3.5" fill="#A82424"/>
          <circle cx="208" cy="139" r="3.5" fill="#A82424"/>
        `,
        pacha: `
          ${commonBg}
          <!-- Traditional Deep Clay/Copper Bowl -->
          <path d="M 112 105 Q 116 172 200 172 Q 284 172 288 105 Z" fill="#8E4725" stroke="#5C2A12" stroke-width="2.5"/>
          <ellipse cx="200" cy="105" rx="88" ry="28" fill="#F3E5D0" stroke="#C88A2E" stroke-width="2"/>
          <!-- Rich Golden Pacha Broth -->
          <ellipse cx="200" cy="107" rx="80" ry="23" fill="#D99B38"/>
          <!-- Stuffed Tripe Pockets (كيبايات) & Meat -->
          <path d="M 148 108 Q 168 92 188 108 Q 168 118 148 108 Z" fill="#E8C99B" stroke="#A87B43" stroke-width="1.5"/>
          <path d="M 206 105 Q 228 90 248 106 Q 228 117 206 105 Z" fill="#E8C99B" stroke="#A87B43" stroke-width="1.5"/>
          <ellipse cx="196" cy="114" rx="18" ry="9" fill="#7D3C20"/>
          <!-- Garlic & Herb Garnish -->
          <circle cx="176" cy="102" r="3" fill="#3E7A38"/>
          <circle cx="222" cy="112" r="3" fill="#3E7A38"/>
          <!-- Steam -->
          <path d="M 175 74 Q 170 62 177 52" fill="none" stroke="#C88A2E" stroke-width="2" stroke-linecap="round"/>
          <path d="M 202 70 Q 197 58 204 48" fill="none" stroke="#C88A2E" stroke-width="2" stroke-linecap="round"/>
          <path d="M 226 75 Q 221 63 228 53" fill="none" stroke="#C88A2E" stroke-width="2" stroke-linecap="round"/>
        `,
        arouk: `
          ${commonBg}
          <!-- Baking Tray -->
          <ellipse cx="200" cy="122" rx="122" ry="60" fill="#36454F" stroke="#1E272C" stroke-width="2.5"/>
          <ellipse cx="200" cy="120" rx="112" ry="52" fill="#B5652A"/>
          <!-- Golden Crispy Arouk Wedges -->
          <path d="M 200 120 L 125 94 Q 165 72 200 72 Z" fill="#C97736" stroke="#7E4214" stroke-width="1.8"/>
          <path d="M 200 120 L 200 72 Q 245 72 275 94 Z" fill="#BE6C2D" stroke="#7E4214" stroke-width="1.8"/>
          <path d="M 200 120 L 275 94 Q 290 122 270 148 Z" fill="#C97736" stroke="#7E4214" stroke-width="1.8"/>
          <path d="M 200 120 L 270 148 Q 200 168 130 148 Z" fill="#B86426" stroke="#7E4214" stroke-width="1.8"/>
          <path d="M 200 120 L 130 148 Q 110 122 125 94 Z" fill="#C97736" stroke="#7E4214" stroke-width="1.8"/>
          <!-- Tomato Bits, Herbs & Pine Nuts -->
          <circle cx="170" cy="94" r="3.5" fill="#C0392B"/>
          <circle cx="225" cy="96" r="3.5" fill="#C0392B"/>
          <circle cx="242" cy="124" r="3.5" fill="#C0392B"/>
          <circle cx="162" cy="128" r="3.5" fill="#C0392B"/>
          <circle cx="202" cy="144" r="3.5" fill="#2E7D32"/>
          <circle cx="185" cy="108" r="3" fill="#2E7D32"/>
          <circle cx="218" cy="112" r="3" fill="#2E7D32"/>
        `,
        tashreeb_apricot: `
          ${commonBg}
          <!-- Ornate Porcelain Bowl -->
          <path d="M 118 106 Q 125 168 200 168 Q 275 168 282 106 Z" fill="#163832" stroke="#C88A2E" stroke-width="2.5"/>
          <ellipse cx="200" cy="106" rx="82" ry="25" fill="#FFFDF8" stroke="#C88A2E" stroke-width="2"/>
          <!-- Rich Amber Apricot (طرشانة) Stew -->
          <ellipse cx="200" cy="108" rx="74" ry="20" fill="#D9731A"/>
          <!-- Dried Apricots (قيسي), Prunes & Lamb -->
          <circle cx="168" cy="107" r="9" fill="#F39C12"/>
          <circle cx="228" cy="106" r="9" fill="#F39C12"/>
          <circle cx="198" cy="113" r="8" fill="#4A235A"/>
          <ellipse cx="185" cy="102" rx="11" ry="7" fill="#7E3517"/>
          <ellipse cx="215" cy="112" rx="10" ry="6" fill="#7E3517"/>
          <!-- Roasted Almonds -->
          <ellipse cx="152" cy="110" rx="5" ry="2.5" fill="#FFF5E0"/>
          <ellipse cx="246" cy="109" rx="5" ry="2.5" fill="#FFF5E0"/>
          <ellipse cx="200" cy="100" rx="5" ry="2.5" fill="#FFF5E0"/>
        `,
        quzi: `
          ${commonBg}
          <!-- Royal Feast Platter -->
          <ellipse cx="200" cy="128" rx="126" ry="58" fill="url(#copperRim-${uid})" stroke="#7A4912" stroke-width="2"/>
          <!-- Mound of Saffron & Vermicelli Rice -->
          <path d="M 102 132 Q 200 45 298 132 Z" fill="#F4C44E"/>
          <path d="M 115 132 Q 200 58 285 132 Z" fill="#F9D678"/>
          <!-- Slow-Roasted Lamb Shank -->
          <path d="M 155 106 Q 198 76 244 104 Q 230 124 170 122 Z" fill="#8C3B1E" stroke="#59220E" stroke-width="2"/>
          <rect x="236" y="88" width="24" height="7" rx="3.5" fill="#F5EFE6" transform="rotate(-24 236 88)"/>
          <!-- Raisins & Golden Almonds -->
          <ellipse cx="145" cy="122" rx="5" ry="2.5" fill="#FFF8E7"/>
          <ellipse cx="255" cy="120" rx="5" ry="2.5" fill="#FFF8E7"/>
          <circle cx="165" cy="127" r="3" fill="#4A2511"/>
          <circle cx="232" cy="126" r="3" fill="#4A2511"/>
          <circle cx="200" cy="129" r="3" fill="#4A2511"/>
        `,
        hamidh: `
          ${commonBg}
          <!-- Deep Soup Bowl -->
          <path d="M 118 106 Q 124 168 200 168 Q 276 168 282 106 Z" fill="#FFFFFF" stroke="#163832" stroke-width="2.5"/>
          <ellipse cx="200" cy="106" rx="82" ry="25" fill="#F8F2E8" stroke="#C88A2E" stroke-width="1.5"/>
          <!-- Ruby Turnip (شلغم) Broth -->
          <ellipse cx="200" cy="108" rx="74" ry="20" fill="#9E2A3B"/>
          <!-- Oval Kibbeh Dumplings & Turnip Cubes -->
          <ellipse cx="174" cy="107" rx="16" ry="9" fill="#D59B56" stroke="#8C5820" stroke-width="1.4"/>
          <ellipse cx="224" cy="109" rx="16" ry="9" fill="#D59B56" stroke="#8C5820" stroke-width="1.4"/>
          <rect x="194" y="99" width="11" height="9" rx="2" fill="#F2D7DC"/>
          <rect x="188" y="112" width="10" height="8" rx="2" fill="#F2D7DC"/>
          <circle cx="204" cy="107" r="3" fill="#2E7D32"/>
        `,
        lahmacun: `
          ${commonBg}
          <!-- Wooden Serving Board -->
          <ellipse cx="200" cy="122" rx="120" ry="58" fill="#A66E38" stroke="#6E441E" stroke-width="2"/>
          <!-- Thin Crispy Mosuli Flatbread -->
          <ellipse cx="200" cy="119" rx="106" ry="49" fill="#F2CFA0" stroke="#C48B45" stroke-width="2"/>
          <!-- Spiced Minced Meat Topping -->
          <ellipse cx="200" cy="119" rx="94" ry="42" fill="#9E3B24"/>
          <!-- Fresh Parsley, Tomato & Pine Nuts -->
          <circle cx="165" cy="110" r="4" fill="#2E7D32"/>
          <circle cx="215" cy="106" r="4" fill="#2E7D32"/>
          <circle cx="235" cy="124" r="4" fill="#2E7D32"/>
          <circle cx="180" cy="130" r="4" fill="#2E7D32"/>
          <circle cx="200" cy="118" r="4" fill="#E74C3C"/>
          <ellipse cx="152" cy="122" rx="5" ry="2.2" fill="#FFF3D6"/>
          <ellipse cx="246" cy="114" rx="5" ry="2.2" fill="#FFF3D6"/>
        `,
        mash: `
          ${commonBg}
          <!-- Comforting Terracotta Bowl -->
          <path d="M 120 106 Q 126 168 200 168 Q 274 168 280 106 Z" fill="#A8442A" stroke="#6E2816" stroke-width="2.5"/>
          <ellipse cx="200" cy="106" rx="80" ry="24" fill="#FAF0E4" stroke="#C88A2E" stroke-width="1.5"/>
          <!-- Velvety Mung Bean (ماش) Soup -->
          <ellipse cx="200" cy="108" rx="72" ry="19" fill="#9E8B32"/>
          <!-- Caramelized Onion Rings & Lemon Wedge -->
          <path d="M 172 108 Q 186 98 200 108" fill="none" stroke="#5C3A16" stroke-width="2.5" stroke-linecap="round"/>
          <path d="M 196 112 Q 212 102 226 112" fill="none" stroke="#5C3A16" stroke-width="2.5" stroke-linecap="round"/>
          <path d="M 232 95 L 254 95 A 12 12 0 0 1 232 95 Z" fill="#F4D03F"/>
          <circle cx="244" cy="96" r="8" fill="#F4D03F" stroke="#D4AC0D" stroke-width="1.5"/>
        `,
        zarda: `
          ${commonBg}
          <!-- Porcelain Dessert Plate -->
          <ellipse cx="200" cy="124" rx="116" ry="54" fill="#FFFFFF" stroke="#C88A2E" stroke-width="2.5"/>
          <!-- Radiant Saffron Zarda -->
          <ellipse cx="200" cy="120" rx="95" ry="41" fill="#F5B81D"/>
          <ellipse cx="200" cy="118" rx="86" ry="35" fill="#F9C938"/>
          <!-- Cinnamon Lattice Lines -->
          <line x1="145" y1="104" x2="255" y2="132" stroke="#8C4A19" stroke-width="2.2" stroke-linecap="round"/>
          <line x1="255" y1="104" x2="145" y2="132" stroke="#8C4A19" stroke-width="2.2" stroke-linecap="round"/>
          <line x1="200" y1="90" x2="200" y2="146" stroke="#8C4A19" stroke-width="2.2" stroke-linecap="round"/>
          <!-- Pistachios & Almonds -->
          <circle cx="200" cy="118" r="5" fill="#4C9A2A"/>
          <ellipse cx="172" cy="118" rx="6" ry="2.8" fill="#FFF8EA"/>
          <ellipse cx="228" cy="118" rx="6" ry="2.8" fill="#FFF8EA"/>
        `,
        kleicha: `
          ${commonBg}
          <!-- Brass Hospitality Tray -->
          <ellipse cx="200" cy="124" rx="120" ry="56" fill="url(#copperRim-${uid})"/>
          <ellipse cx="200" cy="121" rx="110" ry="48" fill="#FCF6EC"/>
          <!-- Stamped Mosuli Kleicha Pastries -->
          <g transform="translate(154,116)">
            <circle cx="0" cy="0" r="24" fill="#D99B4E" stroke="#965D1E" stroke-width="2"/>
            <circle cx="0" cy="0" r="17" fill="none" stroke="#965D1E" stroke-width="1.2" stroke-dasharray="3 2"/>
            <circle cx="0" cy="0" r="5" fill="#6E351A"/>
          </g>
          <g transform="translate(206,108)">
            <circle cx="0" cy="0" r="24" fill="#E0A558" stroke="#965D1E" stroke-width="2"/>
            <circle cx="0" cy="0" r="17" fill="none" stroke="#965D1E" stroke-width="1.2" stroke-dasharray="3 2"/>
            <circle cx="0" cy="0" r="5" fill="#6E351A"/>
          </g>
          <g transform="translate(248,125)">
            <circle cx="0" cy="0" r="22" fill="#D99B4E" stroke="#965D1E" stroke-width="2"/>
            <circle cx="0" cy="0" r="15" fill="none" stroke="#965D1E" stroke-width="1.2" stroke-dasharray="3 2"/>
            <circle cx="0" cy="0" r="4.5" fill="#6E351A"/>
          </g>
        `,
        daheena: `
          ${commonBg}
          <!-- Ornate Plate -->
          <ellipse cx="200" cy="126" rx="116" ry="52" fill="#163832" stroke="#C88A2E" stroke-width="2.5"/>
          <ellipse cx="200" cy="123" rx="106" ry="45" fill="#FAF4EA"/>
          <!-- Caramelized Amber Mosuli Daheena Squares -->
          <polygon points="145,108 195,96 212,122 162,135" fill="#7D3B14" stroke="#4D2108" stroke-width="1.8"/>
          <polygon points="198,96 248,108 232,135 182,123" fill="#8E4419" stroke="#4D2108" stroke-width="1.8"/>
          <!-- Shredded Coconut & Whole Walnuts -->
          <circle cx="178" cy="114" r="7" fill="#D4A36A" stroke="#7D4E24" stroke-width="1.2"/>
          <circle cx="215" cy="114" r="7" fill="#D4A36A" stroke="#7D4E24" stroke-width="1.2"/>
          <circle cx="165" cy="122" r="2" fill="#FFFFFF"/>
          <circle cx="190" cy="108" r="2" fill="#FFFFFF"/>
          <circle cx="225" cy="122" r="2" fill="#FFFFFF"/>
          <circle cx="205" cy="125" r="2" fill="#FFFFFF"/>
        `
      };

      return `<svg viewBox="0 0 400 210" class="w-full h-full object-cover" xmlns="http://www.w3.org/2000/svg">${artworks[artType] || artworks.kibbeh}</svg>`;
    }

    // =========================================================================
    // 3. AUTHENTIC MOSULI RECIPES DATABASE (12+ DETAILED DISHES)
    // =========================================================================
    const INITIAL_RECIPES = [
      {
        id: 'mosul-kibbeh',
        title: 'كبة الموصل (الكبة الموصلية الكبيرة)',
        category: 'الكبب والمعجنات',
        artType: 'kibbeh',
        calories: 690,
        unitName: 'قطعة ربع قرص',
        macros: { protein: 34, carbs: 56, fat: 36 },
        prepTime: 60,
        cookTime: 35,
        difficulty: 'متوسط إلى متقدم',
        origin: 'أيقونة المطبخ الموصلي وسيدة الموائد في نينوى، تمتاز بقرصها الدائري الرقيق المحشو باللحم المفروم واللوز والصنوبر والبهارات الموصلية العطرة.',
        ingredients: [
          { amount: 3, unit: 'كوب', name: 'جريش ناعم مع برغل ناعم (بنسبة 2 إلى 1)' },
          { amount: 400, unit: 'غرام', name: 'لحم هبرة غنم أو عجل خالٍ من الدهن (للقشرة)' },
          { amount: 600, unit: 'غرام', name: 'لحم غنم مفروم خشن مع قليل من الليّة (للحشوة)' },
          { amount: 3, unit: 'حبة', name: 'بصل كبير مفروم ناعماً' },
          { amount: 0.5, unit: 'كوب', name: 'لوز مقشر ومقطع أنصاف وصنوبر محمص' },
          { amount: 1, unit: 'ملعقة كبيرة', name: 'بهارات كبة موصلية (كبابة، فلفل أسود، قرفة، هيل)' },
          { amount: 1.5, unit: 'ملعقة صغيرة', name: 'ملح ناعم حسب الرغبة' }
        ],
        steps: [
          { text: 'نغسل الجريش والبرغل جيداً بالماء الفاتر ثم نصفيهما تماماً ونتركهما لمدة 20 دقيقة حتى تتفتح الحبات.', timer: 20 },
          { text: 'نخلط الجريش مع لحم الهبرة والملح ونصف ملعقة من البهارات، ثم ندق المزيج أو نفرمه بماكينة اللحم مرتين حتى تتكون عجينة ملساء ومطاطية.', timer: 0 },
          { text: 'لتحضير الحشوة: نذبل البصل المفروم في قدر واسع على نار متوسطة حتى يشف لونه، ثم نضيف اللحم المفروم ونقلبه حتى ينضج ويجف ماؤه.', timer: 15 },
          { text: 'نتبل الحشوة بالبهارات الموصلية والملح، ثم نرفعها عن النار ونضيف اللوز والصنوبر المحمص ونترك الحشوة تبرد تماماً.', timer: 0 },
          { text: 'نقسم عجينة الكبة إلى كرات متساوية؛ نفرد كل كرة بين ورقتي نايلون مبللتين بالماء على شكل قرص دائري رقيق جداً بسمك 3 ملم.', timer: 0 },
          { text: 'نوزع الحشوة بالتساوي فوق القرص الأول مع ترك الأطراف فارغة، ثم نغطيه بالقرص الثاني ونضغط الحواف جيداً لإخراج الهواء وإغلاق القرص بإحكام.', timer: 0 },
          { text: 'نسلق قرص الكبة في قدر واسع مليء بالماء المغلي المملح لمدة 12 دقيقة حتى يطفو، ثم نرفعه برفق ونقدمه ساخناً مع اللبن الموصلي أو الطرشي.', timer: 12 }
        ],
        secret: 'سر نجاح كب