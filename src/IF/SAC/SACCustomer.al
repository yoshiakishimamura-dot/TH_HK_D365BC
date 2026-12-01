query 95004 "SACCustomer"
{
    QueryType = API;
    APIPublisher = 'kose';
    APIGroup = 'kose';
    APIVersion = 'v1.0';
    EntityName = 'SACCustomer';
    EntitySetName = 'SACCustomer';

    elements
    {
        dataitem(Customer; Customer)
        {
            // 基本項目
            column(no; "No.") { }

            // 注: Name と Name 2 の結合は、Queryでは個別にしか出せません。
            // 結合が必要な場合は、出力先のシステムで結合するか API Page を使用します。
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
            column(salespersonCode; "Salesperson Code") { }
            column(customerPostingGroup; "Customer Posting Group") { }
            column(genBusPostingGroup; "Gen. Bus. Posting Group") { }
            // 項目群
            column(customerPriceGroup; "Customer Price Group") { }
            column(customerDiscGroup; "Customer Disc. Group") { }
            column(paymentTermsCode; "Payment Terms Code") { }
            column(reminderTermsCode; "Reminder Terms Code") { }
            column(finChargeTermsCode; "Fin. Charge Terms Code") { }
            column(currencyCode; "Currency Code") { }
            //column(blocked; Blocked) { }

            // カスタムフィールド（追加済み項目と想定）
            column(nameEnglish; "KS English Name") { }
            // --- ここから追加：CHANNELディメンションの結合 ---
            dataitem(ChannelDimension; "Default Dimension")
            {
                // Customerテーブル(Table ID 18)の、かつディメンションコードが 'CHANNEL' のものだけに限定
                DataItemLink = "No." = Customer."No.";
                DataItemTableFilter = "Table ID" = const(18), "Dimension Code" = const('CHANNEL');
                SqlJoinType = LeftOuterJoin; // CHANNELが設定されていない顧客も漏れなく出力するため

                // APIの出力名（プロパティ名）を channelCode に設定
                column(channelCode; "Dimension Value Code") { }
            }
            //column(KS_Consignment_Sales; "KS Consignment Sales") { }
        }
    }
}