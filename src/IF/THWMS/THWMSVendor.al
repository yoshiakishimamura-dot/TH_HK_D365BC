query 90004 "THWMSVendorIntegrationQuery"
{
    QueryType = API;
    APIPublisher = 'kose';
    APIGroup = 'kose';
    APIVersion = 'v1.0';
    EntityName = 'THWMSVendorIntegrationQuery';
    EntitySetName = 'THWMSVendorIntegrationQuery';

    elements
    {
        dataitem(Vendor; Vendor)
        {
            // --- 実データ項目 ---
            column(no; "No.") { }

            // Name と Name 2 は結合できないため、個別に出力
            column(name; Name) { }
            column(name2; "Name 2") { }

            column(address; Address) { }
            column(address2; "Address 2") { }
            column(postCode; "Post Code") { }
            column(city; City) { }
            column(contact; Contact) { }
            column(blocked; Blocked) { }

            // カスタムフィールド（以前の例に基づき English Name と想定）
            column(nameEnglish; "KS English Name") { }

        }
    }
}