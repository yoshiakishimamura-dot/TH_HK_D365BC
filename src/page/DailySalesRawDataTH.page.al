page 90007 "Daily Sales Raw Data Page"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Daily Sales Raw Data Analysis';
    SourceTable = "Daily Sales Buffer";
    SourceTableTemporary = true;
    // ★ ページの初期ソート順を指定
    SourceTableView = sorting("Division", "Entry No.") order(ascending);
    Editable = false;
    AnalysisModeEnabled = true;
    // ★ 追加: ページ実行時に自動的に必要なオブジェクトの参照権限を付与
    InherentPermissions = X;
    Permissions = tabledata "Daily Sales Buffer" = rimd,
                  tabledata "Item Ledger Entry" = r;
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Division; Rec."Division") { ApplicationArea = All; Caption = 'Division'; }
                field(Entry_No; Rec."Entry No.") { ApplicationArea = All; Caption = 'Entry No.'; }
                field(External_Document_No; Rec."External Document No.") { ApplicationArea = All; Caption = 'External Document No.'; }
                field("Document Line No."; Rec."Document Line No.") { ApplicationArea = All; Caption = 'Document Line no.'; }

                field(SalesInvoiceHeaderInvoiceNo; Rec."Sales Invoice No.") { ApplicationArea = All; Caption = 'Sales Shipment Header Invoice No.'; }
                field(SalesCrMemoHeaderInvoiceNo; Rec."Sales Cr.Memo No.") { ApplicationArea = All; Caption = 'Sales Cr.Memo Header Invoice No.'; }
                field(Posting_Date; Rec."Posting Date") { ApplicationArea = All; Caption = 'Posting Date'; }
                field(SalesShipmentHeaderPostingDate; Rec."Sales Shipment Posting Date") { ApplicationArea = All; Caption = 'Sales Shipment Header  Posting Date'; }
                field(SalesCrMemoHeaderPostingDate; Rec."Sales Cr.Memo Posting Date") { ApplicationArea = All; Caption = 'Sales Cr.Memo Header Posting Date'; }
                field(Document_Type; Rec."Document Type") { ApplicationArea = All; Caption = 'Document Type'; }
                field(Transaction_Type; Rec."Transaction Type") { ApplicationArea = All; Caption = 'Transaction Type'; }

                // ディメンション・属性
                field(Channel_Code; Rec."Channel Code") { ApplicationArea = All; Caption = 'Channel Code'; }
                field(Business_Code; Rec."Business Code") { ApplicationArea = All; Caption = 'Business'; }
                field(Business_Description; Rec."Business Description") { ApplicationArea = All; Caption = 'Business Description'; }

                field("Brand Code"; Rec."Brand Code") { ApplicationArea = All; Caption = 'Brand Code'; }
                field("Brand"; Rec."Brand") { ApplicationArea = All; Caption = 'Brand'; }
                //                field(Brand_Sub_Code; Rec."Brand Sub Code") { ApplicationArea = All; Caption = 'Brand (sub)'; }
                field(Brand_Description; Rec."Brand Description") { ApplicationArea = All; Caption = 'Brand Description'; }

                field(Line_Code; Rec."Line Code") { ApplicationArea = All; Caption = 'Line'; }
                //                field(Line_Sub_Code; Rec."Line Sub Code") { ApplicationArea = All; Caption = 'Line (sub)'; }
                field(Line_Description; Rec."Line Description") { ApplicationArea = All; Caption = 'Line Description'; }

                field(Sub_Category_Code; Rec."Sub Category Code") { ApplicationArea = All; Caption = 'Sub Category'; }
                field(Sub_Category_Description; Rec."Sub Category Description") { ApplicationArea = All; Caption = 'Sub Category Description'; }

                field(Feature_1_Code; Rec."Feature 1 Code") { ApplicationArea = All; Caption = 'Feature 1'; }
                //               field(Feature_1_Sub_Code; Rec."Feature 1 Sub Code") { ApplicationArea = All; Caption = 'Feature 1 (sub)'; }
                field(Feature_1_Description; Rec."Feature 1 Description") { ApplicationArea = All; Caption = 'Feature 1 Description'; }

                field(Feature_2_Code; Rec."Feature 2 Code") { ApplicationArea = All; Caption = 'Feature 2'; }
                //                field(Feature_2_Sub_Code; Rec."Feature 2 Sub Code") { ApplicationArea = All; Caption = 'Feature 2 (sub)'; }
                field(Feature_2_Description; Rec."Feature 2 Description") { ApplicationArea = All; Caption = 'Feature 2 Description'; }

                // 顧客情報
                field(Customer_Code; Rec."Customer Code") { ApplicationArea = All; Caption = 'Customer Code'; }
                field(Customer_Name; Rec."Customer Description") { ApplicationArea = All; Caption = 'Customer Description'; }
                field(Customer_Posting_Group; Rec."Customer Posting Group") { ApplicationArea = All; Caption = 'Customer Posting Group'; }
                field(Consignment_Sales_Flag; Rec."Consignment Sales Flag") { ApplicationArea = All; Caption = 'Consignment Sales Flag'; }

                // 品目情報
                field(Item_Code; Rec."Item Code") { ApplicationArea = All; Caption = 'Item Code'; }
                field(Item_Description; Rec."Item Description") { ApplicationArea = All; Caption = 'Item Description'; }
                field(Gen_Prod_Posting_Group; Rec."Gen. Prod. Posting Group") { ApplicationArea = All; Caption = 'Gen. Prod. Posting Group'; }
                field(Item_Category_Code; Rec."Category") { ApplicationArea = All; Caption = 'Category'; }

                // 保管場所情報
                field(Location_Code; Rec."Location Code") { ApplicationArea = All; Caption = 'Location Code'; }
                field(Location_Name; Rec."Location Description") { ApplicationArea = All; Caption = 'Location Description'; }

                field(Retail_Price; Rec."Retail Price") { ApplicationArea = All; Caption = 'Retail Price'; }
                field(Consign_Return; Rec."Consign Return") { ApplicationArea = All; Caption = 'Consign Return'; }

                // 数量
                field(Entry_Type; Rec."Entry Type") { ApplicationArea = All; Caption = 'Entry Type'; }
                field(Quantity; Rec."Quantity") { ApplicationArea = All; Caption = 'Quantity'; }
                field(Invoiced_Quantity; Rec."Invoiced Quantity") { ApplicationArea = All; Caption = 'Invoiced Quantity'; }

                // 金額・VAT 15 項目
                field(VAT_Amount; Rec."VAT Amount") { ApplicationArea = All; Caption = 'VAT Amount'; }
                field(Gross_Amount_incl_VAT; Rec."Gross Amount (incl VAT)") { ApplicationArea = All; Caption = 'Gross Amount(incl VAT)'; }
                field(Gross_Amount_excl_VAT; Rec."Gross Amount (excl VAT)") { ApplicationArea = All; Caption = 'Gross Amount(excl VAT)'; }
                field(Net_Amount_incl_VAT; Rec."Net Amount (incl VAT)") { ApplicationArea = All; Caption = 'Net Amount(incl VAT)'; }
                field(Net_Amount_excl_VAT; Rec."Net Amount (excl VAT)") { ApplicationArea = All; Caption = 'Net Amount(excl VAT)'; }
                field(Cost_Amount_Actual; Rec."Cost Amount (Actual)") { ApplicationArea = All; Caption = 'Cost Amount (Actual)'; }
                field(VAT_Amount_Nav; Rec."VAT Amount Nav") { ApplicationArea = All; Caption = 'VAT Amount_Nav'; }

                field(Gross_Amount_incl_VAT_Consignment; Rec."Gross Amount Consign (incl)") { ApplicationArea = All; Caption = 'Gross Amount(incl VAT)_Consignment'; }
                field(Gross_Amount_excl_VAT_Consignment; Rec."Gross Amount Consign (excl)") { ApplicationArea = All; Caption = 'Gross Amount(excl VAT)_Consignment'; }
                field(Net_Amount_incl_VAT_Consignment; Rec."Net Amount Consign (incl)") { ApplicationArea = All; Caption = 'Net Amount(incl VAT)_Consignment'; }
                field(Net_Amount_excl_VAT_Consignment; Rec."Net Amount Consign (excl)") { ApplicationArea = All; Caption = 'Net Amount(excl VAT)_Consignment'; }

                field(Gross_Amount_incl_VAT_Creadit; Rec."Gross Amount Credit (incl)") { ApplicationArea = All; Caption = 'Gross Amount(incl VAT)_Creadit'; }
                field(Gross_Amount_excl_VAT_Creadit; Rec."Gross Amount Credit (excl)") { ApplicationArea = All; Caption = 'Gross Amount(excl VAT)_Creadit'; }
                field(Net_Amount_incl_VAT_Creadit; Rec."Net Amount Credit (incl)") { ApplicationArea = All; Caption = 'Net Amount(incl VAT)_Creadit'; }
                field(Net_Amount_excl_VAT_Creadit; Rec."Net Amount Credit (excl)") { ApplicationArea = All; Caption = 'Net Amount(excl VAT)_Creadit'; }
            }
        }
    }

    trigger OnOpenPage()
    var
        RawDataQuery: Query "Daily Sales Raw Data Query";
        DimCache: Dictionary of [Text, Text[100]];
        FilterPage: FilterPageBuilder;
        DummyItemLedgerEntry: Record "Item Ledger Entry";
        PostingDateFilter: Text;
        EntryTypeFilter: Text;
    begin
        // バッファを念のため初期化
        Rec.Reset();
        Rec.DeleteAll();

        // -------------------------------------------------------------
        // 1. ポップアップ（日付・Entry Type入力ダイアログ）の構築と表示
        // -------------------------------------------------------------
        FilterPage.AddTable('Item Ledger Entry', Database::"Item Ledger Entry");
        FilterPage.AddField('Item Ledger Entry', DummyItemLedgerEntry."Posting Date");
        FilterPage.AddField('Item Ledger Entry', DummyItemLedgerEntry."Entry Type");

        // 初期値設定
        DummyItemLedgerEntry.SetFilter("Posting Date", '%1..%2', CalcDate('<-CM>', WorkDate()), CalcDate('<CM>', WorkDate()));
        DummyItemLedgerEntry.SetFilter("Entry Type", '%1|%2', DummyItemLedgerEntry."Entry Type"::Sale, DummyItemLedgerEntry."Entry Type"::Transfer);

        FilterPage.SetView('Item Ledger Entry', DummyItemLedgerEntry.GetView());

        if not FilterPage.RunModal() then
            Error('データの読み込みがキャンセルされました。');

        DummyItemLedgerEntry.SetView(FilterPage.GetView('Item Ledger Entry'));
        PostingDateFilter := DummyItemLedgerEntry.GetFilter("Posting Date");
        EntryTypeFilter := DummyItemLedgerEntry.GetFilter("Entry Type");

        if PostingDateFilter = '' then
            Error('日付範囲（Posting Date）を指定してください。');

        // -------------------------------------------------------------
        // 2. 入力されたフィルターを Query に適用して一括実行
        // -------------------------------------------------------------
        RawDataQuery.SetFilter(Posting_Date, PostingDateFilter);

        if EntryTypeFilter <> '' then
            RawDataQuery.SetFilter(Entry_Type, EntryTypeFilter);

        RawDataQuery.Open();

        while RawDataQuery.Read() do begin
            // ★ 修正：同じ Entry No. がすでに一時テーブルに存在しない場合のみ処理を行う（重複エラーの回避）
            if not Rec.Get(RawDataQuery.Entry_No) then begin

                Rec.Init();
                Rec."Entry No." := RawDataQuery.Entry_No;
                Rec."External Document No." := RawDataQuery.External_Document_No;
                Rec."Document Line No." := RawDataQuery.Document_Line_No;
                Rec."Sales Invoice No." := RawDataQuery.Sales_Invoice_No;
                Rec."Sales Cr.Memo No." := RawDataQuery.Sales_CrMemo_No;
                Rec."Posting Date" := RawDataQuery.Posting_Date;
                Rec."Sales Shipment Posting Date" := RawDataQuery.Sales_Shipment_Posting_Date;
                Rec."Sales Cr.Memo Posting Date" := RawDataQuery.Sales_CrMemo_Posting_Date;
                Rec."Document Type" := RawDataQuery.Document_Type;
                Rec."Transaction Type" := RawDataQuery.Transaction_Type;

                Rec."Channel Code" := RawDataQuery.Global_Dimension_2_Code;
                Rec."Business Code" := RawDataQuery.KS_Business;
                Rec."Business Description" := GetDimDescCached('BRAND', RawDataQuery.KS_Business, DimCache);

                // Brand
                Rec."Brand Code" := RawDataQuery.Global_Dimension_1_Code;
                Rec."Brand" := RawDataQuery.Brand;
                Rec."Brand Sub Code" := RawDataQuery.KS_Business + RawDataQuery.Brand;
                Rec."Brand Description" := GetDimDescCached('BRAND', Rec."Brand Sub Code", DimCache);

                // Line
                Rec."Line Code" := RawDataQuery.KS_Line;
                Rec."Line Sub Code" := RawDataQuery.KS_Business + RawDataQuery.Brand + RawDataQuery.Item_Category_Code + RawDataQuery.KS_Line;
                Rec."Line Description" := GetDimDescCached('BRAND', Rec."Line Sub Code", DimCache);

                // Sub Category
                Rec."Sub Category Code" := RawDataQuery.KS_Sub_Category;
                Rec."Sub Category Description" := GetDimDescCached('CATEGORY', Rec."Sub Category Code", DimCache);

                // Feature 1
                Rec."Feature 1 Code" := RawDataQuery.KS_Feature_1;
                Rec."Feature 1 Sub Code" := RawDataQuery.KS_Sub_Category + RawDataQuery.KS_Feature_1;
                Rec."Feature 1 Description" := GetDimDescCached('CATEGORY', Rec."Feature 1 Sub Code", DimCache);

                // Feature 2
                Rec."Feature 2 Code" := RawDataQuery.KS_Feature_2;
                Rec."Feature 2 Sub Code" := RawDataQuery.KS_Sub_Category + RawDataQuery.KS_Feature_1 + RawDataQuery.KS_Feature_2;
                Rec."Feature 2 Description" := GetDimDescCached('CATEGORY', Rec."Feature 2 Sub Code", DimCache);

                Rec."Customer Code" := RawDataQuery.Source_No;
                Rec."Customer Description" := RawDataQuery.Customer_Name;
                Rec."Customer Posting Group" := RawDataQuery.Customer_Posting_Group;
                Rec."Consignment Sales Flag" := RawDataQuery.KS_Consignment_Sales;

                Rec."Item Code" := RawDataQuery.Item_No;
                Rec."Item Description" := RawDataQuery.Item_Description;
                Rec."Gen. Prod. Posting Group" := RawDataQuery.Gen_Prod_Posting_Group;
                Rec."Category" := RawDataQuery.Category;

                Rec."Location Code" := RawDataQuery.Location_Code;
                Rec."Location Description" := RawDataQuery.Location_Name;

                Rec."Entry Type" := RawDataQuery.Entry_Type;
                Rec."Quantity" := RawDataQuery.Quantity * -1;
                Rec."Invoiced Quantity" := RawDataQuery.Invoiced_Quantity * -1;


                // -------------------------------------------------------------
                // ★ Division の自動算出ロジック（Excelの数式をALに移植）
                // -------------------------------------------------------------
                if Rec."Customer Posting Group" = 'AR-TRAIN' then
                    Rec."Division" := 'TRAINING'
                else if Rec."Channel Code" = 'EXPORT' then
                    Rec."Division" := 'EXPORT'
                else if Rec."Channel Code" = 'DEPARTMENT(Cr.)' then
                    Rec."Division" := 'CreditSale'
                else if Rec."Consignment Sales Flag" and (Rec."Transaction Type" = 'SS') then
                    Rec."Division" := 'ConsignmentSale'
                else if Rec."Consignment Sales Flag" and (Rec."Transaction Type" = '') then
                    Rec."Division" := 'ConsignmentShip'

                // ★ 修正：Transfer Shipment, Transfer Receipt, Direct Transfer を全て ConsignmentShip にする
                else if Rec."Document Type" in [Rec."Document Type"::"Transfer Shipment", Rec."Document Type"::"Transfer Receipt", Rec."Document Type"::"Direct Transfer"] then
                    Rec."Division" := 'ConsignmentShip'

                else
                    Rec."Division" := 'CreditSale';


                // 単価・金額計算
                //if RawDataQuery.Quantity <> 0 then
                //    Rec."Retail Price" := Abs(RawDataQuery.Sales_Amount_Actual / RawDataQuery.Quantity)
                //else
                //    Rec."Retail Price" := 0;
                //                Rec."Gross Amount Credit (incl)" := Rec."Gross Amount (incl VAT)";
                //                Rec."Gross Amount Credit (excl)" := Rec."Gross Amount (excl VAT)";
                //                Rec."Net Amount Credit (incl)" := Rec."Net Amount (incl VAT)";
                //                Rec."Net Amount Credit (excl)" := Rec."Net Amount (excl VAT)";
                //                Rec."Gross Amount (excl VAT)" := Rec."Net Amount (excl VAT)";

                //                Rec."Gross Amount (incl VAT)" := Rec."Net Amount (incl VAT)";
                //                Rec."Gross Amount Consign (incl)" := Rec."Gross Amount (incl VAT)";
                //                Rec."Gross Amount Consign (excl)" := Rec."Gross Amount (excl VAT)";
                //                Rec."Net Amount Consign (incl)" := Rec."Net Amount (incl VAT)";
                //                Rec."Net Amount Consign (excl)" := Rec."Net Amount (excl VAT)";
                //                Rec."Gross Amount Credit (incl)" := Rec."Gross Amount (incl VAT)";
                // 消費税 7% 計算
                //                Rec."Net Amount (incl VAT)" := Round(RawDataQuery.Sales_Amount_Actual * 1.07, 0.01, '=');
                Rec."Retail Price" := RawDataQuery.Unit_Price;

                if Rec."Consign Return" = true then
                    Rec."Cost Amount (Actual)" := RawDataQuery.Cost_Amount_Actual
                ELSE
                    Rec."Cost Amount (Actual)" := RawDataQuery.Cost_Amount_Actual * -1;

                Rec."Net Amount (excl VAT)" := RawDataQuery.Sales_Amount_Actual;
                Rec."VAT Amount Nav" := RawDataQuery.KS_VAT_Amount;

                Rec."Gross Amount Consign (incl)" := RawDataQuery.KS_Daily_Sales_Amount;
                Rec."Net Amount Consign (incl)" := RawDataQuery.KS_Amount_to_Receive;
                Rec."Net Amount Consign (excl)" := RawDataQuery.KS_Net_Sales;

                Rec."Gross Amount Consign (excl)" := Rec."Gross Amount Consign (incl)" - rec."VAT Amount Nav";


                Rec."Net Amount Credit (excl)" := RawDataQuery.Sales_Amount_Actual;
                if Rec.Division = 'CreditSale' then
                    Rec."Gross Amount Credit (incl)" := RawDataQuery.KS_Retail_Sales_Amount * -1
                else
                    Rec."Gross Amount Credit (incl)" := RawDataQuery.KS_Retail_Sales_Amount;

                IF RawDataQuery.KS_Retail_Sales_Amount - RawDataQuery.Sales_Amount_Actual = 0 then
                    Rec."Net Amount Credit (incl)" := Rec."Gross Amount Credit (incl)"
                else
                    Rec."Net Amount Credit (incl)" := Round(RawDataQuery.Sales_Amount_Actual * 1.07, 0.01, '=');

                if Rec."Entry Type" = Rec."Entry Type"::Sale then
                    Rec."VAT Amount" := rec."Net Amount Credit (incl)" - rec."Net Amount Credit (excl)"
                else
                    rec."VAT Amount" := rec."VAT Amount Nav";

                IF RawDataQuery.KS_Retail_Sales_Amount - RawDataQuery.Sales_Amount_Actual = 0 then
                    Rec."Gross Amount Credit (excl)" := Rec."Gross Amount Credit (incl)"
                else
                    Rec."Gross Amount Credit (excl)" := Rec."Gross Amount Credit (incl)" - rec."VAT Amount";

                if Rec."Entry Type" = Rec."Entry Type"::Sale then begin
                    Rec."Net Amount (excl VAT)" := rec."Net Amount Credit (excl)";
                    Rec."Net Amount (incl VAT)" := rec."Net Amount Credit (incl)";
                    if rec."Customer Posting Group" = 'AR-TRAIN' then begin
                        rec."Gross Amount (excl VAT)" := rec."Gross Amount (excl VAT)";
                        rec."Gross Amount (incl VAT)" := rec."Gross Amount (incl VAT)";
                    end
                    else begin
                        rec."Gross Amount (excl VAT)" := rec."Gross Amount Credit (excl)";
                        rec."Gross Amount (incl VAT)" := rec."Gross Amount Credit (incl)";

                    end;
                end
                else begin
                    rec."Net Amount (excl VAT)" := rec."Net Amount Consign (excl)";
                    rec."Net Amount (incl VAT)" := rec."Net Amount Consign (incl)";
                    rec."Gross Amount (excl VAT)" := rec."Gross Amount Consign (excl)";
                    rec."Gross Amount (incl VAT)" := rec."Gross Amount Consign (incl)";

                end;
                Rec.Insert();

            end;
        end;

        RawDataQuery.Close();
    end;

    // 桁数オーバー(20文字超)を防ぐ安全なディメンション名取得関数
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