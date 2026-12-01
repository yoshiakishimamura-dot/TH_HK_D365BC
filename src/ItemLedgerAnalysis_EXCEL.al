report 90009 "Export Daily Sales Raw Data"
{
    Caption = 'Export Daily Sales to Excel';
    ProcessingOnly = true; // ★ 画面を持たず、バックグラウンド処理とダウンロードのみ行う
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    dataset
    {
        // 今回は Query を直接回すため、ダミーとして Integer を1回だけ回します
        dataitem(ItemLedgerEntry; "Item Ledger Entry")
        {
            DataItemTableView = sorting("Entry No.") where("Entry No." = const(1));

            trigger OnAfterGetRecord()
            var
                RawDataQuery: Query "Daily Sales Raw Data Query";
                ExcelBuf: Record "Excel Buffer" temporary;
                TempDailySalesBuf: Record "Daily Sales Buffer" temporary;
                DimCache: Dictionary of [Text, Text[100]];
            begin
                // -------------------------------------------------------------
                // 1. クエリの実行と、一時テーブル（TempDailySalesBuf）への計算・格納
                // -------------------------------------------------------------
                RawDataQuery.SetFilter(Posting_Date, ReqPostingDateFilter);
                if ReqEntryTypeFilter <> '' then
                    RawDataQuery.SetFilter(Entry_Type, ReqEntryTypeFilter);

                RawDataQuery.Open();

                while RawDataQuery.Read() do begin
                    // 同じ Entry No. がすでに存在しない場合のみ処理を行う（重複エラーの回避）
                    if not TempDailySalesBuf.Get(RawDataQuery.Entry_No) then begin

                        TempDailySalesBuf.Init();
                        TempDailySalesBuf."Entry No." := RawDataQuery.Entry_No;
                        TempDailySalesBuf."External Document No." := RawDataQuery.External_Document_No;
                        TempDailySalesBuf."Document Line No." := RawDataQuery.Document_Line_No;
                        TempDailySalesBuf."Sales Invoice No." := RawDataQuery.Sales_Invoice_No;
                        TempDailySalesBuf."Sales Cr.Memo No." := RawDataQuery.Sales_CrMemo_No;
                        TempDailySalesBuf."Posting Date" := RawDataQuery.Posting_Date;
                        TempDailySalesBuf."Sales Shipment Posting Date" := RawDataQuery.Sales_Shipment_Posting_Date;
                        TempDailySalesBuf."Sales Cr.Memo Posting Date" := RawDataQuery.Sales_CrMemo_Posting_Date;
                        TempDailySalesBuf."Document Type" := RawDataQuery.Document_Type;
                        TempDailySalesBuf."Transaction Type" := RawDataQuery.Transaction_Type;

                        TempDailySalesBuf."Channel Code" := RawDataQuery.Global_Dimension_2_Code;
                        TempDailySalesBuf."Business Code" := RawDataQuery.KS_Business;
                        TempDailySalesBuf."Business Description" := GetDimDescCached('BRAND', RawDataQuery.KS_Business, DimCache);

                        // Brand
                        TempDailySalesBuf."Brand Code" := RawDataQuery.Global_Dimension_1_Code;
                        TempDailySalesBuf."Brand" := RawDataQuery.Brand;
                        TempDailySalesBuf."Brand Sub Code" := RawDataQuery.KS_Business + RawDataQuery.Brand;
                        TempDailySalesBuf."Brand Description" := GetDimDescCached('BRAND', TempDailySalesBuf."Brand Sub Code", DimCache);

                        // Line
                        TempDailySalesBuf."Line Code" := RawDataQuery.KS_Line;
                        TempDailySalesBuf."Line Sub Code" := RawDataQuery.KS_Business + RawDataQuery.Brand + RawDataQuery.Item_Category_Code + RawDataQuery.KS_Line;
                        TempDailySalesBuf."Line Description" := GetDimDescCached('BRAND', TempDailySalesBuf."Line Sub Code", DimCache);

                        // Sub Category
                        TempDailySalesBuf."Sub Category Code" := RawDataQuery.KS_Sub_Category;
                        TempDailySalesBuf."Sub Category Description" := GetDimDescCached('CATEGORY', TempDailySalesBuf."Sub Category Code", DimCache);

                        // Feature 1
                        TempDailySalesBuf."Feature 1 Code" := RawDataQuery.KS_Feature_1;
                        TempDailySalesBuf."Feature 1 Sub Code" := RawDataQuery.KS_Sub_Category + RawDataQuery.KS_Feature_1;
                        TempDailySalesBuf."Feature 1 Description" := GetDimDescCached('CATEGORY', TempDailySalesBuf."Feature 1 Sub Code", DimCache);

                        // Feature 2
                        TempDailySalesBuf."Feature 2 Code" := RawDataQuery.KS_Feature_2;
                        TempDailySalesBuf."Feature 2 Sub Code" := RawDataQuery.KS_Sub_Category + RawDataQuery.KS_Feature_1 + RawDataQuery.KS_Feature_2;
                        TempDailySalesBuf."Feature 2 Description" := GetDimDescCached('CATEGORY', TempDailySalesBuf."Feature 2 Sub Code", DimCache);

                        TempDailySalesBuf."Customer Code" := RawDataQuery.Source_No;
                        TempDailySalesBuf."Customer Description" := RawDataQuery.Customer_Name;
                        TempDailySalesBuf."Customer Posting Group" := RawDataQuery.Customer_Posting_Group;
                        TempDailySalesBuf."Consignment Sales Flag" := RawDataQuery.KS_Consignment_Sales;

                        TempDailySalesBuf."Item Code" := RawDataQuery.Item_No;
                        TempDailySalesBuf."Item Description" := RawDataQuery.Item_Description;
                        TempDailySalesBuf."Gen. Prod. Posting Group" := RawDataQuery.Gen_Prod_Posting_Group;
                        TempDailySalesBuf."Category" := RawDataQuery.Category;

                        TempDailySalesBuf."Location Code" := RawDataQuery.Location_Code;
                        TempDailySalesBuf."Location Description" := RawDataQuery.Location_Name;

                        TempDailySalesBuf."Entry Type" := RawDataQuery.Entry_Type;
                        TempDailySalesBuf."Quantity" := RawDataQuery.Quantity * -1;
                        TempDailySalesBuf."Invoiced Quantity" := RawDataQuery.Invoiced_Quantity * -1;

                        // -------------------------------------------------------------
                        // ★ Division の自動算出ロジック
                        // -------------------------------------------------------------
                        if TempDailySalesBuf."Customer Posting Group" = 'AR-TRAIN' then
                            TempDailySalesBuf."Division" := 'TRAINING'
                        else if TempDailySalesBuf."Channel Code" = 'EXPORT' then
                            TempDailySalesBuf."Division" := 'EXPORT'
                        else if TempDailySalesBuf."Channel Code" = 'DEPARTMENT(Cr.)' then
                            TempDailySalesBuf."Division" := 'CreditSale'
                        else if TempDailySalesBuf."Consignment Sales Flag" and (TempDailySalesBuf."Transaction Type" = 'SS') then
                            TempDailySalesBuf."Division" := 'ConsignmentSale'
                        else if TempDailySalesBuf."Consignment Sales Flag" and (TempDailySalesBuf."Transaction Type" = '') then
                            TempDailySalesBuf."Division" := 'ConsignmentShip'
                        else if TempDailySalesBuf."Document Type" in [TempDailySalesBuf."Document Type"::"Transfer Shipment", TempDailySalesBuf."Document Type"::"Transfer Receipt", TempDailySalesBuf."Document Type"::"Direct Transfer"] then
                            TempDailySalesBuf."Division" := 'ConsignmentShip'
                        else
                            TempDailySalesBuf."Division" := 'CreditSale';

                        // -------------------------------------------------------------
                        // ★ 金額計算ロジック
                        // -------------------------------------------------------------
                        TempDailySalesBuf."Retail Price" := RawDataQuery.Unit_Price;

                        if TempDailySalesBuf."Consign Return" = true then
                            TempDailySalesBuf."Cost Amount (Actual)" := RawDataQuery.Cost_Amount_Actual
                        else
                            TempDailySalesBuf."Cost Amount (Actual)" := RawDataQuery.Cost_Amount_Actual * -1;

                        TempDailySalesBuf."Net Amount (excl VAT)" := RawDataQuery.Sales_Amount_Actual;
                        TempDailySalesBuf."VAT Amount Nav" := RawDataQuery.KS_VAT_Amount;

                        TempDailySalesBuf."Gross Amount Consign (incl)" := RawDataQuery.KS_Daily_Sales_Amount;
                        TempDailySalesBuf."Net Amount Consign (incl)" := RawDataQuery.KS_Amount_to_Receive;
                        TempDailySalesBuf."Net Amount Consign (excl)" := RawDataQuery.KS_Net_Sales;

                        TempDailySalesBuf."Gross Amount Consign (excl)" := TempDailySalesBuf."Gross Amount Consign (incl)" - TempDailySalesBuf."VAT Amount Nav";
                        TempDailySalesBuf."Net Amount Credit (excl)" := RawDataQuery.Sales_Amount_Actual;

                        if TempDailySalesBuf.Division = 'CreditSale' then
                            TempDailySalesBuf."Gross Amount Credit (incl)" := RawDataQuery.KS_Retail_Sales_Amount * -1
                        else
                            TempDailySalesBuf."Gross Amount Credit (incl)" := RawDataQuery.KS_Retail_Sales_Amount;

                        if RawDataQuery.KS_Retail_Sales_Amount - RawDataQuery.Sales_Amount_Actual = 0 then
                            TempDailySalesBuf."Net Amount Credit (incl)" := TempDailySalesBuf."Gross Amount Credit (incl)"
                        else
                            TempDailySalesBuf."Net Amount Credit (incl)" := Round(RawDataQuery.Sales_Amount_Actual * 1.07, 0.01, '=');

                        if TempDailySalesBuf."Entry Type" = TempDailySalesBuf."Entry Type"::Sale then
                            TempDailySalesBuf."VAT Amount" := TempDailySalesBuf."Net Amount Credit (incl)" - TempDailySalesBuf."Net Amount Credit (excl)"
                        else
                            TempDailySalesBuf."VAT Amount" := TempDailySalesBuf."VAT Amount Nav";

                        if RawDataQuery.KS_Retail_Sales_Amount - RawDataQuery.Sales_Amount_Actual = 0 then
                            TempDailySalesBuf."Gross Amount Credit (excl)" := TempDailySalesBuf."Gross Amount Credit (incl)"
                        else
                            TempDailySalesBuf."Gross Amount Credit (excl)" := TempDailySalesBuf."Gross Amount Credit (incl)" - TempDailySalesBuf."VAT Amount";

                        if TempDailySalesBuf."Entry Type" = TempDailySalesBuf."Entry Type"::Sale then begin
                            TempDailySalesBuf."Net Amount (excl VAT)" := TempDailySalesBuf."Net Amount Credit (excl)";
                            TempDailySalesBuf."Net Amount (incl VAT)" := TempDailySalesBuf."Net Amount Credit (incl)";
                            if TempDailySalesBuf."Customer Posting Group" = 'AR-TRAIN' then begin
                                TempDailySalesBuf."Gross Amount (excl VAT)" := TempDailySalesBuf."Gross Amount (excl VAT)";
                                TempDailySalesBuf."Gross Amount (incl VAT)" := TempDailySalesBuf."Gross Amount (incl VAT)";
                            end else begin
                                TempDailySalesBuf."Gross Amount (excl VAT)" := TempDailySalesBuf."Gross Amount Credit (excl)";
                                TempDailySalesBuf."Gross Amount (incl VAT)" := TempDailySalesBuf."Gross Amount Credit (incl)";
                            end;
                        end else begin
                            TempDailySalesBuf."Net Amount (excl VAT)" := TempDailySalesBuf."Net Amount Consign (excl)";
                            TempDailySalesBuf."Net Amount (incl VAT)" := TempDailySalesBuf."Net Amount Consign (incl)";
                            TempDailySalesBuf."Gross Amount (excl VAT)" := TempDailySalesBuf."Gross Amount Consign (excl)";
                            TempDailySalesBuf."Gross Amount (incl VAT)" := TempDailySalesBuf."Gross Amount Consign (incl)";
                        end;

                        // 最終的に一時テーブルに保存
                        TempDailySalesBuf.Insert();
                    end;
                end;

                RawDataQuery.Close();

                // -------------------------------------------------------------
                // 2. Excelの初期化とヘッダー作成
                // -------------------------------------------------------------
                ExcelBuf.CreateNewBook('Daily Sales Data');
                ExcelBuf.NewRow();
                // ※主要な列を出力します。必要に応じて項目を追加・削除してください。
                ExcelBuf.AddColumn('Division', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('Entry No.', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('Posting Date', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('Document Type', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('External Document No.', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('Customer Code', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('Item Code', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('Brand Description', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('Quantity', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('Retail Price', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('Net Amount (excl VAT)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('Net Amount (incl VAT)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('Gross Amount (excl VAT)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('Gross Amount (incl VAT)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('VAT Amount', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);

                // -------------------------------------------------------------
                // 3. 一時テーブルをループしてExcelにデータを書き込む
                // -------------------------------------------------------------
                TempDailySalesBuf.Reset();
                TempDailySalesBuf.SetCurrentKey("Division", "Entry No."); // ソート順序
                if TempDailySalesBuf.FindSet() then begin
                    repeat
                        ExcelBuf.NewRow();
                        ExcelBuf.AddColumn(TempDailySalesBuf.Division, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn(TempDailySalesBuf."Entry No.", false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(TempDailySalesBuf."Posting Date", false, '', false, false, false, '', ExcelBuf."Cell Type"::Date);
                        ExcelBuf.AddColumn(Format(TempDailySalesBuf."Document Type"), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn(TempDailySalesBuf."External Document No.", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn(TempDailySalesBuf."Customer Code", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn(TempDailySalesBuf."Item Code", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn(TempDailySalesBuf."Brand Description", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn(TempDailySalesBuf.Quantity, false, '', false, false, false, '#,##0.00', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(TempDailySalesBuf."Retail Price", false, '', false, false, false, '#,##0.00', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(TempDailySalesBuf."Net Amount (excl VAT)", false, '', false, false, false, '#,##0.00', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(TempDailySalesBuf."Net Amount (incl VAT)", false, '', false, false, false, '#,##0.00', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(TempDailySalesBuf."Gross Amount (excl VAT)", false, '', false, false, false, '#,##0.00', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(TempDailySalesBuf."Gross Amount (incl VAT)", false, '', false, false, false, '#,##0.00', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(TempDailySalesBuf."VAT Amount", false, '', false, false, false, '#,##0.00', ExcelBuf."Cell Type"::Number);
                    until TempDailySalesBuf.Next() = 0;
                end;

                // -------------------------------------------------------------
                // 4. Excelファイルの生成とダウンロードの実行
                // -------------------------------------------------------------
                ExcelBuf.WriteSheet('Sales Data', CompanyName, UserId);
                ExcelBuf.CloseBook();
                ExcelBuf.OpenExcel(); // ブラウザ上でダウンロードされます
            end;
        }
    }

    requestpage
    {
        SaveValues = true;
        layout
        {
            area(content)
            {
                group(Filters)
                {
                    Caption = 'Filters';
                    field(PostingDateFilter; ReqPostingDateFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Posting Date Filter (e.g. 010126..310126)';
                    }
                    field(EntryTypeFilter; ReqEntryTypeFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Entry Type Filter (e.g. Sale|Transfer)';
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            // 画面を開いた時の初期値をセット（前回のFilterPageBuilderと同じ挙動）
            if ReqPostingDateFilter = '' then
                ReqPostingDateFilter := StrSubstNo('%1..%2', CalcDate('<-CM>', WorkDate()), CalcDate('<CM>', WorkDate()));

            if ReqEntryTypeFilter = '' then
                ReqEntryTypeFilter := 'Sale|Transfer';
        end;
    }

    var
        ReqPostingDateFilter: Text;
        ReqEntryTypeFilter: Text;

    // -------------------------------------------------------------
    // ローカルプロシージャ（ディメンション名取得キャッシュ）
    // -------------------------------------------------------------
    local procedure GetDimDescCached(DimCode: Code[20]; DimValCode: Code[60]; var Cache: Dictionary of [Text, Text[100]]): Text[100]
    var
        DimVal: Record "Dimension Value";
        CacheKey: Text;
        NameText: Text[100];
        TargetCode: Code[20];
    begin
        if (DimCode = '') or (DimValCode = '') then
            exit('');

        CacheKey := DimCode + '|' + DimValCode;

        if Cache.Get(CacheKey, NameText) then
            exit(NameText);

        TargetCode := CopyStr(DimValCode, 1, MaxStrLen(TargetCode));

        DimVal.SetRange("Dimension Code", DimCode);
        DimVal.SetRange(Code, TargetCode);
        if DimVal.FindFirst() then begin
            Cache.Add(CacheKey, DimVal.Name);
            exit(DimVal.Name);
        end;

        Cache.Add(CacheKey, '');
        exit('');
    end;
}