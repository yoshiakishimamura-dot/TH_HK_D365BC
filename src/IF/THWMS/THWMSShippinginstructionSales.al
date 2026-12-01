query 90005 "THWMSShippingInstructionSales"
{
    QueryType = API;
    APIPublisher = 'kose';
    APIGroup = 'kose';
    APIVersion = 'v1.0';
    EntityName = 'THWMSShippingInstructionSales';
    EntitySetName = 'THWMSShippingInstructionSales';

    elements
    {
        dataitem(Sales_Header; "Sales Header")
        {
            // --- Header 項目 ---
            column(No_; "No.") { }
            column(No__Series; "No. Series") { }
            column(Status; "Status") { }
            column(Posting_Date; "Posting Date") { }
            column(Order_Date; "Order Date") { }
            column(Sell_to_Customer_No_; "Sell-to Customer No.") { }
            column(Bill_to_Customer_No_; "Bill-to Customer No.") { }
            column(External_Document_No_; "External Document No.") { }
            column(Payment_Terms_Code; "Payment Terms Code") { }
            column(Currency_Code; "Currency Code") { }
            column(Assigned_User_ID; "Assigned User ID") { }
            column(Requested_Delivery_Date; "Requested Delivery Date") { }
            column(Requested_Delivery_Time; "KS Requested Delivery Time") { }
            column(VAT_Registration_No_; "VAT Registration No.") { }
            Column(Shipping_No_; "Shipping No.") { }
            Column(Posting_No_; "Posting No.") { }
            Column(Ship; "Ship") { }
            column(Document_Type; "Document Type") { }
            // 住所・名称系
            column(Bill_to_Name; "Bill-to Name") { }
            column(Bill_to_Name_2; "Bill-to Name 2") { }
            column(Bill_to_Address; "Bill-to Address") { }
            column(Bill_to_Address_2; "Bill-to Address 2") { }
            column(Bill_to_Post_Code; "Bill-to Post Code") { }
            column(Bill_to_Country_Region_Code; "Bill-to Country/Region Code") { }
            column(Bill_to_County; "Bill-to County") { }
            column(Ship_to_Name; "Ship-to Name") { }
            column(Ship_to_Name_2; "Ship-to Name 2") { }
            column(Ship_to_Address; "Ship-to Address") { }
            column(Ship_to_Address_2; "Ship-to Address 2") { }
            column(Ship_to_Post_Code; "Ship-to Post Code") { }
            column(Ship_to_Country_Region_Code; "Ship-to Country/Region Code") { }
            column(Ship_to_County; "Ship-to County") { }
            column(Sell_to_Customer_Name; "Sell-to Customer Name") { }
            column(Sell_to_Customer_Name_2; "Sell-to Customer Name 2") { }
            column(Sell_to_Address; "Sell-to Address") { }
            column(Sell_to_Address_2; "Sell-to Address 2") { }
            column(Sell_to_Post_Code; "Sell-to Post Code") { }
            column(Sell_to_Country_Region_Code; "Sell-to Country/Region Code") { }
            column(Sell_to_County; "Sell-to County") { }
            dataitem(Sales_Line; "Sales Line")
            {
                DataItemLink = "Document Type" = Sales_Header."Document Type", "Document No." = Sales_Header."No.";
                SqlJoinType = InnerJoin;

                // --- Line 項目 ---
                column(Line_No_; "Line No.") { }
                column(Item_No_; "No.") { } // LineのNo.はItem No.として認識
                column(Description; Description) { }
                column(Description_2; "Description 2") { }
                column(Quantity; Quantity) { }
                column(Unit_of_Measure_Code; "Unit of Measure Code") { }
                column(Unit_Price; "Unit Price") { }
                column(Line_Discount__; "Line Discount %") { }
                column(Line_Discount_Amount; "Line Discount Amount") { }
                column(Amount; Amount) { }
                column(Location_Code; "Location Code") { }
            }
        }
    }
}