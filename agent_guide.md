# ASAIL 2026 Paper Rules

以下規則依 2026-04-17 查核的 ASAIL 2026 官方規範整理：
<https://sites.google.com/view/asail/call-for-papers>

## 撰稿格式規則
- 正式投稿版只能用英文稿：`paper_ASAIL/en/main_en.tex`
- 投稿格式必須使用 CEUR-WS `ceurart`(single-column)，我放在 `paper_ASAIL/shared/ceurart-primary`，請詳細閱讀並參照裡面的格式
- 論文須寫到最少 10 頁，如果內容需要，最多可以11~12頁，且「不含 bibliography / references」(主席回覆我的email寫的)
- appendix 不算 proceedings，不可放關鍵內容
- 提交檔案必須是 PDF
- 內容至少要交代 methods、experimental results、limitations、priorities for further research
- 這是 ASAIL workshop proceedings，不是 ICAIL 2026 main conference proceedings
- 正式稿保留 CEUR copyright
- 論文被接受後需要在 ASAIL workshop of ICAIL 2026 發表，可實體或線上，地點在 Singapore Management University，2026/6/12舉辦
- 不得自行修改 margins、字級、行距、段距，或用 `\vspace` 擠版面

## 撰稿硬規則
- 不得編造任何實驗、表格、指標、比較結果
- 不得把尚未執行的想法寫成既有方法
- 每個數字都要能追溯到腳本、log、metrics 或整理表
- limitations 必須誠實寫，不可省略
- future work 只寫合理且與目前系統直接相關的後續方向
- 不得為了壓頁數刪除 method、setup、results、limitations、analysis 等核心內容

## 中英文稿分工
- `paper_ASAIL/en/` 是正式投稿模板，維持 CEUR-WS `ceurart`(single-column) 版面
- `paper_ASAIL/zh/` 是內部整理與對照稿，不作為正式投稿 PDF，但也盡量符合 CEUR-WS `ceurart`(single-column) 版面
- 中文稿整理完後，再轉寫成英文稿
- 中譯英時不得新增 repo 內無法支持的主張

## 寫作順序
1. 先確認任務、資料、run 與最終實驗版本
2. 先寫 Method 與 Experimental Setup
3. 再寫 Results and Analysis
4. 最後寫 Introduction、Abstract、Conclusion
5. 收尾時檢查頁數、格式、references
6. 修改完後請更新所有的說明文字、README

## 編譯規則
- 英文 PDF：執行 `paper_ASAIL/build_en.sh`
- 中文 PDF：執行 `paper_ASAIL/build_zh.sh`
- 所有編譯輸出都放在 `paper_ASAIL/build/`
- VS Code 不啟用存檔自動編譯
- 只使用手動腳本編譯
