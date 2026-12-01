query 95006 "SACVendor"
{
    QueryType = API;
    APIPublisher = 'kose';
    APIGroup = 'kose';
    APIVersion = 'v1.0';
    EntityName = 'SACVendor';
    EntitySetName = 'SACVendor';

    elements
    {
        dataitem(Vendor; Vendor)
        {
            // 基本項目
            column(no; "No.") { }
            column(name; Name) { }
            column(name2; "Name 2") { }
            column(address; Address) { }
            column(address2; "Address 2") { }
            column(postCode; "Post Code") { }
            column(city; City) { }
            column(countryRegionCode; "Country/Region Code") { }
            column(phoneNo; "Phone No.") { }
            column(faxNo; "Fax No.") { }
            column(contact; Contact) { }
            column(icPartnerCode; "IC Partner Code") { }
            column(purchaserCode; "Purchaser Code") { } // CustomerのSalesperson Codeに対応
            column(vendorPostingGroup; "Vendor Posting Group") { } // CustomerのCustomer Posting Groupに対応
            column(genBusPostingGroup; "Gen. Bus. Posting Group") { }

            // 項目群
            column(paymentTermsCode; "Payment Terms Code") { }
            column(priority; Priority) { }
            column(currencyCode; "Currency Code") { }
            //column(blocked; Blocked) { }

            // カスタムフィールド（環境に合わせて必要に応じてコメント解除・変更してください）
            //column(nameEnglish; "KS English Name") { }

            // --- CHANNELディメンションの結合 ---
            dataitem(ChannelDimension; "Default Dimension")
            {
                // Vendorテーブル(Table ID 23)の、かつディメンションコードが 'CHANNEL' のものに限定
                DataItemLink = "No." = Vendor."No.";
                DataItemTableFilter = "Table ID" = const(23), "Dimension Code" = const('CHANNEL');
                SqlJoinType = LeftOuterJoin;

                column(channelCode; "Dimension Value Code") { }
            }
        }
    }
}