<!DOCTYPE html>
<html lang="zh-Hant">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>檢驗數位化+1 工作坊報名表</title>
    <!-- 載入 Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- 設定 Tailwind 配置，使用 Inter 字體並定義客製顏色 -->
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['Inter', 'Noto Sans TC', 'sans-serif'],
                    },
                    colors: {
                        'soft-blue-bg': '#F0F8FF', // 淺藍色背景 (Alice Blue)
                        'primary-teal': '#00838F', // 主要強調色 (深青色/文清主色)
                        'secondary-light': '#E0F7FA', // 輔助淺色
                        'text-dark': '#374151', // 深灰文字
                        'loading-spinner': '#00838F', // 載入動畫顏色
                    },
                }
            }
        }
    </script>
    <style>
        /* 文清風按鈕：簡約、柔和 */
        .wenqing-button {
            transition: all 0.2s ease;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05); /* 微妙的陰影 */
        }
        .wenqing-button:hover {
            opacity: 0.9;
            transform: translateY(-1px);
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        .wenqing-button:active {
            transform: translateY(0);
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
        }
        /* 載入動畫樣式 */
        .loader {
            border: 4px solid #f3f3f3;
            border-top: 4px solid var(--loading-spinner);
            border-radius: 50%;
            width: 16px;
            height: 16px;
            animation: spin 1s linear infinite;
        }
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
    </style>
</head>
<!-- 背景設定為極淺的淺藍色 -->
<body class="bg-soft-blue-bg min-h-screen text-text-dark flex flex-col justify-center items-center p-4">

    <!-- 主要內容容器 - 採用白色卡片、圓角與柔和陰影 -->
    <div class="w-full max-w-4xl mx-auto my-8 bg-white rounded-xl shadow-xl overflow-hidden">
        
        <!-- 標題區塊 - 簡潔、清晰 -->
        <header class="p-6 md:p-10 text-center bg-primary-teal rounded-t-xl">
            <h1 class="text-3xl md:text-5xl font-extrabold text-white tracking-wide leading-snug">
                檢驗數位化+1
            </h1>
            <h2 class="text-lg md:text-xl font-medium text-secondary-light mt-1">
                動手玩M365 Power platform工作坊
            </h2>
            <p class="text-sm md:text-base text-white/90 mt-2 italic">
                體驗 M365 Power Platform，提升檢驗流程數位化與自動化能力
            </p>
        </header>

        <!-- 內容與表單區塊 (左右分欄 - 適用於桌面) -->
        <div class="flex flex-col lg:flex-row p-6 md:p-10 gap-8">

            <!-- 活動資訊區塊 (左側) - 清新簡潔的卡片風格 -->
            <section class="lg:w-1/2 p-6 bg-secondary-light rounded-lg border border-primary-teal/20">
                <h3 class="text-xl font-bold mb-4 text-primary-teal border-b border-primary-teal/50 pb-1">活動資訊</h3>
                <div class="space-y-4 text-sm md:text-base">
                    <p>
                        <span class="font-bold text-text-dark">目的：</span>
                        本課程旨在協助醫檢師熟悉 Microsoft 365 Power Platform 的應用，透過實作體驗Forms、Power Apps 與 Power Automate，學習如何將檢驗流程數位化並自動化，提升工作效率與資料整合能力，減少人工錯誤，並促進檢驗資訊透明化與決策支持，讓學員能在日常檢驗工作中靈活運用數位工具，打造更智慧的檢驗環境。
                    </p>
                    <div class="space-y-2 font-medium text-base text-text-dark bg-white p-3 rounded-md border border-gray-200">
                        <div><span class="text-primary-teal mr-2">📅</span>日期：2025 年 12 月 24 日 (三)</div>
                        <div><span class="text-primary-teal mr-2">🕒</span>時間：14:00 - 17:00 (共 3 小時)</div>
                        <div><span class="text-primary-teal mr-2">📍</span>地點：第五醫療大樓554會議室</div>
                    </div>
                    <!-- 注意事項區塊：標題改為紅字粗體，邊框和背景也改為紅色系以強調警示 -->
                    <div class="p-3 bg-red-50 rounded-md border-l-4 border-red-700">
                        <h4 class="font-bold text-base mb-1 text-red-700">注意事項</h4>
                        <ul class="list-disc list-inside ml-2 space-y-1 text-sm">
                            <li>需自備電腦</li>
                            <li>每組報名人數 上限 2 位（含組長）</li>
                        </ul>
                    </div>
                </div>
            </section>

            <!-- 報名表單區塊 (右側) - 乾淨的白色底色 -->
            <section class="lg:w-1/2 p-6 bg-white rounded-lg shadow-inner">
                <h3 class="text-xl font-bold mb-4 text-primary-teal border-b border-gray-300 pb-1">線上報名</h3>
                <form id="registrationForm" class="space-y-5">
                    <!-- 姓名 (name 屬性用於傳遞資料到 Apps Script) -->
                    <div>
                        <label for="name" class="block text-sm font-medium text-text-dark">
                            姓名 <span class="text-primary-teal">* 必填</span>
                        </label>
                        <input type="text" id="name" name="name" required
                               class="mt-1 block w-full px-4 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-primary-teal focus:border-primary-teal transition duration-150 ease-in-out">
                    </div>

                    <!-- 組別 (name 屬性用於傳遞資料到 Apps Script) -->
                    <div>
                        <label for="group" class="block text-sm font-medium text-text-dark">
                            組別 <span class="text-primary-teal">* 必填</span>
                        </label>
                        <select id="group" name="group" required
                                class="mt-1 block w-full px-4 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-primary-teal focus:border-primary-teal appearance-none bg-white transition duration-150 ease-in-out">
                            <option value="">-- 請選擇您的組別 --</option>
                            <option value="細菌組">細菌組</option>
                            <option value="血液組">血液組</option>
                            <option value="血庫組">血庫組</option>
                            <option value="鏡檢組">鏡檢組</option>
                            <option value="生化免疫組">生化免疫組</option>
                            <option value="特殊檢驗組">特殊檢驗組</option>
                            <option value="臨床服務組">臨床服務組</option>
                        </select>
                    </div>

                    <!-- 職稱 (name 屬性用於傳遞資料到 Apps Script) -->
                    <div>
                        <label for="title" class="block text-sm font-medium text-text-dark">
                            職稱 <span class="text-primary-teal">* 必填</span>
                        </label>
                        <select id="title" name="title" required
                                class="mt-1 block w-full px-4 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-primary-teal focus:border-primary-teal appearance-none bg-white transition duration-150 ease-in-out">
                            <option value="">-- 請選擇您的職稱 --</option>
                            <option value="組長">組長</option>
                            <option value="醫檢師">醫檢師</option>
                        </select>
                    </div>
                    
                    <!-- 提交按鈕 -->
                    <button type="submit" id="submitButton"
                            class="wenqing-button w-full flex justify-center items-center py-3 px-4 border border-transparent rounded-md text-lg font-bold text-white uppercase bg-primary-teal hover:bg-primary-teal/90 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-primary-teal mt-6 disabled:opacity-50 disabled:cursor-not-allowed">
                        <span id="buttonText">確認報名</span>
                        <div id="loadingSpinner" class="loader ml-3 hidden"></div>
                    </button>
                    
                    <!-- 模擬訊息框 -->
                    <div id="messageBox" class="hidden p-3 rounded-md text-center font-medium mt-4 border" role="alert"></div>

                </form>
            </section>
        </div>
        
        <!-- 頁尾區塊 - 簡潔的淺灰色背景 -->
        <footer class="p-4 md:p-6 text-center bg-gray-50 rounded-b-xl border-t border-gray-200 text-sm">
            <p class="text-gray-600">
                主辦單位：臨床病理部 品保教學
                <span class="mx-2 hidden sm:inline">|</span>
                <br class="sm:hidden">
                聯絡人：林家榛 (分機53681)
            </p>
            <p class="text-xs text-primary-teal mt-1 italic">
                *本報名資料僅供本次工作坊聯繫及統計使用。
            </p>
        </footer>
    </div>
    
    <script>
        // *** 替換後的 Apps Script 部署網址 ***
        const APPS_SCRIPT_URL = "https://script.google.com/macros/s/AKfycbwX0xGqGyJBLMgEVPyE3fYJlyDdBg2_VTgzxPQFi52PhHC_XAvTtx9-VH2vdv_ARoPXlQ/exec"; 
        // **********************************
        
        const form = document.getElementById('registrationForm');
        const messageBox = document.getElementById('messageBox');
        const submitButton = document.getElementById('submitButton');
        const buttonText = document.getElementById('buttonText');
        const loadingSpinner = document.getElementById('loadingSpinner');

        // Helper function to show/hide loading state
        function setLoading(isLoading) {
            submitButton.disabled = isLoading;
            buttonText.textContent = isLoading ? '傳送中...' : '確認報名';
            loadingSpinner.classList.toggle('hidden', !isLoading);
        }

        // Helper function to display messages
        function showMessage(type, message) {
            messageBox.textContent = message;
            messageBox.classList.remove('hidden', 'border-green-500', 'bg-green-50', 'text-green-700', 'border-red-500', 'bg-red-50', 'text-red-700');
            
            if (type === 'success') {
                messageBox.classList.add('border-green-500', 'bg-green-50', 'text-green-700', 'block');
            } else {
                messageBox.classList.add('border-red-500', 'bg-red-50', 'text-red-700', 'block');
            }
            
            // 訊息框顯示後，5秒後自動隱藏
            setTimeout(() => {
                messageBox.classList.add('hidden');
            }, 5000);
        }

        form.addEventListener('submit', async function(event) {
            event.preventDefault(); // 阻止表單預設提交行為

            // 基本的客戶端驗證 (雖然有 required 屬性，但這是後備檢查)
            if (!form.name.value || form.group.value === "" || form.title.value === "") {
                showMessage('error', '❌ 請填寫所有必填欄位 (姓名、組別與職稱)。');
                return;
            }
            
            if (APPS_SCRIPT_URL.includes("YOUR_APPS_SCRIPT_DEPLOYMENT_URL_HERE")) {
                showMessage('error', '⚠️ 錯誤：Apps Script 部署網址尚未設定。請確認 Apps Script 已部署並將正確網址填入程式碼中！');
                return;
            }

            setLoading(true);
            
            try {
                // 準備要傳送的表單資料 (FormData 自動處理 URL 編碼)
                const formData = new FormData(form);
                
                // 使用 fetch 進行非同步 POST 提交
                const response = await fetch(APPS_SCRIPT_URL, {
                    method: 'POST',
                    body: formData, // 直接傳送 FormData
                });

                // 嘗試解析 JSON 響應
                const result = await response.json();
                
                if (result.status === 'success') {
                    const successMessage = `✅ 報名成功！感謝 ${form.name.value} (${form.group.value} / ${form.title.value})。`;
                    showMessage('success', successMessage);
                    form.reset(); // 清空表單
                } else {
                    // 顯示伺服器回傳的錯誤訊息
                    showMessage('error', `❌ 報名失敗 (伺服器錯誤)：${result.message}`);
                }
                
            } catch (error) {
                // 顯示網路或解析錯誤
                showMessage('error', `❌ 報名失敗 (網路或連線錯誤)：${error.message}`);
                console.error('Submission Error:', error);
            } finally {
                setLoading(false);
            }
        });
    </script>
</body>
</html>
