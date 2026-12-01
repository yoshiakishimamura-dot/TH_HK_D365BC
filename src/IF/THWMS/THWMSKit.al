query 90002 "THWMSKitIntegrationQuery"
{
    QueryType = API;
    APIPublisher = 'kose';
    APIGroup = 'kose';
    APIVersion = 'v1.0';
    EntityName = 'THWMSKitIntegrationQuery';
    EntitySetName = 'THWMSKitIntegrationQuery';

    elements
    {
        // 1. 親となるBOM Componentを定義
        dataitem(BOM_Component; "BOM Component")
        {
            column(parentItemNo; "Parent Item No.") { }
            column(lineNo; "Line No.") { }
            column(type; Type) { }
            column(no; "No.") { }
            column(description; Description) { }
            column(unitOfMeasureCode; "Unit of Measure Code") { }
            column(quantityPer; "Quantity per") { }

            // 2. Itemテーブルを結合してH項目（ヘッダー的情報）を取得
            dataitem(Item; Item)
            {
                // BOM Componentの Parent Item No. と Itemの No. を紐付け
                DataItemLink = "No." = BOM_Component."Parent Item No.";
                SqlJoinType = LeftOuterJoin;

                column(itemDescription; Description) { }
                column(itemBaseUnitOfMeasure; "Base Unit of Measure") { }
                column(lastDateModified; "Last Date Modified") { }
            }
        }
    }
}