query 90510 "Stock List API"
{
    QueryType = API;
    APIPublisher = 'kose';
    APIGroup = 'kose';
    APIVersion = 'v1.0';
    EntityName = 'SACstockBalanceDetail';
    EntitySetName = 'stockBalanceDetails';

    elements
    {
        // 1階層目: Base (Value Entry)
        dataitem(valueEntry; "Value Entry")
        {
            column(itemNo; "Item No.") { }
            column(locationCode; "Location Code") { }
            column(brand; "Global Dimension 1 Code") { }

            column(postingDateFilter; "Posting Date") { }

            column(quantity; "Item Ledger Entry Quantity")
            {
                //Method = Sum;
            }
            column(costAmountActual; "Cost Amount (Actual)")
            {
                //Method = Sum;
            }

            // 2階層目: Item
            dataitem(item; Item)
            {
                DataItemLink = "No." = valueEntry."Item No.";
                SqlJoinType = LeftOuterJoin;

                column(itemDescription; Description) { }
                column(blocked; Blocked) { }

                // 3階層目: Location (配置はItemの中ですが、リンク先は祖父のvalueEntryを指定)
                dataitem(location; Location)
                {
                    DataItemLink = Code = valueEntry."Location Code";
                    SqlJoinType = LeftOuterJoin;

                    column(locationName; Name) { }

                    // 4階層目: Dimension Value (配置はLocationの中ですが、リンク先は曾祖父のvalueEntryを指定)
                    dataitem(dimensionValue; "Dimension Value")
                    {
                        DataItemLink = Code = valueEntry."Global Dimension 1 Code";
                        DataItemTableFilter = "Global Dimension No." = const(1);
                        SqlJoinType = LeftOuterJoin;

                        column(brandDescription; Name) { }
                    }
                }
            }
        }
    }
}