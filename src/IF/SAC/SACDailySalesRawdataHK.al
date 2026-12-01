query 95007 "Daily Sales Report API Query"
{
    QueryType = API;
    APIPublisher = 'kose';
    APIGroup = 'kose';
    APIVersion = 'v1.0';
    EntityName = 'SACDailySalesRawdataHK';
    EntitySetName = 'SACDailySalesRawdataHK';
    DataAccessIntent = ReadOnly;

    elements
    {
        // 階層1: ベーステーブル
        dataitem(ILE; "Item Ledger Entry")
        {
            DataItemTableFilter = "Entry Type" = const(Sale);

            column(systemId; SystemId) { }
            column(entryNo; "Entry No.") { }
            column(postingDate; "Posting Date") { }
            column(systemCreatedAt; SystemCreatedAt) { }
            column(systemModifiedAt; SystemModifiedAt) { }
            column(transactionType; "Transaction Type") { }
            column(channelCode; "Global Dimension 2 Code") { }
            column(customerCode; "Source No.") { }
            column(itemCode; "Item No.") { }
            column(locationCode; "Location Code") { }
            column(KS_Business; "KS Business") { }
            column(KS_Brand; "KS Brand") { }
            column(KS_Category; "KS Category") { }
            column(KS_Line; "KS Line") { }
            column(KS_Sub_Category; "KS Sub Category") { }
            column(KS_Feature_1; "KS Feature 1") { }
            column(KS_Feature_2; "KS Feature 2") { }
            column(KS_Retail_Price; "KS Retail Price") { }
            column(KS_Retail_Sales_Amount; "KS Retail Sales Amount") { }
            column(KS_Allowance_Amount; "KS Allowance Amount") { }

            column(quantity; Quantity) { }
            column(invoicedQuantityBase; "Invoiced Quantity") { }
            column(salesAmountActual; "Sales Amount (Actual)") { }

            // 階層2: Customerをネスト
            dataitem(Customer; Customer)
            {
                DataItemLink = "No." = ILE."Source No."; // 親(ILE)を参照
                SqlJoinType = LeftOuterJoin;

                column(customerDescription; Name) { }

                // 階層3: Itemをさらにネスト (並列にしない)
                dataitem(Item; Item)
                {
                    DataItemLink = "No." = ILE."Item No."; // 祖先(ILE)を参照
                    SqlJoinType = LeftOuterJoin;

                    column(itemDescription; Description) { }
                    column(brandCode; "Global Dimension 1 Code") { }
                    column(itemDiscGroup; "Item Disc. Group") { }

                    // 階層4: Brand用のDimension Valueをネスト
                    dataitem(BrandDim; "Dimension Value")
                    {
                        // 1. 固定値による絞り込み（WHERE Dimension Code = 'BRAND'）
                        DataItemTableFilter = "Dimension Code" = const('BRAND');

                        // 2. 親テーブルとの結合条件（ON Code = Item."Global Dimension 1 Code"）
                        DataItemLink = Code = Item."Global Dimension 1 Code";
                        SqlJoinType = LeftOuterJoin;

                        column(brandDescription; Name) { }

                        // 階層5: Sub Category用のDimension Valueをネスト
                        dataitem(SubCatDim; "Dimension Value")
                        {
                            // 注意: 以下の ILE."Sub Category" も実際のフィールド名に合わせてください
                            DataItemTableFilter = "Dimension Code" = const('CATEGORY');
                            DataItemLink = Code = ILE."KS Sub Category";
                            SqlJoinType = LeftOuterJoin;

                            column(subCategoryDescription; Name) { }

                            // 階層6: Locationをネスト
                            dataitem(Location; Location)
                            {
                                DataItemLink = Code = ILE."Location Code"; // 祖先(ILE)を参照
                                SqlJoinType = LeftOuterJoin;

                                column(locationDescription; Name) { }
                            }
                        }
                    }
                }
            }
        }
    }
}