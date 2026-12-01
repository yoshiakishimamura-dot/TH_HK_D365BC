query 90007 "Daily Sales Raw Data Query"
{
    QueryType = Normal;
    Caption = 'Daily sales raw data Query';

    elements
    {
        dataitem(ItemLedgerEntry; "Item Ledger Entry")
        {
            // --- Item Ledger Entry 標準フィールド ---
            column(Entry_No; "Entry No.") { Caption = 'Entry No.'; }
            column(Posting_Date; "Posting Date") { Caption = 'Posting Date'; }
            column(Document_No; "Document No.") { Caption = 'Document No.'; }
            column(Document_Type; "Document Type") { Caption = 'Document Type'; }
            column(Transaction_Type; "Transaction Type") { Caption = 'Transaction Type'; }
            column(External_Document_No; "External Document No.") { Caption = 'External Document No.'; }
            column(Document_Line_No; "Document Line No.") { Caption = 'Document Line no.'; }
            column(Item_No; "Item No.") { Caption = 'Item Code'; }
            column(Source_No; "Source No.") { Caption = 'Customer Code'; }
            column(Location_Code; "Location Code") { Caption = 'Location Code'; }
            column(Entry_Type; "Entry Type") { Caption = 'Entry Type'; }
            column(Global_Dimension_1_Code; "Global Dimension 1 Code") { Caption = 'Brand Code'; }
            column(Global_Dimension_2_Code; "Global Dimension 2 Code") { Caption = 'Channel Code'; }
            column(Category; "KS Category") { Caption = 'Category'; }

            // 数量・金額標準フィールド
            column(Quantity; Quantity) { Caption = 'Quantity'; }
            column(Invoiced_Quantity; "Invoiced Quantity") { Caption = 'Invoiced Quantity'; }
            column(Sales_Amount_Actual; "Sales Amount (Actual)") { Caption = 'Sales Amount (Actual)'; }
            column(Cost_Amount_Actual; "Cost Amount (Actual)") { Caption = 'Cost Amount (Actual)'; }

            // ※環境に確実に存在するカスタムディメンション/拡張フィールド
            column(KS_Business; "KS Business") { Caption = 'Business'; }
            column(KS_Line; "KS Line") { Caption = 'Line'; }
            column(KS_Sub_Category; "KS Sub Category") { Caption = 'Sub Category'; }
            column(KS_Feature_1; "KS Feature 1") { Caption = 'Feature 1'; }
            column(KS_Feature_2; "KS Feature 2") { Caption = 'Feature 2'; }
            column(KS_Daily_Sales_Amount; "KS Daily Sales Amount") { Caption = 'Daily Sales Amount'; }
            column(KS_Amount_to_Receive; "KS Amount to Receive") { Caption = 'Amount to Receive'; }
            column(KS_Net_Sales; "KS Net Sales") { Caption = 'Net Sales'; }
            column(KS_Retail_Sales_Amount; "KS Retail Sales Amount") { Caption = 'Retail Sales Amount'; }
            column(KS_VAT_Amount; "KS VAT Amount") { Caption = 'VAT AMOUNT_NAV'; }


            // 1. 品目マスタ (Item)
            dataitem(Item; Item)
            {
                DataItemLink = "No." = ItemLedgerEntry."Item No.";
                SqlJoinType = LeftOuterJoin;

                column(Item_Description; Description) { Caption = 'Item Description'; }
                column(Gen_Prod_Posting_Group; "Gen. Prod. Posting Group") { Caption = 'Gen. Prod. Posting Group'; }
                column(Item_Category_Code; "Item Category Code") { Caption = 'Item Category Code'; }
                column(Brand; "KS Brand") { Caption = 'Brand'; }

                column(Unit_Price; "Unit Price") { Caption = 'Unit Price'; }

                // 2. 顧客マスタ (Customer)
                dataitem(Customer; Customer)
                {
                    DataItemLink = "No." = ItemLedgerEntry."Source No.";
                    SqlJoinType = LeftOuterJoin;

                    column(Customer_Name; "KS English Name") { Caption = 'Customer Description'; }
                    column(Customer_Posting_Group; "Customer Posting Group") { Caption = 'Customer Posting Group'; }
                    column(KS_Consignment_Sales; "KS Consignment Sales") { Caption = 'Consignment Sales Flag'; }

                    // 3. 保管場所マスタ (Location)
                    dataitem(Location; Location)
                    {
                        DataItemLink = Code = ItemLedgerEntry."Location Code";
                        SqlJoinType = LeftOuterJoin;

                        column(Location_Name; Name) { Caption = 'Location Description'; }

                        // 4. 売上請求書ヘッダー (Sales Invoice Header)
                        dataitem(SalesInvoiceHeader; "Sales Invoice Header")
                        {
                            DataItemLink = "External Document No." = ItemLedgerEntry."External Document No.";
                            SqlJoinType = LeftOuterJoin;

                            column(Sales_Invoice_No; "No.") { Caption = 'Sales Shipment Header Invoice No.'; }

                            // 5. 売上クレジットメモヘッダー (Sales Cr.Memo Header)
                            dataitem(SalesCrMemoHeader; "Sales Cr.Memo Header")
                            {
                                DataItemLink = "External Document No." = ItemLedgerEntry."External Document No.";
                                SqlJoinType = LeftOuterJoin;

                                column(Sales_CrMemo_No; "No.") { Caption = 'Sales Cr.Memo Header Invoice No.'; }
                                column(Sales_CrMemo_Posting_Date; "Posting Date") { Caption = 'Sales Cr.Memo Header Posting Date'; }

                                // 6. 売上出荷ヘッダー (Sales Shipment Header)
                                dataitem(SalesShipmentHeader; "Sales Shipment Header")
                                {
                                    DataItemLink = "External Document No." = ItemLedgerEntry."External Document No.";
                                    SqlJoinType = LeftOuterJoin;

                                    column(Sales_Shipment_Posting_Date; "Posting Date") { Caption = 'Sales Shipment Header  Posting Date'; }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

