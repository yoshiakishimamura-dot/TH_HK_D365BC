table 90007 "Daily Sales Buffer"
{
    DataClassification = ToBeClassified;
    TableType = Temporary;

    fields
    {
        field(1; "Entry No."; Integer) { Caption = 'Entry No.'; }
        field(2; "External Document No."; Code[35]) { Caption = 'External Document No.'; }
        field(3; "Document Line No."; Integer) { Caption = 'Document Line no.'; }
        field(4; "Sales Invoice No."; Code[20]) { Caption = 'Sales Shipment Header Invoice No.'; }
        field(5; "Sales Cr.Memo No."; Code[20]) { Caption = 'Sales Cr.Memo Header Invoice No.'; }
        field(6; "Posting Date"; Date) { Caption = 'Posting Date'; }
        field(7; "Sales Shipment Posting Date"; Date) { Caption = 'Sales Shipment Header  Posting Date'; }
        field(8; "Sales Cr.Memo Posting Date"; Date) { Caption = 'Sales Cr.Memo Header Posting Date'; }
        field(9; "Document Type"; Enum "Item Ledger Document Type") { Caption = 'Document Type'; }

        field(10; "Customer Code"; Code[20]) { Caption = 'Customer Code'; }
        field(11; "Customer Description"; Text[100]) { Caption = 'Customer Description'; }
        field(12; "Customer Posting Group"; Code[20]) { Caption = 'Customer Posting Group'; }
        field(13; "Consignment Sales Flag"; Boolean) { Caption = 'Consignment Sales Flag'; }

        field(14; "Item Code"; Code[20]) { Caption = 'Item Code'; }
        field(15; "Item Description"; Text[100]) { Caption = 'Item Description'; }
        field(16; "Gen. Prod. Posting Group"; Code[20]) { Caption = 'Gen. Prod. Posting Group'; }
        field(17; "Category"; Code[20]) { Caption = 'Category'; }

        field(18; "Location Code"; Code[10]) { Caption = 'Location Code'; }
        field(19; "Location Description"; Text[100]) { Caption = 'Location Description'; }

        field(20; "Channel Code"; Code[20]) { Caption = 'Channel Code'; }
        field(21; "Business Code"; Code[20]) { Caption = 'Business'; }
        field(22; "Business Description"; Text[100]) { Caption = 'Business Description'; }

        field(23; "Brand"; Code[20]) { Caption = 'Brand'; }
        field(24; "Brand Sub Code"; Code[40]) { Caption = 'Brand (sub)'; }
        field(25; "Brand Description"; Text[100]) { Caption = 'Brand Description'; }

        field(26; "Line Code"; Code[20]) { Caption = 'Line'; }
        field(27; "Line Sub Code"; Code[60]) { Caption = 'Line (sub)'; }
        field(28; "Line Description"; Text[100]) { Caption = 'Line Description'; }

        field(29; "Sub Category Code"; Code[20]) { Caption = 'Sub Category'; }
        field(30; "Sub Category Description"; Text[100]) { Caption = 'Sub Category Description'; }

        field(31; "Feature 1 Code"; Code[20]) { Caption = 'Feature 1'; }
        field(32; "Feature 1 Sub Code"; Code[40]) { Caption = 'Feature 1 (sub)'; }
        field(33; "Feature 1 Description"; Text[100]) { Caption = 'Feature 1 Description'; }

        field(34; "Feature 2 Code"; Code[20]) { Caption = 'Feature 2'; }
        field(35; "Feature 2 Sub Code"; Code[60]) { Caption = 'Feature 2 (sub)'; }
        field(36; "Feature 2 Description"; Text[100]) { Caption = 'Feature 2 Description'; }

        field(37; "Retail Price"; Decimal) { Caption = 'Retail Price'; }
        field(38; "Consign Return"; Boolean) { Caption = 'Consign Return'; }

        field(39; "Entry Type"; Enum "Item Ledger Entry Type") { Caption = 'Entry Type'; }
        field(40; "Transaction Type"; Code[10]) { Caption = 'Transaction Type'; }
        field(41; "Quantity"; Decimal) { Caption = 'Quantity'; }
        field(42; "Invoiced Quantity"; Decimal) { Caption = 'Invoiced Quantity'; }

        // ★ 追加: 金額・VAT 関連 15 項目
        field(50; "VAT Amount"; Decimal) { Caption = 'VAT Amount'; }
        field(51; "Gross Amount (incl VAT)"; Decimal) { Caption = 'Gross Amount(incl VAT)'; }
        field(52; "Gross Amount (excl VAT)"; Decimal) { Caption = 'Gross Amount(excl VAT)'; }
        field(53; "Net Amount (incl VAT)"; Decimal) { Caption = 'Net Amount(incl VAT)'; }
        field(54; "Net Amount (excl VAT)"; Decimal) { Caption = 'Net Amount(excl VAT)'; }
        field(55; "Cost Amount (Actual)"; Decimal) { Caption = 'Cost Amount (Actual)'; }
        field(56; "VAT Amount Nav"; Decimal) { Caption = 'VAT Amount_Nav'; }

        field(57; "Gross Amount Consign (incl)"; Decimal) { Caption = 'Gross Amount(incl VAT)_Consignment'; }
        field(58; "Gross Amount Consign (excl)"; Decimal) { Caption = 'Gross Amount(excl VAT)_Consignment'; }
        field(59; "Net Amount Consign (incl)"; Decimal) { Caption = 'Net Amount(incl VAT)_Consignment'; }
        field(60; "Net Amount Consign (excl)"; Decimal) { Caption = 'Net Amount(excl VAT)_Consignment'; }

        field(61; "Gross Amount Credit (incl)"; Decimal) { Caption = 'Gross Amount(incl VAT)_Creadit'; }
        field(62; "Gross Amount Credit (excl)"; Decimal) { Caption = 'Gross Amount(excl VAT)_Creadit'; }
        field(63; "Net Amount Credit (incl)"; Decimal) { Caption = 'Net Amount(incl VAT)_Creadit'; }
        field(64; "Net Amount Credit (excl)"; Decimal) { Caption = 'Net Amount(excl VAT)_Creadit'; }
        field(65; "Division"; Text[30]) { Caption = 'Division'; }
        field(66; "Brand code"; Text[20]) { Caption = 'Brand code'; }


    }

    keys
    {
        // 1. 主キー（Primary Key）
        key(PK; "Entry No.")
        {
            Clustered = true;
        }

        // ★ 追加: ソート用セカンダリキー（これの定義で AL0254 警告が完全に消えます）
        key(SK_Division; "Division", "Entry No.")
        {
        }
    }
}
