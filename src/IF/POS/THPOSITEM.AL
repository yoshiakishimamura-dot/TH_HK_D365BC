query 90009 "THPOSITEMQueryIntegrationQuery"
{
    QueryType = API;
    APIPublisher = 'kose';
    APIGroup = 'kose';
    APIVersion = 'v1.0';
    EntityName = 'THPOSItemIntegrationQuery';
    EntitySetName = 'THPOSItemIntegrationQuery';

    elements
    {
        dataitem(MasterProcessLog; "KS Master Process Log") // ※要変更：実際のテーブル名
        {
            // ※必要に応じて、品目ログのみに絞るフィルタを指定
            // DataItemTableFilter = "Master Type" = const(Item);

            // URLの $filter で日付指定するための項目（レスポンスJSONには含まれません）
            // レスポンスにも日付を含めたい場合は filter を column に変更してください
            column(ProcessDate; "KS Process Date") { } // ※要変更：実際の日付/日時項目名
            column(ProcessTime; "KS Process Time") { }

            dataitem(MasterProcessLogDetail; "KS Master Process Log Detail")
            {
                DataItemLink = "KS Process No." = MasterProcessLog."KS Process No."; // ※要変更：ログ側の品目番号項目名
                SqlJoinType = InnerJoin;
                dataitem(Item; Item)
                {
                    DataItemLink = "No." = MasterProcessLogDetail."KS Code"; // ※要変更：ログ側の品目番号項目名
                    SqlJoinType = InnerJoin;

                    column(no; "No.") { }
                    column(description; Description) { }
                    column(blocked; Blocked) { }
                    column(Unit_Price; "KS Price") { }
                    column(Market_Code; "KS Market Code") { }
                    column(Brand; "KS Brand") { }
                    column(Category; "KS Category") { }
                    column(inventory_Posting_Group; "Inventory Posting Group") { }
                    column(breakUnit; "KS Break unit") { }
                    column(janCode; "KS JAN code") { }
                    // ▼ 追加：販売価格リスト (S0001) の結合
                    dataitem(PriceListLine; "Price List Line")
                    {
                        DataItemLink = "Product No." = Item."No.";
                        // 価格設定がない品目も出力するため LeftOuterJoin を指定
                        SqlJoinType = LeftOuterJoin;
                        // S0001、販売価格、品目、有効ステータスで絞り込み
                        DataItemTableFilter = "Price List Code" = const('S00001');

                        column(salesPrice; "Unit Price") { }
                    }
                }
            }
        }
    }
}