query 95001 "SAC_PL Analysis View"
{
    // ASTERIAで確実にメタデータを認識させるためのAPI Query設定
    QueryType = API;
    APIPublisher = 'kose';
    APIGroup = 'kose';
    APIVersion = 'v1.0';

    // ASTERIAのキャッシュを避けるため、以前とは違う名前にしています
    EntityName = 'SACAnalysisViewEntry';
    EntitySetName = 'SACAnalysisViewEntries';

    elements
    {
        dataitem(AnalysisViewEntry; "Analysis View Entry")
        {
            // 主キー（ASTERIAでの識別用）
            column(entryNo; "Entry No.")
            {
                Method = Min;
            }
            // 分析ビューの基本情報
            column(analysisViewCode; "Analysis View Code") { }
            column(accountNo; "Account No.") { }
            column(postingDate; "Posting Date") { }

            // ディメンション（設定されている最大4つまでのディメンション値）
            column(dimension1ValueCode; "Dimension 1 Value Code") { }
            column(dimension2ValueCode; "Dimension 2 Value Code") { }
            column(dimension3ValueCode; "Dimension 3 Value Code") { }
            column(dimension4ValueCode; "Dimension 4 Value Code") { }

            // 金額情報
            column(amount; Amount) { }
            column(debitAmount; "Debit Amount") { }
            column(creditAmount; "Credit Amount") { }
        }
    }
}
