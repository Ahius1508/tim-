<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Luyện Tập Tìm x — 200 Câu Hỏi Từ Mất Gốc Đến Nâng Cao</title>
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Google Fonts: Inter -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['Inter', 'sans-serif'],
                    },
                    colors: {
                        brand: {
                            50: '#eff6ff',
                            100: '#dbeafe',
                            200: '#bfdbfe',
                            500: '#3b82f6',
                            600: '#2563eb',
                            700: '#1d4ed8',
                            900: '#1e3a8a',
                        }
                    }
                }
            }
        }
    </script>
    <style>
        /* Tùy chỉnh thanh cuộn và hiển thị toán học đẹp mắt */
        .math-expr {
            font-family: 'Cambria Math', 'Times New Roman', serif;
            letter-spacing: 0.02em;
        }
        .custom-scrollbar::-webkit-scrollbar {
            width: 6px;
            height: 6px;
        }
        .custom-scrollbar::-webkit-scrollbar-track {
            background: #f1f5f9;
            border-radius: 8px;
        }
        .custom-scrollbar::-webkit-scrollbar-thumb {
            background: #cbd5e1;
            border-radius: 8px;
        }
        .custom-scrollbar::-webkit-scrollbar-thumb:hover {
            background: #94a3b8;
        }
        /* Hiệu ứng phân số HTML */
        .frac {
            display: inline-flex;
            flex-direction: column;
            align-items: center;
            vertical-align: middle;
            margin: 0 0.2rem;
            font-size: 0.9em;
            line-height: 1.1;
        }
        .frac > span:first-child {
            border-bottom: 1.5px solid currentColor;
            padding: 0 0.25rem 0.1rem;
        }
        .frac > span:last-child {
            padding: 0.1rem 0.25rem 0;
        }
        /* Animation mượt mà */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(8px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .animate-fade-in {
            animation: fadeIn 0.25s ease-out forwards;
        }
    </style>
</head>
<body class="bg-slate-50 text-slate-800 font-sans antialiased min-h-screen flex flex-col">

    <!-- Header -->
    <header class="bg-white border-b border-slate-200 sticky top-0 z-30 shadow-sm">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 h-16 flex items-center justify-between gap-4">
            <div class="flex items-center gap-3 cursor-pointer" onclick="goHome()">
                <div class="w-10 h-10 rounded-xl bg-brand-600 text-white flex items-center justify-center font-bold text-xl shadow-md shadow-brand-200">
                    x=?
                </div>
                <div>
                    <h1 class="font-bold text-slate-900 text-sm sm:text-base leading-tight">Luyện Tập Tìm x</h1>
                    <p class="text-xs text-slate-500 hidden sm:block">200 câu hỏi từ mất gốc đến nâng cao</p>
                </div>
            </div>

            <!-- Thanh trạng thái nhanh khi đang làm bài -->
            <div id="header-stats" class="hidden items-center gap-2 sm:gap-4">
                <div class="flex items-center gap-1.5 bg-slate-100 px-3 py-1.5 rounded-lg text-xs sm:text-sm font-medium text-slate-700">
                    <svg class="w-4 h-4 text-brand-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
                    <span id="timer-display">00:00</span>
                </div>
                <button onclick="goHome()" class="text-xs sm:text-sm font-medium text-slate-600 hover:text-brand-600 px-3 py-1.5 rounded-lg hover:bg-brand-50 transition">
                    ← Trang chủ
                </button>
            </div>
        </div>
    </header>

    <!-- Main Content -->
    <main class="flex-1 max-w-7xl w-full mx-auto px-4 sm:px-6 lg:px-8 py-6 sm:py-8">

        <!-- MÀN HÌNH 1: CHỌN CHẾ ĐỘ LUYỆN TẬP -->
        <section id="home-screen" class="animate-fade-in">
            <div class="text-center max-w-3xl mx-auto mb-10">
                <span class="inline-block px-3 py-1 rounded-full bg-brand-100 text-brand-700 text-xs font-semibold tracking-wide uppercase mb-3">
                    Học toán dễ hiểu cho người mất gốc
                </span>
                <h2 class="text-3xl sm:text-4xl font-extrabold text-slate-900 mb-4 leading-tight">
                    Chinh phục dạng bài <span class="text-brand-600">Tìm x</span> qua 200 câu hỏi trắc nghiệm
                </h2>
                <p class="text-slate-600 text-base sm:text-lg">
                    Mỗi câu hỏi đều được sinh tự động chuẩn xác toán học, có <strong>gợi ý quy tắc</strong> và <strong>giải thích chi tiết từng bước</strong> giúp bạn hiểu bản chất thay vì học vẹt.
                </p>
            </div>

            <!-- Nút làm toàn bộ 200 câu -->
            <div class="max-w-4xl mx-auto mb-8">
                <div onclick="startQuiz(0)" class="cursor-pointer group bg-gradient-to-r from-brand-600 to-blue-700 rounded-2xl p-6 sm:p-8 text-white shadow-lg shadow-brand-200 hover:shadow-xl hover:-translate-y-0.5 transition duration-200 flex flex-col sm:flex-row items-center justify-between gap-6">
                    <div>
                        <div class="inline-flex items-center gap-2 bg-white/20 px-3 py-1 rounded-full text-xs font-semibold mb-3">
                            <span>🔥 Toàn bộ lộ trình</span>
                            <span>•</span>
                            <span>200 câu</span>
                        </div>
                        <h3 class="text-2xl font-bold mb-2">Luyện tập trọn bộ 200 câu (Cấp 1 → Cấp 5)</h3>
                        <p class="text-blue-100 text-sm sm:text-base max-w-xl">
                            Đi từ phép cộng trừ cơ bản nhất đến phương trình lũy thừa, căn bậc hai và giá trị tuyệt đối. Phù hợp để ôn tập tổng thể.
                        </p>
                    </div>
                    <div class="shrink-0 bg-white text-brand-700 font-bold px-6 py-3.5 rounded-xl shadow group-hover:bg-brand-50 transition">
                        Bắt đầu ngay →
                    </div>
                </div>
            </div>

            <!-- 5 Cấp độ riêng biệt -->
            <div class="max-w-4xl mx-auto">
                <h3 class="text-lg font-bold text-slate-900 mb-4 flex items-center gap-2">
                    <span>Hoặc chọn luyện riêng từng cấp độ (40 câu/cấp)</span>
                </h3>
                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
                    <!-- Cấp 1 -->
                    <div onclick="startQuiz(1)" class="cursor-pointer bg-white rounded-2xl p-5 border border-slate-200 hover:border-brand-400 hover:shadow-md transition group flex flex-col justify-between">
                        <div>
                            <div class="flex items-center justify-between mb-3">
                                <span class="px-2.5 py-1 rounded-lg bg-emerald-100 text-emerald-700 text-xs font-bold">Cấp 1 • Câu 1–40</span>
                                <span class="text-xs font-medium text-slate-400">Rất dễ</span>
                            </div>
                            <h4 class="font-bold text-slate-900 text-lg mb-1 group-hover:text-brand-600 transition">Cơ bản mất gốc</h4>
                            <p class="text-sm text-slate-600 mb-4">Cộng, trừ, nhân, chia số tự nhiên & số nguyên: x+a=b, a−x=b, a·x=b, x:a=b.</p>
                        </div>
                        <span class="text-sm font-semibold text-brand-600 flex items-center gap-1">Luyện 40 câu <span>→</span></span>
                    </div>

                    <!-- Cấp 2 -->
                    <div onclick="startQuiz(2)" class="cursor-pointer bg-white rounded-2xl p-5 border border-slate-200 hover:border-brand-400 hover:shadow-md transition group flex flex-col justify-between">
                        <div>
                            <div class="flex items-center justify-between mb-3">
                                <span class="px-2.5 py-1 rounded-lg bg-sky-100 text-sky-700 text-xs font-bold">Cấp 2 • Câu 41–80</span>
                                <span class="text-xs font-medium text-slate-400">Cơ bản</span>
                            </div>
                            <h4 class="font-bold text-slate-900 text-lg mb-1 group-hover:text-brand-600 transition">Phối hợp 2 bước & Ngoặc</h4>
                            <p class="text-sm text-slate-600 mb-4">Dạng ax + b = c, ax − b = c, a(x + b) = c và quy tắc chuyển vế đổi dấu.</p>
                        </div>
                        <span class="text-sm font-semibold text-brand-600 flex items-center gap-1">Luyện 40 câu <span>→</span></span>
                    </div>

                    <!-- Cấp 3 -->
                    <div onclick="startQuiz(3)" class="cursor-pointer bg-white rounded-2xl p-5 border border-slate-200 hover:border-brand-400 hover:shadow-md transition group flex flex-col justify-between">
                        <div>
                            <div class="flex items-center justify-between mb-3">
                                <span class="px-2.5 py-1 rounded-lg bg-indigo-100 text-indigo-700 text-xs font-bold">Cấp 3 • Câu 81–120</span>
                                <span class="text-xs font-medium text-slate-400">Trung bình</span>
                            </div>
                            <h4 class="font-bold text-slate-900 text-lg mb-1 group-hover:text-brand-600 transition">Phân số & Tỉ lệ thức</h4>
                            <p class="text-sm text-slate-600 mb-4">Tìm x với phân số, nhân chéo a/b = x/c, ẩn ở hai vế ax + b = cx + d.</p>
                        </div>
                        <span class="text-sm font-semibold text-brand-600 flex items-center gap-1">Luyện 40 câu <span>→</span></span>
                    </div>

                    <!-- Cấp 4 -->
                    <div onclick="startQuiz(4)" class="cursor-pointer bg-white rounded-2xl p-5 border border-slate-200 hover:border-brand-400 hover:shadow-md transition group flex flex-col justify-between">
                        <div>
                            <div class="flex items-center justify-between mb-3">
                                <span class="px-2.5 py-1 rounded-lg bg-amber-100 text-amber-700 text-xs font-bold">Cấp 4 • Câu 121–160</span>
                                <span class="text-xs font-medium text-slate-400">Khá</span>
                            </div>
                            <h4 class="font-bold text-slate-900 text-lg mb-1 group-hover:text-brand-600 transition">Lũy thừa, Căn & Trị tuyệt đối</h4>
                            <p class="text-sm text-slate-600 mb-4">x² = a, |x − a| = b, √x = a và phương trình tích (x − a)(x − b) = 0.</p>
                        </div>
                        <span class="text-sm font-semibold text-brand-600 flex items-center gap-1">Luyện 40 câu <span>→</span></span>
                    </div>

                    <!-- Cấp 5 -->
                    <div onclick="startQuiz(5)" class="cursor-pointer bg-white rounded-2xl p-5 border border-slate-200 hover:border-brand-400 hover:shadow-md transition group flex flex-col justify-between">
                        <div>
                            <div class="flex items-center justify-between mb-3">
                                <span class="px-2.5 py-1 rounded-lg bg-rose-100 text-rose-700 text-xs font-bold">Cấp 5 • Câu 161–200</span>
                                <span class="text-xs font-medium text-slate-400">Nâng cao</span>
                            </div>
                            <h4 class="font-bold text-slate-900 text-lg mb-1 group-hover:text-brand-600 transition">Nâng cao & Tổng hợp</h4>
                            <p class="text-sm text-slate-600 mb-4">Bậc hai đưa về tích, ngoặc lồng nhau, x ở mẫu đơn giản, mũ a^(x+b) = a^c.</p>
                        </div>
                        <span class="text-sm font-semibold text-brand-600 flex items-center gap-1">Luyện 40 câu <span>→</span></span>
                    </div>

                    <!-- Mẹo học tập -->
                    <div class="bg-brand-50 rounded-2xl p-5 border border-brand-100 flex flex-col justify-center">
                        <h4 class="font-bold text-brand-900 mb-2 flex items-center gap-2">
                            <span>💡 Quy tắc vàng cho người mất gốc</span>
                        </h4>
                        <ul class="text-sm text-brand-800 space-y-1.5 list-disc list-inside">
                            <li>Chuyển vế thì <strong>đổi dấu</strong> (+ thành −, − thành +).</li>
                            <li>Nhân chuyển sang chia, chia chuyển sang nhân.</li>
                            <li>Luôn thử lại giá trị <em>x</em> vừa tìm được vào đề bài!</li>
                        </ul>
                    </div>
                </div>
            </div>
        </section>

        <!-- MÀN HÌNH 2: LÀM BÀI TẬP -->
        <section id="quiz-screen" class="hidden animate-fade-in">
            <!-- Thanh thống kê & tiến độ -->
            <div class="bg-white rounded-2xl border border-slate-200 p-4 sm:p-5 mb-6 shadow-sm">
                <div class="flex flex-wrap items-center justify-between gap-4 mb-3">
                    <div>
                        <h2 id="quiz-mode-title" class="font-bold text-slate-900 text-lg">Toàn bộ 200 câu</h2>
                        <p class="text-xs text-slate-500">Tiến độ: <span id="stat-answered" class="font-semibold text-slate-800">0</span> / <span id="stat-total">200</span> câu</p>
                    </div>
                    <div class="flex flex-wrap items-center gap-2 sm:gap-3 text-xs sm:text-sm font-semibold">
                        <span class="px-3 py-1 rounded-lg bg-emerald-50 text-emerald-700 border border-emerald-200">
                            Đúng: <span id="stat-correct">0</span>
                        </span>
                        <span class="px-3 py-1 rounded-lg bg-rose-50 text-rose-700 border border-rose-200">
                            Sai: <span id="stat-wrong">0</span>
                        </span>
                        <span class="px-3 py-1 rounded-lg bg-brand-50 text-brand-700 border border-brand-200">
                            Điểm: <span id="stat-score">0%</span>
                        </span>
                    </div>
                </div>
                <!-- Progress bar -->
                <div class="w-full h-2.5 bg-slate-100 rounded-full overflow-hidden">
                    <div id="progress-bar" class="h-full bg-brand-600 rounded-full transition-all duration-300" style="width: 0%"></div>
                </div>
            </div>

            <!-- Layout 2 cột trên Desktop -->
            <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
                <!-- Cột trái: Câu hỏi -->
                <div class="lg:col-span-8 space-y-5">
                    <div class="bg-white rounded-2xl border border-slate-200 p-5 sm:p-8 shadow-sm">
                        <!-- Badge câu hỏi -->
                        <div class="flex flex-wrap items-center justify-between gap-2 mb-5">
                            <div class="flex items-center gap-2">
                                <span id="q-number-badge" class="px-3 py-1 rounded-lg bg-slate-900 text-white text-xs font-bold">Câu 1</span>
                                <span id="q-level-badge" class="px-3 py-1 rounded-lg bg-emerald-100 text-emerald-700 text-xs font-bold">Cấp 1</span>
                            </div>
                            <button id="btn-hint" onclick="toggleHint()" class="text-xs sm:text-sm font-semibold text-amber-700 bg-amber-50 hover:bg-amber-100 border border-amber-200 px-3 py-1.5 rounded-lg transition flex items-center gap-1.5">
                                <span>💡</span> Gợi ý quy tắc
                            </button>
                        </div>

                        <!-- Hộp gợi ý -->
                        <div id="hint-box" class="hidden mb-5 p-4 rounded-xl bg-amber-50 border border-amber-200 text-amber-900 text-sm animate-fade-in">
                            <div class="font-bold mb-1">💡 Gợi ý cho bạn:</div>
                            <p id="hint-text"></p>
                        </div>

                        <!-- Nội dung đề bài -->
                        <div class="mb-7">
                            <p class="text-sm font-medium text-slate-500 mb-2">Tìm giá trị của <em class="font-serif font-bold text-slate-700">x</em> biết:</p>
                            <div id="q-prompt" class="math-expr text-2xl sm:text-3xl font-bold text-slate-900 bg-slate-50 border border-slate-200 rounded-xl p-5 sm:p-6 text-center overflow-x-auto">
                                <!-- Phương trình sẽ hiển thị ở đây -->
                            </div>
                        </div>

                        <!-- 4 Đáp án trắc nghiệm -->
                        <div id="options-grid" class="grid grid-cols-1 sm:grid-cols-2 gap-3 sm:gap-4">
                            <!-- Nút A, B, C, D sẽ được render bằng JS -->
                        </div>

                        <!-- Phản hồi & Lời giải chi tiết -->
                        <div id="explanation-box" class="hidden mt-6 p-5 rounded-xl border animate-fade-in">
                            <div id="feedback-header" class="font-bold text-lg mb-2 flex items-center gap-2"></div>
                            <div class="text-sm text-slate-700">
                                <div class="font-semibold text-slate-900 mb-2">📝 Giải thích chi tiết từng bước:</div>
                                <div id="explanation-steps" class="space-y-1.5 pl-1"></div>
                            </div>
                        </div>
                    </div>

                    <!-- Thanh nút điều hướng -->
                    <div class="flex flex-wrap items-center justify-between gap-3">
                        <button id="btn-prev" onclick="prevQuestion()" class="px-5 py-2.5 rounded-xl bg-white border border-slate-300 text-slate-700 font-semibold text-sm hover:bg-slate-50 disabled:opacity-40 disabled:cursor-not-allowed transition shadow-sm">
                            ← Câu trước
                        </button>

                        <div class="flex flex-wrap items-center gap-2">
                            <button onclick="retryWrongQuestions()" id="btn-retry-wrong" class="px-4 py-2.5 rounded-xl bg-rose-50 border border-rose-200 text-rose-700 font-semibold text-sm hover:bg-rose-100 transition">
                                Làm lại câu sai
                            </button>
                            <button onclick="regenerateQuiz()" class="px-4 py-2.5 rounded-xl bg-slate-100 border border-slate-200 text-slate-700 font-semibold text-sm hover:bg-slate-200 transition">
                                ↻ Tạo lại đề mới
                            </button>
                        </div>

                        <button id="btn-next" onclick="nextQuestion()" class="px-5 py-2.5 rounded-xl bg-brand-600 text-white font-semibold text-sm hover:bg-brand-700 disabled:opacity-40 disabled:cursor-not-allowed transition shadow-sm">
                            Câu tiếp theo →
                        </button>
                    </div>
                </div>

                <!-- Cột phải: Bảng điều hướng câu hỏi -->
                <div class="lg:col-span-4 bg-white rounded-2xl border border-slate-200 p-5 shadow-sm lg:sticky lg:top-24">
                    <div class="flex items-center justify-between mb-3">
                        <h3 class="font-bold text-slate-900 text-sm sm:text-base">Danh sách câu hỏi</h3>
                        <span id="grid-count-label" class="text-xs text-slate-500 font-medium">200 câu</span>
                    </div>
                    <!-- Chú thích màu -->
                    <div class="flex flex-wrap items-center gap-3 text-xs text-slate-600 mb-4 pb-3 border-b border-slate-100">
                        <span class="flex items-center gap-1.5"><span class="w-3 h-3 rounded bg-slate-100 border border-slate-300"></span> Chưa làm</span>
                        <span class="flex items-center gap-1.5"><span class="w-3 h-3 rounded bg-emerald-500"></span> Đúng</span>
                        <span class="flex items-center gap-1.5"><span class="w-3 h-3 rounded bg-rose-500"></span> Sai</span>
                    </div>
                    <!-- Grid số -->
                    <div id="question-grid" class="grid grid-cols-5 sm:grid-cols-8 lg:grid-cols-5 gap-2 max-h-[380px] overflow-y-auto custom-scrollbar pr-1">
                        <!-- Các ô số câu hỏi -->
                    </div>
                </div>
            </div>
        </section>
    </main>

    <!-- Thông báo tùy chỉnh (Toast/Modal thay thế alert) -->
    <div id="toast" class="fixed bottom-5 right-5 z-50 hidden bg-slate-900 text-white px-5 py-3 rounded-xl shadow-lg text-sm font-medium animate-fade-in"></div>

    <footer class="bg-white border-t border-slate-200 py-5 mt-10">
        <div class="max-w-7xl mx-auto px-4 text-center text-xs sm:text-sm text-slate-500">
            Ứng dụng <strong>Luyện Tập Tìm x</strong> — Chúc bạn học tốt và tự tin làm chủ môn Toán!
        </div>
    </footer>

    <script>
        /* =========================================================================
           1. TIỆN ÍCH TOÁN HỌC & ĐỊNH DẠNG HTML
        ========================================================================= */
        const randInt = (min, max) => Math.floor(Math.random() * (max - min + 1)) + min;
        const pick = (arr) => arr[Math.floor(Math.random() * arr.length)];
        const shuffle = (arr) => {
            const a = [...arr];
            for (let i = a.length - 1; i > 0; i--) {
                const j = Math.floor(Math.random() * (i + 1));
                [a[i], a[j]] = [a[j], a[i]];
            }
            return a;
        };

        // Định dạng số âm có ngoặc khi cần
        const fmtNum = (n) => (n < 0 ? `(${n})` : `${n}`);
        // Định dạng phân số HTML
        const fracHTML = (num, den) => `<span class="frac"><span>${num}</span><span>${den}</span></span>`;
        // Tạo 3 đáp án nhiễu số nguyên hợp lý, đảm bảo duy nhất
        function makeIntOptions(correct) {
            const set = new Set([correct]);
            const deltas = [-3, -2, -1, 1, 2, 3, 4, -4, 5, -5, 10, -10];
            while (set.size < 4) {
                const strategy = Math.random();
                let fake;
                if (strategy < 0.25 && correct !== 0) {
                    fake = -correct; // Lỗi quên đổi dấu
                } else {
                    fake = correct + pick(deltas);
                }
                set.add(fake);
            }
            return shuffle(Array.from(set).map(v => ({ label: `x = ${v}`, value: v })));
        }

        // Tạo đáp án cho câu có 2 nghiệm (ví dụ x = 2 hoặc x = -2)
        function makeTwoRootOptions(r1, r2) {
            const sorted = [r1, r2].sort((a, b) => a - b);
            const fmtPair = (a, b) => a === b ? `x = ${a}` : `x = ${a} hoặc x = ${b}`;
            const correctStr = fmtPair(sorted[0], sorted[1]);
            const set = new Set([correctStr]);

            const candidates = [
                fmtPair(sorted[0] + 1, sorted[1] + 1),
                fmtPair(sorted[0] - 1, sorted[1] - 1),
                fmtPair(-sorted[1], -sorted[0]),
                `x = ${sorted[1]}`,
                `x = ${sorted[0]}`,
                fmtPair(sorted[0], sorted[1] + 2)
            ];
            for (const c of candidates) {
                if (set.size < 4) set.add(c);
            }
            while (set.size < 4) {
                const a = sorted[0] + randInt(-3, 3);
                const b = sorted[1] + randInt(-3, 3);
                set.add(fmtPair(Math.min(a, b), Math.max(a, b)));
            }
            return shuffle(Array.from(set).map(str => ({ label: str, value: str })));
        }

        /* =========================================================================
           2. BỘ SINH ĐỀ 5 CẤP ĐỘ (MỖI CẤP 40 CÂU = 200 CÂU)
        ========================================================================= */

        // Cấp 1: Cơ bản cho người mất gốc (Cộng, trừ, nhân, chia số tự nhiên & nguyên)
        function genLevel1(idx) {
            const type = idx % 5;
            if (type === 0) { // x + a = b
                const a = randInt(2, 25);
                const x = randInt(-15, 25);
                const b = x + a;
                return {
                    level: 1,
                    prompt: `x + ${a} = ${b}`,
                    hint: "Muốn tìm số hạng chưa biết, ta lấy Tổng trừ đi số hạng đã biết (chuyển +a sang vế phải thành −a).",
                    options: makeIntOptions(x),
                    correctValue: x,
                    steps: [
                        `Ta có: x + ${a} = ${b}`,
                        `Chuyển ${a} sang vế phải và đổi dấu: x = ${b} − ${a}`,
                        `Tính kết quả: x = ${x}`
                    ]
                };
            }
            if (type === 1) { // x - a = b
                const a = randInt(2, 25);
                const x = randInt(-10, 30);
                const b = x - a;
                return {
                    level: 1,
                    prompt: `x − ${a} = ${b}`,
                    hint: "Muốn tìm số bị trừ, ta lấy Hiệu cộng với số trừ (chuyển −a sang vế phải thành +a).",
                    options: makeIntOptions(x),
                    correctValue: x,
                    steps: [
                        `Ta có: x − ${a} = ${b}`,
                        `Chuyển −${a} sang vế phải và đổi dấu: x = ${b} + ${a}`,
                        `Tính kết quả: x = ${x}`
                    ]
                };
            }
            if (type === 2) { // a - x = b
                const a = randInt(5, 35);
                const x = randInt(-10, 25);
                const b = a - x;
                return {
                    level: 1,
                    prompt: `${a} − x = ${b}`,
                    hint: "Muốn tìm số trừ, ta lấy Số bị trừ trừ đi Hiệu.",
                    options: makeIntOptions(x),
                    correctValue: x,
                    steps: [
                        `Ta có: ${a} − x = ${b}`,
                        `Áp dụng quy tắc tìm số trừ: x = ${a} − ${fmtNum(b)}`,
                        `Tính kết quả: x = ${x}`
                    ]
                };
            }
            if (type === 3) { // a . x = b
                const a = pick([-6, -5, -4, -3, -2, 2, 3, 4, 5, 6, 7, 8, 9]);
                const x = randInt(-12, 12);
                const b = a * x;
                return {
                    level: 1,
                    prompt: `${a} · x = ${b}`,
                    hint: "Muốn tìm thừa số chưa biết, ta lấy Tích chia cho thừa số đã biết.",
                    options: makeIntOptions(x),
                    correctValue: x,
                    steps: [
                        `Ta có: ${a} · x = ${b}`,
                        `Chia cả hai vế cho ${a}: x = ${b} : ${fmtNum(a)}`,
                        `Tính kết quả: x = ${x}`
                    ]
                };
            }
            // x : a = b
            const a = pick([-5, -4, -3, -2, 2, 3, 4, 5, 6, 7, 8]);
            const b = randInt(-10, 12);
            const x = a * b;
            return {
                level: 1,
                prompt: `x : ${fmtNum(a)} = ${b}`,
                hint: "Muốn tìm số bị chia, ta lấy Thương nhân với số chia.",
                options: makeIntOptions(x),
                correctValue: x,
                steps: [
                    `Ta có: x : ${fmtNum(a)} = ${b}`,
                    `Nhân cả hai vế với ${fmtNum(a)}: x = ${b} · ${fmtNum(a)}`,
                    `Tính kết quả: x = ${x}`
                ]
            };
        }

        // Cấp 2: Phối hợp 2 bước & Dấu ngoặc
        function genLevel2(idx) {
            const type = idx % 4;
            if (type === 0) { // ax + b = c
                const a = pick([2, 3, 4, 5, -2, -3, -4]);
                const x = randInt(-9, 12);
                const b = randInt(1, 20);
                const c = a * x + b;
                return {
                    level: 2,
                    prompt: `${a}x + ${b} = ${c}`,
                    hint: "Bước 1: Chuyển +b sang vế phải thành −b. Bước 2: Chia cả hai vế cho hệ số của x.",
                    options: makeIntOptions(x),
                    correctValue: x,
                    steps: [
                        `Ta có: ${a}x + ${b} = ${c}`,
                        `Chuyển ${b} sang vế phải: ${a}x = ${c} − ${b} = ${c - b}`,
                        `Chia hai vế cho ${a}: x = ${c - b} : ${fmtNum(a)} = ${x}`
                    ]
                };
            }
            if (type === 1) { // ax - b = c
                const a = pick([2, 3, 4, 5, 6, -2, -3]);
                const x = randInt(-8, 12);
                const b = randInt(1, 20);
                const c = a * x - b;
                return {
                    level: 2,
                    prompt: `${a}x − ${b} = ${c}`,
                    hint: "Bước 1: Chuyển −b sang vế phải thành +b. Bước 2: Chia cả hai vế cho hệ số của x.",
                    options: makeIntOptions(x),
                    correctValue: x,
                    steps: [
                        `Ta có: ${a}x − ${b} = ${c}`,
                        `Chuyển −${b} sang vế phải: ${a}x = ${c} + ${b} = ${c + b}`,
                        `Chia hai vế cho ${a}: x = ${c + b} : ${fmtNum(a)} = ${x}`
                    ]
                };
            }
            if (type === 2) { // a(x + b) = c
                const a = pick([2, 3, 4, 5, -2, -3]);
                const x = randInt(-8, 10);
                const b = randInt(-10, 10) || 3;
                const c = a * (x + b);
                const innerSign = b >= 0 ? `x + ${b}` : `x − ${Math.abs(b)}`;
                return {
                    level: 2,
                    prompt: `${a}(${innerSign}) = ${c}`,
                    hint: `Có thể chia cả hai vế cho ${a} trước cho gọn, sau đó chuyển vế tìm x.`,
                    options: makeIntOptions(x),
                    correctValue: x,
                    steps: [
                        `Ta có: ${a}(${innerSign}) = ${c}`,
                        `Chia hai vế cho ${a}: ${innerSign} = ${c} : ${fmtNum(a)} = ${x + b}`,
                        `Chuyển vế đổi dấu: x = ${x + b} ${b >= 0 ? '− ' + b : '+ ' + Math.abs(b)} = ${x}`
                    ]
                };
            }
            // c - a(x - b) = d -> đưa về gọn
            const a = pick([2, 3, 4]);
            const x = randInt(-6, 10);
            const b = randInt(1, 8);
            const c = randInt(10, 30);
            const d = c - a * (x - b);
            return {
                level: 2,
                prompt: `${c} − ${a}(x − ${b}) = ${d}`,
                hint: `Coi ${a}(x − ${b}) là số trừ chưa biết. Lấy ${c} trừ đi ${d} trước.`,
                options: makeIntOptions(x),
                correctValue: x,
                steps: [
                    `Ta có: ${a}(x − ${b}) = ${c} − ${fmtNum(d)} = ${c - d}`,
                    `Chia hai vế cho ${a}: x − ${b} = ${(c - d) / a}`,
                    `Chuyển −${b} sang phải: x = ${(c - d) / a} + ${b} = ${x}`
                ]
            };
        }

        // Cấp 3: Phân số & Tỉ lệ thức & Ẩn ở hai vế
        function genLevel3(idx) {
            const type = idx % 4;
            if (type === 0) { // x/a = b/c (tỉ lệ thức nhân chéo)
                const k = pick([-3, -2, 2, 3, 4]);
                const b = pick([1, 2, 3, 4, 5, -2, -3]);
                const c = pick([2, 3, 4, 5, 6]);
                const a = c * k;
                const x = b * k;
                return {
                    level: 3,
                    prompt: `${fracHTML('x', a)} = ${fracHTML(b, c)}`,
                    hint: "Áp dụng tính chất tỉ lệ thức (nhân chéo): a/b = c/d ⇒ a · d = b · c.",
                    options: makeIntOptions(x),
                    correctValue: x,
                    steps: [
                        `Từ tỉ lệ thức, ta nhân chéo: x · ${c} = ${a} · ${fmtNum(b)}`,
                        `Tính vế phải: ${c}x = ${a * b}`,
                        `Chia hai vế cho ${c}: x = ${a * b} : ${c} = ${x}`
                    ]
                };
            }
            if (type === 1) { // a/b = x/c
                const k = pick([2, 3, 4, 5, -2]);
                const a = pick([1, 2, 3, 4, 5]);
                const b = pick([2, 3, 5, 7]);
                const c = b * k;
                const x = a * k;
                return {
                    level: 3,
                    prompt: `${fracHTML(a, b)} = ${fracHTML('x', c)}`,
                    hint: "Nhân chéo hoặc nhận xét mẫu số nhân bao nhiêu lần thì tử số nhân bấy nhiêu lần.",
                    options: makeIntOptions(x),
                    correctValue: x,
                    steps: [
                        `Nhân chéo: ${b} · x = ${a} · ${c}`,
                        `Ta được: ${b}x = ${a * c}`,
                        `Suy ra: x = ${a * c} : ${b} = ${x}`
                    ]
                };
            }
            if (type === 2) { // x/a + b/a = c
                const a = pick([2, 3, 4, 5, 6]);
                const c = randInt(1, 6);
                const b = randInt(1, 5);
                const x = c * a - b;
                return {
                    level: 3,
                    prompt: `${fracHTML('x', a)} + ${fracHTML(b, a)} = ${c}`,
                    hint: "Hai phân số cùng mẫu, ta cộng tử giữ nguyên mẫu trước, rồi nhân chéo.",
                    options: makeIntOptions(x),
                    correctValue: x,
                    steps: [
                        `Cộng hai phân số cùng mẫu: ${fracHTML(`x + ${b}`, a)} = ${c}`,
                        `Nhân hai vế với ${a}: x + ${b} = ${c * a}`,
                        `Chuyển vế: x = ${c * a} − ${b} = ${x}`
                    ]
                };
            }
            // Phương trình chứa ẩn ở hai vế: ax + b = cx + d
            const a = randInt(4, 9);
            const c = randInt(1, a - 1);
            const x = randInt(-8, 10);
            const b = randInt(-10, 12);
            const d = (a - c) * x + b;
            const left = b >= 0 ? `${a}x + ${b}` : `${a}x − ${Math.abs(b)}`;
            const right = d >= 0 ? `${c}x + ${d}` : `${c}x − ${Math.abs(d)}`;
            return {
                level: 3,
                prompt: `${left} = ${right}`,
                hint: "Chuyển tất cả hạng tử chứa x sang vế trái, số tự do sang vế phải (nhớ đổi dấu!).",
                options: makeIntOptions(x),
                correctValue: x,
                steps: [
                    `Chuyển ${c}x sang trái và ${b} sang phải:`,
                    `${a}x − ${c}x = ${d} ${b >= 0 ? '− ' + b : '+ ' + Math.abs(b)}`,
                    `Thu gọn: ${a - c}x = ${d - b}`,
                    `Chia hai vế cho ${a - c}: x = ${x}`
                ]
            };
        }

        // Cấp 4: Lũy thừa, Căn bậc hai & Giá trị tuyệt đối
        function genLevel4(idx) {
            const type = idx % 4;
            if (type === 0) { // x^2 = a
                const k = randInt(2, 12);
                const a = k * k;
                const opts = makeTwoRootOptions(-k, k);
                const correctVal = `x = ${-k} hoặc x = ${k}`;
                return {
                    level: 4,
                    prompt: `x² = ${a}`,
                    hint: "Chú ý! Số dương có 2 căn bậc hai đối nhau. Cả số dương và số âm bình phương lên đều ra số dương.",
                    options: opts,
                    correctValue: correctVal,
                    steps: [
                        `Ta có: x² = ${a} = ${k}² = (${-k})²`,
                        `Do đó x nhận hai giá trị đối nhau: x = ${k} hoặc x = ${-k}`,
                        `Vậy đáp án đúng là: ${correctVal}`
                    ]
                };
            }
            if (type === 1) { // |x - a| = b
                const a = randInt(1, 10);
                const b = randInt(2, 9);
                const r1 = a - b;
                const r2 = a + b;
                const opts = makeTwoRootOptions(r1, r2);
                const correctVal = `x = ${Math.min(r1, r2)} hoặc x = ${Math.max(r1, r2)}`;
                return {
                    level: 4,
                    prompt: `|x − ${a}| = ${b}`,
                    hint: "Với b > 0, phương trình |A| = b có 2 trường hợp: A = b hoặc A = −b.",
                    options: opts,
                    correctValue: correctVal,
                    steps: [
                        `Chia làm 2 trường hợp:`,
                        `• TH1: x − ${a} = ${b} ⇒ x = ${b} + ${a} = ${a + b}`,
                        `• TH2: x − ${a} = −${b} ⇒ x = −${b} + ${a} = ${a - b}`,
                        `Vậy: ${correctVal}`
                    ]
                };
            }
            if (type === 2) { // √x = a (với x >= 0)
                const a = randInt(2, 13);
                const x = a * a;
                return {
                    level: 4,
                    prompt: `√x = ${a} &nbsp;<span class="text-sm font-sans text-slate-500">(x ≥ 0)</span>`,
                    hint: "Bình phương cả hai vế của phương trình để mất dấu căn bậc hai.",
                    options: makeIntOptions(x),
                    correctValue: x,
                    steps: [
                        `Điều kiện xác định: x ≥ 0`,
                        `Bình phương hai vế: (√x)² = ${a}²`,
                        `Suy ra: x = ${x} (thỏa mãn điều kiện)`
                    ]
                };
            }
            // Tích bằng 0: (x - a)(x + b) = 0
            const r1 = randInt(-8, 8);
            let r2 = randInt(-8, 8);
            if (r2 === r1) r2 += 2;
            const part1 = r1 >= 0 ? `(x − ${r1})` : `(x + ${Math.abs(r1)})`;
            const part2 = r2 >= 0 ? `(x − ${r2})` : `(x + ${Math.abs(r2)})`;
            const s1 = Math.min(r1, r2);
            const s2 = Math.max(r1, r2);
            const correctVal = `x = ${s1} hoặc x = ${s2}`;
            return {
                level: 4,
                prompt: `${part1}${part2} = 0`,
                hint: "Một tích bằng 0 khi và chỉ khi ít nhất một thừa số bằng 0: A · B = 0 ⇔ A = 0 hoặc B = 0.",
                options: makeTwoRootOptions(s1, s2),
                correctValue: correctVal,
                steps: [
                    `Cho từng nhân tử bằng 0:`,
                    `• ${part1.slice(1, -1)} = 0 ⇒ x = ${r1}`,
                    `• ${part2.slice(1, -1)} = 0 ⇒ x = ${r2}`,
                    `Vậy: ${correctVal}`
                ]
            };
        }

        // Cấp 5: Nâng cao & Tổng hợp
        function genLevel5(idx) {
            const type = idx % 4;
            if (type === 0) { // Lũy thừa cùng cơ số: a^(x + b) = a^c
                const base = pick([2, 3, 5]);
                const c = randInt(3, 6);
                const val = Math.pow(base, c);
                const b = randInt(1, 3);
                const x = c - b;
                return {
                    level: 5,
                    prompt: `${base}<sup>x + ${b}</sup> = ${val}`,
                    hint: `Đưa số ${val} về dạng lũy thừa có cơ số ${base}, sau đó cho hai số mũ bằng nhau.`,
                    options: makeIntOptions(x),
                    correctValue: x,
                    steps: [
                        `Ta nhận thấy: ${val} = ${base}<sup>${c}</sup>`,
                        `Phương trình trở thành: ${base}<sup>x + ${b}</sup> = ${base}<sup>${c}</sup>`,
                        `Hai lũy thừa cùng cơ số bằng nhau ⇒ số mũ bằng nhau: x + ${b} = ${c}`,
                        `Giải ra: x = ${c} − ${b} = ${x}`
                    ]
                };
            }
            if (type === 1) { // Phương trình bậc hai đơn giản đưa về tích: x^2 + bx + c = 0
                const r1 = randInt(1, 6);
                const r2 = randInt(1, 6);
                // (x - r1)(x - r2) = x^2 - (r1+r2)x + r1*r2
                const sum = r1 + r2;
                const prod = r1 * r2;
                const s1 = Math.min(r1, r2);
                const s2 = Math.max(r1, r2);
                const correctVal = s1 === s2 ? `x = ${s1}` : `x = ${s1} hoặc x = ${s2}`;
                return {
                    level: 5,
                    prompt: `x² − ${sum}x + ${prod} = 0`,
                    hint: `Tách hạng tử giữa −${sum}x thành −${r1}x − ${r2}x để đặt nhân tử chung đưa về phương trình tích.`,
                    options: makeTwoRootOptions(s1, s2),
                    correctValue: correctVal,
                    steps: [
                        `Tách hạng tử: x² − ${r1}x − ${r2}x + ${prod} = 0`,
                        `Nhóm hạng tử: x(x − ${r1}) − ${r2}(x − ${r1}) = 0`,
                        `Đưa về tích: (x − ${r1})(x − ${r2}) = 0`,
                        `Suy ra: ${correctVal}`
                    ]
                };
            }
            if (type === 2) { // Phân số chứa x ở mẫu đơn giản: a / (x - b) = c
                const c = pick([2, 3, 4, 5]);
                const diff = pick([1, 2, 3, 4, -2]);
                const a = c * diff;
                const b = randInt(1, 6);
                const x = diff + b;
                return {
                    level: 5,
                    prompt: `${fracHTML(a, `x − ${b}`)} = ${c} &nbsp;<span class="text-sm font-sans text-slate-500">(x ≠ ${b})</span>`,
                    hint: `Coi (x − ${b}) là số chia chưa biết. Lấy số bị chia ${a} chia cho thương ${c}.`,
                    options: makeIntOptions(x),
                    correctValue: x,
                    steps: [
                        `Điều kiện xác định: x ≠ ${b}`,
                        `Ta có: x − ${b} = ${a} : ${c} = ${diff}`,
                        `Chuyển −${b} sang vế phải: x = ${diff} + ${b} = ${x} (thỏa mãn ĐKXĐ)`
                    ]
                };
            }
            // Ngoặc lồng nhau: a[b - (x - c)] = d
            const a = pick([2, 3]);
            const x = randInt(1, 10);
            const c = randInt(1, 5);
            const b = randInt(8, 15);
            const inner = b - (x - c);
            const d = a * inner;
            return {
                level: 5,
                prompt: `${a} · [${b} − (x − ${c})] = ${d}`,
                hint: "Làm từ ngoài vào trong: Chia hai vế cho hệ số trước ngoặc vuông, rồi phá ngoặc tròn (chú ý đổi dấu khi trước ngoặc là dấu −).",
                options: makeIntOptions(x),
                correctValue: x,
                steps: [
                    `Chia hai vế cho ${a}: ${b} − (x − ${c}) = ${d} : ${a} = ${inner}`,
                    `Phá ngoặc (có dấu trừ trước ngoặc nên đổi dấu): ${b} − x + ${c} = ${inner}`,
                    `Thu gọn: ${b + c} − x = ${inner}`,
                    `Tìm x: x = ${b + c} − ${fmtNum(inner)} = ${x}`
                ]
            };
        }

        // Sinh đủ 200 câu hỏi (40 câu mỗi cấp)
        function generateAll200() {
            const list = [];
            const generators = [genLevel1, genLevel2, genLevel3, genLevel4, genLevel5];
            let globalId = 1;
            generators.forEach((gen, lvIdx) => {
                for (let i = 0; i < 40; i++) {
                    const q = gen(i);
                    q.id = globalId++;
                    q.selected = null; // Lưu đáp án người dùng chọn
                    q.isCorrect = null;
                    list.push(q);
                }
            });
            return list;
        }

        /* =========================================================================
           3. QUẢN LÝ TRẠNG THÁI (STATE) & ĐỒNG HỒ
        ========================================================================= */
        let allQuestions = generateAll200();
        let activeQuestions = [];
        let currentIndex = 0;
        let currentMode = 0; // 0: 200 câu, 1..5: từng cấp
        let timerInterval = null;
        let elapsedSeconds = 0;

        const levelBadges = {
            1: { text: 'Cấp 1 • Cơ bản', cls: 'bg-emerald-100 text-emerald-700' },
            2: { text: 'Cấp 2 • 2 bước', cls: 'bg-sky-100 text-sky-700' },
            3: { text: 'Cấp 3 • Phân số', cls: 'bg-indigo-100 text-indigo-700' },
            4: { text: 'Cấp 4 • Lũy thừa & |x|', cls: 'bg-amber-100 text-amber-700' },
            5: { text: 'Cấp 5 • Nâng cao', cls: 'bg-rose-100 text-rose-700' }
        };

        function startTimer() {
            stopTimer();
            elapsedSeconds = 0;
            updateTimerUI();
            timerInterval = setInterval(() => {
                elapsedSeconds++;
                updateTimerUI();
            }, 1000);
        }

        function stopTimer() {
            if (timerInterval) clearInterval(timerInterval);
        }

        function updateTimerUI() {
            const m = String(Math.floor(elapsedSeconds / 60)).padStart(2, '0');
            const s = String(elapsedSeconds % 60).padStart(2, '0');
            document.getElementById('timer-display').textContent = `${m}:${s}`;
        }

        function showToast(msg) {
            const t = document.getElementById('toast');
            t.textContent = msg;
            t.classList.remove('hidden');
            setTimeout(() => t.classList.add('hidden'), 2600);
        }

        /* =========================================================================
           4. ĐIỀU HƯỚNG & HIỂN THỊ GIAO DIỆN
        ========================================================================= */
        function goHome() {
            stopTimer();
            document.getElementById('quiz-screen').classList.add('hidden');
            document.getElementById('header-stats').classList.add('hidden');
            document.getElementById('header-stats').classList.remove('flex');
            document.getElementById('home-screen').classList.remove('hidden');
            window.scrollTo({ top: 0, behavior: 'smooth' });
        }

        function startQuiz(mode) {
            currentMode = mode;
            if (mode === 0) {
                activeQuestions = allQuestions;
                document.getElementById('quiz-mode-title').textContent = 'Toàn bộ 200 câu hỏi (Cấp 1 → Cấp 5)';
            } else {
                activeQuestions = allQuestions.filter(q => q.level === mode);
                document.getElementById('quiz-mode-title').textContent = `Luyện tập ${levelBadges[mode].text} (40 câu)`;
            }
            currentIndex = 0;

            document.getElementById('home-screen').classList.add('hidden');
            document.getElementById('quiz-screen').classList.remove('hidden');
            document.getElementById('header-stats').classList.remove('hidden');
            document.getElementById('header-stats').classList.add('flex');

            startTimer();
            renderQuestionGrid();
            renderCurrentQuestion();
            updateStats();
            window.scrollTo({ top: 0, behavior: 'smooth' });
        }

        function renderCurrentQuestion() {
            const q = activeQuestions[currentIndex];
            if (!q) return;

            // Badge
            document.getElementById('q-number-badge').textContent = `Câu ${currentIndex + 1} / ${activeQuestions.length}`;
            const lv = levelBadges[q.level];
            const lvEl = document.getElementById('q-level-badge');
            lvEl.textContent = lv.text;
            lvEl.className = `px-3 py-1 rounded-lg text-xs font-bold ${lv.cls}`;

            // Ẩn gợi ý mỗi khi chuyển câu
            document.getElementById('hint-box').classList.add('hidden');
            document.getElementById('hint-text').textContent = q.hint;

            // Đề bài
            document.getElementById('q-prompt').innerHTML = q.prompt;

            // Đáp án
            const letters = ['A', 'B', 'C', 'D'];
            const grid = document.getElementById('options-grid');
            grid.innerHTML = '';

            q.options.forEach((opt, idx) => {
                const btn = document.createElement('button');
                const isAnswered = q.selected !== null;
                const isThisSelected = isAnswered && q.selected === opt.value;
                const isThisCorrect = opt.value === q.correctValue;

                let btnClass = 'text-left p-4 rounded-xl border-2 font-semibold transition flex items-center gap-3 ';
                if (!isAnswered) {
                    btnClass += 'border-slate-200 bg-white hover:border-brand-500 hover:bg-brand-50 text-slate-800 cursor-pointer';
                } else {
                    btnClass += 'cursor-default ';
                    if (isThisCorrect) {
                        btnClass += 'border-emerald-500 bg-emerald-50 text-emerald-900';
                    } else if (isThisSelected && !isThisCorrect) {
                        btnClass += 'border-rose-500 bg-rose-50 text-rose-900';
                    } else {
                        btnClass += 'border-slate-100 bg-slate-50 text-slate-400';
                    }
                }

                btn.className = btnClass;
                btn.innerHTML = `
                    <span class="w-8 h-8 rounded-lg flex items-center justify-center text-sm font-bold shrink-0 ${
                        !isAnswered ? 'bg-slate-100 text-slate-700' :
                        isThisCorrect ? 'bg-emerald-500 text-white' :
                        isThisSelected ? 'bg-rose-500 text-white' : 'bg-slate-200 text-slate-500'
                    }">${letters[idx]}</span>
                    <span class="math-expr text-base sm:text-lg">${opt.label}</span>
                `;

                if (!isAnswered) {
                    btn.onclick = () => selectAnswer(opt.value);
                }
                grid.appendChild(btn);
            });

            // Hộp giải thích
            const expBox = document.getElementById('explanation-box');
            const fbHeader = document.getElementById('feedback-header');
            const stepsEl = document.getElementById('explanation-steps');

            if (q.selected !== null) {
                expBox.classList.remove('hidden');
                if (q.isCorrect) {
                    expBox.className = 'mt-6 p-5 rounded-xl border border-emerald-200 bg-emerald-50/70 animate-fade-in';
                    fbHeader.className = 'font-bold text-lg mb-2 flex items-center gap-2 text-emerald-700';
                    fbHeader.innerHTML = '✅ Chính xác! Làm tốt lắm!';
                } else {
                    expBox.className = 'mt-6 p-5 rounded-xl border border-rose-200 bg-rose-50/70 animate-fade-in';
                    fbHeader.className = 'font-bold text-lg mb-2 flex items-center gap-2 text-rose-700';
                    fbHeader.innerHTML = '❌ Chưa đúng rồi! Xem lời giải bên dưới nhé.';
                }
                stepsEl.innerHTML = q.steps.map((s, i) => `
                    <div class="flex items-start gap-2">
                        <span class="font-bold text-brand-700 shrink-0">Bước ${i + 1}:</span>
                        <span class="math-expr text-base">${s}</span>
                    </div>
                `).join('');
            } else {
                expBox.classList.add('hidden');
            }

            // Nút trước/sau
            document.getElementById('btn-prev').disabled = currentIndex === 0;
            document.getElementById('btn-next').disabled = currentIndex === activeQuestions.length - 1;

            // Highlight ô hiện tại trong grid
            updateGridHighlight();
        }

        function selectAnswer(value) {
            const q = activeQuestions[currentIndex];
            if (q.selected !== null) return;
            q.selected = value;
            q.isCorrect = (value === q.correctValue);
            renderCurrentQuestion();
            updateStats();
            updateGridButton(currentIndex);
        }

        function toggleHint() {
            const box = document.getElementById('hint-box');
            box.classList.toggle('hidden');
        }

        function prevQuestion() {
            if (currentIndex > 0) {
                currentIndex--;
                renderCurrentQuestion();
            }
        }

        function nextQuestion() {
            if (currentIndex < activeQuestions.length - 1) {
                currentIndex++;
                renderCurrentQuestion();
            }
        }

        function updateStats() {
            const total = activeQuestions.length;
            const answered = activeQuestions.filter(q => q.selected !== null).length;
            const correct = activeQuestions.filter(q => q.isCorrect === true).length;
            const wrong = activeQuestions.filter(q => q.isCorrect === false).length;
            const pct = total > 0 ? Math.round((correct / total) * 100) : 0;
            const progPct = total > 0 ? Math.round((answered / total) * 100) : 0;

            document.getElementById('stat-total').textContent = total;
            document.getElementById('stat-answered').textContent = answered;
            document.getElementById('stat-correct').textContent = correct;
            document.getElementById('stat-wrong').textContent = wrong;
            document.getElementById('stat-score').textContent = `${pct}%`;
            document.getElementById('progress-bar').style.width = `${progPct}%`;
            document.getElementById('grid-count-label').textContent = `${total} câu`;
        }

        function renderQuestionGrid() {
            const grid = document.getElementById('question-grid');
            grid.innerHTML = '';
            activeQuestions.forEach((q, idx) => {
                const btn = document.createElement('button');
                btn.id = `grid-btn-${idx}`;
                btn.textContent = idx + 1;
                btn.onclick = () => {
                    currentIndex = idx;
                    renderCurrentQuestion();
                };
                grid.appendChild(btn);
                updateGridButton(idx);
            });
            updateGridHighlight();
        }

        function updateGridButton(idx) {
            const btn = document.getElementById(`grid-btn-${idx}`);
            if (!btn) return;
            const q = activeQuestions[idx];
            let cls = 'h-9 rounded-lg text-xs font-bold border transition ';
            if (q.selected === null) {
                cls += 'bg-slate-50 border-slate-200 text-slate-600 hover:bg-slate-100';
            } else if (q.isCorrect) {
                cls += 'bg-emerald-500 border-emerald-600 text-white';
            } else {
                cls += 'bg-rose-500 border-rose-600 text-white';
            }
            btn.className = cls;
        }

        function updateGridHighlight() {
            activeQuestions.forEach((_, idx) => {
                const btn = document.getElementById(`grid-btn-${idx}`);
                if (!btn) return;
                if (idx === currentIndex) {
                    btn.classList.add('ring-2', 'ring-brand-600', 'ring-offset-1');
                } else {
                    btn.classList.remove('ring-2', 'ring-brand-600', 'ring-offset-1');
                }
            });
        }

        function retryWrongQuestions() {
            const wrongList = activeQuestions.filter(q => q.isCorrect === false);
            if (wrongList.length === 0) {
                showToast('Tuyệt vời! Bạn chưa có câu nào làm sai để làm lại.');
                return;
            }
            wrongList.forEach(q => {
                q.selected = null;
                q.isCorrect = null;
            });
            activeQuestions = wrongList;
            currentIndex = 0;
            document.getElementById('quiz-mode-title').textContent = `Làm lại ${wrongList.length} câu sai`;
            renderQuestionGrid();
            renderCurrentQuestion();
            updateStats();
            showToast(`Đã lọc ${wrongList.length} câu sai để bạn luyện lại!`);
        }

        function regenerateQuiz() {
            allQuestions = generateAll200();
            startQuiz(currentMode);
            showToast('Đã tạo lại bộ đề mới hoàn toàn!');
        }
    </script>
</body>
</html>
