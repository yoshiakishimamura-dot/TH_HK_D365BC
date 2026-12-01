query 90008 "THWMSINVENTORY"
{
    QueryType = API;
    APIPublisher = 'kose';
    APIGroup = 'kose';
    APIVersion = 'v1.0';
    EntityName = 'THWMSinventoryIntegrationQuery';
    EntitySetName = 'THWMSinventoryIntegrationQuery';


    elements
    {
        dataitem(ItemAnalysisViewEntry; "Item Analysis View Entry")
        {
            // WHERE 条件: Analysis View Code = 'KST_INVT' かつ 指定の Location Code
            DataItemTableFilter = "Analysis View Code" = const('KST_INVT'),
                                  "Location Code" = filter('KST-HQ' | 'KLAZ000' | 'KST-RT' | 'KST-KT' | 'KST-SC01' | 'KST-SC02' | 'KST-EX' | 'KST-WH' | 'KST-UG' | 'KLAZ-UG' | 'KST-OT' | 'KST-WH01' | 'KST-WH02' | 'KST-WH03' | 'KST-WH04' | 'KST-WH05' | 'KST-WH06' | 'KST-WH07' | 'KST-WH08' | 'KST-WH09' | 'KST-WH10');

            column(itemNo; "Item No.")
            {
            }
            column(locationCode; "Location Code")
            {
            }
            column(totalStockQuantity; Quantity)
            {
                Method = Sum; // SUM(QUANTITY)
            }

            // INNER JOIN: Item テーブル
            dataitem(Item; Item)
            {
                DataItemLink = "No." = ItemAnalysisViewEntry."Item No.";
                SqlJoinType = InnerJoin;

                column(description; Description)
                {
                }
            }
        }
    }
}