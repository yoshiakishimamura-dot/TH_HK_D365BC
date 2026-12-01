query 95002 "SAC_Salesreport Value Entries"
{
    // ASTERIAでの抽出に最適化したAPI Query
    QueryType = API;
    APIPublisher = 'kose';
    APIGroup = 'kose';
    APIVersion = 'v1.0';
    EntityName = 'SACSalesreportValueEntry';
    EntitySetName = 'SACSalesreportValueEntry';

    elements
    {
        dataitem(ValueEntry; "Value Entry")
        {
            // === 1. キー・識別情報 ===
            column(entryNo; "Entry No.") { }
            column(itemLedgerEntryNo; "Item Ledger Entry No.") { }
            column(documentNo; "Document No.") { }
            column(documentLineNo; "Document Line No.") { }
            column(documentType; "Document Type") { }

            // === 2. 日付情報 ===
            column(postingDate; "Posting Date") { }
            column(valuationDate; "Valuation Date") { }

            // === 3. 取引の分類（超重要フィルター項目） ===
            column(itemLedgerEntryType; "Item Ledger Entry Type") { } // 0:購買, 1:販売 など
            column(entryType; "Entry Type") { }                       // Direct Cost, Revaluation など
            column(sourceCode; "Source Code") { }                     // 発生源のコード

            // === 4. 品目・在庫情報 ===
            column(itemNo; "Item No.") { }
            column(locationCode; "Location Code") { }                 // 倉庫コード
            column(variantCode; "Variant Code") { }                   // バリアント（色・サイズ等）
            column(inventoryPostingGroup; "Inventory Posting Group") { }

            // === 5. 相手先情報 ===
            column(sourceType; "Source Type") { }                     // Customer, Vendor など
            column(sourceNo; "Source No.") { }                        // 得意先番号・仕入先番号

            // === 6. 数量情報 ===
            column(invoicedQuantity; "Invoiced Quantity") { }         // 請求済数量
            column(valuedQuantity; "Valued Quantity") { }             // 評価済数量

            // === 7. 売上・値引金額 ===
            column(salesAmountActual; "Sales Amount (Actual)") { }    // 売上実績（値引後）
            column(salesAmountExpected; "Sales Amount (Expected)") { }// 売上予定（出荷済・未請求）
            column(discountAmount; "Discount Amount") { }             // 値引額

            // === 8. 原価・購買金額 ===
            column(costAmountActual; "Cost Amount (Actual)") { }      // 原価実績
            column(costAmountExpected; "Cost Amount (Expected)") { }  // 原価予定
            column(costAmountNonInvtbl; "Cost Amount (Non-Invtbl.)") { }// 非在庫原価（運賃など）
            column(purchaseAmountActual; "Purchase Amount (Actual)") { }// 購買金額実績

            // === 9. ディメンション（分析軸） ===
            column(globalDimension1Code; "Global Dimension 1 Code") { }
            column(globalDimension2Code; "Global Dimension 2 Code") { }
            column(dimensionSetID; "Dimension Set ID") { }            // Dim3以降を取得するためのキー

            // === 10. その他 ===
            column(userId; "User ID") { }                             // 転記したユーザー
            column(jobNo; "Job No.") { }                              // プロジェクト番号（あれば）
        }
    }
}