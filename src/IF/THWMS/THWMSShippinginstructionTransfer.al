query 90006 "THWMSShippinginstructionTransf"
{
    QueryType = API;
    APIPublisher = 'kose';
    APIGroup = 'kose';
    APIVersion = 'v1.0';
    EntityName = 'THWMSShippinginstructionTransfer';
    EntitySetName = 'THWMSShippinginstructionTransfer';

    elements
    {
        dataitem(Transfer_Header; "Transfer Header")
        {
            // Header項目
            column(no; "No.") { }
            column(Status; "Status") { }
            column(postingDate; "Posting Date") { }
            column(shipToName; "Transfer-to Name") { }
            column(shipToName2; "Transfer-to Name 2") { }
            column(shipToAddress; "Transfer-to Address") { }
            column(shipToAddress2; "Transfer-to Address 2") { }
            column(assignedUserId; "Assigned User ID") { }
            column(shipmentDate; "Shipment Date") { }
            column(External_Document_No_; "External Document No.") { }
            column(KS_Invoice_No_; "KS Invoice No.") { }
            column(KS_EAN_Code; "KS EAN Code") { }
            column(KS_Plant; "KS Plant") { }
            column(Transfer_from_Code; "Transfer-from Code") { }
            column(Transfer_to_Code; "Transfer-to Code") { }
            column(Transfer_to_County; "Transfer-to County") { }
            column(Transfer_to_Post_Code; "Transfer-to Post Code") { }
            column(No__Series; "No. Series") { }

            dataitem(Transfer_Line; "Transfer Line")
            {
                DataItemLink = "Document No." = Transfer_Header."No.";
                SqlJoinType = InnerJoin;

                // Line項目
                column(lineNo; "Line No.") { }
                column(itemNo; "Item No.") { }
                column(description; Description) { }
                column(description2; "Description 2") { }
                column(quantity; Quantity) { }
                column(Unit_of_Measure_Code; "Unit of Measure Code") { }
                column(transferPrice; "KS Retail Price") { }
                column(transferFromCode; "Transfer-from Code") { }
                column(KS_Consign_Line_Disc__; "KS Consign Line Disc %") { }
                column(KS_Retail_Price; "KS Retail Price") { }

                // 【修正ポイント】CustomerをTransfer_Lineの中にネストして「直列化」する
                dataitem(Customer; "Customer")
                {
                    // 祖父階層(Transfer_Header)の項目とのLinkはそのまま記述可能です
                    DataItemLink = "No." = Transfer_Header."KS Relate Customer No.";
                    SqlJoinType = LeftOuterJoin;

                    column(CustomerNo_; "No.") { }
                    column(CusName; "Name") { }
                    column(CusName_2; "Name 2") { }
                    column(CusAddress; Address) { }
                    column(CusAddress_2; "Address 2") { }
                    column(CusPost_Code; "Post Code") { }
                    column(CusVAT_Registration_No_; "VAT Registration No.") { }
                    Column(CusCountry_Region_Code; "Country/Region Code") { }
                }
            }
        }
    }
}