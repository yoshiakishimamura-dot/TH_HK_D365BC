table 95005 "DailySalesBuffertable"
{
    TableType = Temporary;

    fields
    {
        field(1; "Entry No."; Integer) { }
        field(2; "Bill-to Customer No."; Code[20]) { }
        field(3; "Bill-to Name"; Text[100]) { }
        field(4; "Posting Date"; Date) { }
        field(5; "Document No."; Code[20]) { }
        field(6; "Sell-to Customer No."; Code[20]) { }
        field(7; "Sell-to Customer Name"; Text[100]) { }
        field(8; "Total Selling Price"; Decimal) { }
        field(9; "Discount"; Decimal) { }
        field(10; "Total Amount"; Decimal) { }
        field(11; "VAT"; Decimal) { }
        field(12; "Total Before VAT"; Decimal) { }
        field(13; "CIF"; Decimal) { }
        field(14; "Pct of Sales Total"; Decimal) { }
        field(15; "Amount"; Decimal) { }
        field(16; "Transaction Type"; Code[20]) { }
        field(17; "Consignment Return"; Boolean) { }
        field(18; "Source Type"; Text[20]) { }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}