page 90509 "Stock Balance As Of API"
{
    PageType = API;
    APIPublisher = 'custom';
    APIGroup = 'integration';
    APIVersion = 'v1.0';
    EntityName = 'stockBalanceAsOf';
    EntitySetName = 'stockBalancesAsOf';
    SourceTable = "Value Entry";
    SourceTableTemporary = true; // メモリ上の一時テーブルとして動作
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                // Asteriaからの日付フィルター（=）を受け取るための窓口
                field(postingDate; Rec."Posting Date") { ApplicationArea = All; }

                field(itemNo; Rec."Item No.") { ApplicationArea = All; }
                field(locationCode; Rec."Location Code") { ApplicationArea = All; }
                field(brand; Rec."Global Dimension 1 Code") { ApplicationArea = All; }
                field(quantity; Rec."Item Ledger Entry Quantity") { ApplicationArea = All; }
                field(costAmountActual; Rec."Cost Amount (Actual)") { ApplicationArea = All; }
            }
        }
    }

    trigger OnFindRecord(Which: Text): Boolean
    var
        ValueEntry: Record "Value Entry";
        FilterText: Text;
        AsOfDate: Date;
    begin
        // 1. Asteriaから渡された "=" のフィルター値を取得
        FilterText := Rec.GetFilter("Posting Date");

        // 2. フィルターがない場合、またはDate型に変換（パース）できない場合は空で返す
        if FilterText = '' then
            exit(false);
        if not Evaluate(AsOfDate, FilterText) then
            exit(false);

        // 一時テーブルをクリア
        Rec.Reset();
        Rec.DeleteAll();

        // 3. 実際のテーブルに対して「過去から指定日までの累計（..AsOfDate）」として再セット
        ValueEntry.Reset();
        ValueEntry.SetFilter("Posting Date", '..%1', AsOfDate);

        // 4. Group By集計を手動で実行
        if ValueEntry.FindSet() then begin
            repeat
                Rec.SetRange("Item No.", ValueEntry."Item No.");
                Rec.SetRange("Location Code", ValueEntry."Location Code");
                Rec.SetRange("Global Dimension 1 Code", ValueEntry."Global Dimension 1 Code");

                if Rec.FindFirst() then begin
                    // 既存行があれば数値を加算
                    Rec."Item Ledger Entry Quantity" += ValueEntry."Item Ledger Entry Quantity";
                    Rec."Cost Amount (Actual)" += ValueEntry."Cost Amount (Actual)";
                    Rec.Modify();
                end else begin
                    // なければ新規作成
                    Rec.Init();
                    Rec."Entry No." := ValueEntry."Entry No.";
                    Rec."Item No." := ValueEntry."Item No.";
                    Rec."Location Code" := ValueEntry."Location Code";
                    Rec."Global Dimension 1 Code" := ValueEntry."Global Dimension 1 Code";
                    Rec."Item Ledger Entry Quantity" := ValueEntry."Item Ledger Entry Quantity";
                    Rec."Cost Amount (Actual)" := ValueEntry."Cost Amount (Actual)";
                    Rec.Insert();
                end;
            until ValueEntry.Next() = 0;
        end;

        Rec.Reset();
        exit(Rec.Find(Which));
    end;
}