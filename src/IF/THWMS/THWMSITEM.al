query 90001 "THWMSItemQueryIntegrationQuery"
{
    QueryType = API;
    APIPublisher = 'kose';
    APIGroup = 'kose';
    APIVersion = 'v1.0';
    EntityName = 'THWMSItemIntegrationQuery';
    EntitySetName = 'THWMSItemIntegrationQuery';

    elements
    {
        dataitem(Item; Item)
        {
            // 画像の項目マッピング
            column(no; "No.") { }
            column(description; Description) { }
            column(blocked; Blocked) { }
            column(baseUnitOfMeasure; "Base Unit of Measure") { }
            column(inventoryPostingGroup; "Inventory Posting Group") { }
            column(breakUnit; "KS Break unit") { } // マッピングに基づき調整が必要
            column(janCode; "KS JAN code") { }

            column(no2; "No. 2") { }
        }
    }
}