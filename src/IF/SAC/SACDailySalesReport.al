page 95006 "SAC Daily Sales Report"
{
    PageType = API;
    APIPublisher = 'kose';
    APIGroup = 'kose';
    APIVersion = 'v1.0';
    EntityName = 'SACdailySalesReport';
    EntitySetName = 'SACdailySalesReports';

    SourceTable = "DailySalesBuffertable";
    SourceTableTemporary = true;
    ODataKeyFields = "Entry No.";
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(entryNo; Rec."Entry No.") { }

                field(sourceType; Rec."Source Type") { }

                field(billToCustomerNo; Rec."Bill-to Customer No.") { }
                field(billToName; Rec."Bill-to Name") { }
                field(postingDate; Rec."Posting Date") { }
                field(documentNo; Rec."Document No.") { }
                field(sellToCustomerNo; Rec."Sell-to Customer No.") { }
                field(sellToCustomerName; Rec."Sell-to Customer Name") { }
                field(totalSellingPrice; Rec."Total Selling Price") { }
                field(discount; Rec."Discount") { }
                field(totalAmount; Rec."Total Amount") { }
                field(vat; Rec."VAT") { }
                field(totalBeforeVat; Rec."Total Before VAT") { }
                field(cif; Rec."CIF") { }
                field(pctOfSalesTotal; Rec."Pct of Sales Total") { }
                field(amount; Rec."Amount") { }
                field(transactionType; Rec."Transaction Type") { }
                field(consignmentReturn; Rec."Consignment Return") { }
            }
        }
    }

    trigger OnOpenPage()
    begin
        PopulateHeaderData();
    end;

    local procedure PopulateHeaderData()
    var
        SalesInvHeader: Record "Sales Invoice Header";
        SalesInvLine: Record "Sales Invoice Line";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        TransShptHeader: Record "Transfer Shipment Header";
        ValueEntry: Record "Value Entry";
        NextEntryNo: Integer;
    begin
        NextEntryNo := 1;

        // --- 1. 売上請求書 (Invoice) ---
        SalesInvHeader.Reset();
        if SalesInvHeader.FindSet() then begin
            repeat
                Rec.Init();
                Rec."Entry No." := NextEntryNo;

                Rec."Source Type" := '01.Invoice';

                Rec."Bill-to Customer No." := SalesInvHeader."Bill-to Customer No.";
                Rec."Bill-to Name" := SalesInvHeader."Bill-to Name";
                Rec."Posting Date" := SalesInvHeader."Posting Date";
                Rec."Document No." := SalesInvHeader."No.";
                Rec."Sell-to Customer No." := SalesInvHeader."Sell-to Customer No.";
                Rec."Sell-to Customer Name" := SalesInvHeader."Sell-to Customer Name";

                SalesInvLine.Reset();
                SalesInvLine.SetRange("Document No.", SalesInvHeader."No.");
                SalesInvLine.SetRange(Type, SalesInvLine.Type::Item);
                SalesInvLine.CalcSums(SalesInvLine.Amount, SalesInvLine."Amount Including VAT", SalesInvLine."Line Discount Amount");

                ValueEntry.Reset();
                ValueEntry.SetRange("Document No.", SalesInvHeader."No.");
                ValueEntry.SetRange("Document Type", ValueEntry."Document Type"::"Sales Invoice");
                ValueEntry.SetRange("Item Ledger Entry Type", ValueEntry."Item Ledger Entry Type"::Sale);
                ValueEntry.CalcSums(ValueEntry."Cost Amount (Actual)");

                Rec."Total Selling Price" := SalesInvLine.Amount + SalesInvLine."Line Discount Amount";
                Rec."Discount" := SalesInvLine."Line Discount Amount";
                Rec."Total Amount" := SalesInvLine."Amount Including VAT";
                Rec."Total Before VAT" := SalesInvLine.Amount;
                Rec."CIF" := ValueEntry."Cost Amount (Actual)";
                Rec."Pct of Sales Total" := 0;
                Rec."Amount" := SalesInvLine.Amount;
                Rec."VAT" := SalesInvLine."Amount Including VAT" - SalesInvLine.Amount;
                Rec."Transaction Type" := '';
                Rec."Consignment Return" := false;

                if Rec."Amount" <> 0 then begin
                    Rec.Insert();
                    NextEntryNo += 1;
                end;
            until SalesInvHeader.Next() = 0;
        end;

        // --- 2. クレジットメモ (Crmemo) ---
        SalesCrMemoHeader.Reset();
        if SalesCrMemoHeader.FindSet() then begin
            repeat
                Rec.Init();
                Rec."Entry No." := NextEntryNo;

                Rec."Source Type" := '02.Crmemo';

                Rec."Bill-to Customer No." := SalesCrMemoHeader."Bill-to Customer No.";
                Rec."Bill-to Name" := SalesCrMemoHeader."Bill-to Name";
                Rec."Posting Date" := SalesCrMemoHeader."Posting Date";
                Rec."Document No." := SalesCrMemoHeader."No.";
                Rec."Sell-to Customer No." := SalesCrMemoHeader."Sell-to Customer No.";
                Rec."Sell-to Customer Name" := SalesCrMemoHeader."Sell-to Customer Name";

                SalesCrMemoLine.Reset();
                SalesCrMemoLine.SetRange("Document No.", SalesCrMemoHeader."No.");
                SalesCrMemoLine.SetRange(Type, SalesCrMemoLine.Type::Item);
                SalesCrMemoLine.CalcSums(SalesCrMemoLine.Amount, SalesCrMemoLine."Amount Including VAT", SalesCrMemoLine."Line Discount Amount");

                ValueEntry.Reset();
                ValueEntry.SetRange("Document No.", SalesCrMemoHeader."No.");
                ValueEntry.SetRange("Document Type", ValueEntry."Document Type"::"Sales Credit Memo");
                ValueEntry.SetRange("Item Ledger Entry Type", ValueEntry."Item Ledger Entry Type"::Sale);
                ValueEntry.CalcSums(ValueEntry."Cost Amount (Actual)");

                Rec."Total Selling Price" := -(SalesCrMemoLine.Amount + SalesCrMemoLine."Line Discount Amount");
                Rec."Discount" := -SalesCrMemoLine."Line Discount Amount";
                Rec."Total Amount" := -SalesCrMemoLine."Amount Including VAT";
                Rec."Total Before VAT" := -SalesCrMemoLine.Amount;
                Rec."CIF" := -ValueEntry."Cost Amount (Actual)";
                Rec."Pct of Sales Total" := 0;
                Rec."Amount" := -SalesCrMemoLine.Amount;
                Rec."VAT" := -(SalesCrMemoLine."Amount Including VAT" - SalesCrMemoLine.Amount);
                Rec."Transaction Type" := '';
                Rec."Consignment Return" := false;

                if Rec."Amount" <> 0 then begin
                    Rec.Insert();
                    NextEntryNo += 1;
                end;
            until SalesCrMemoHeader.Next() = 0;
        end;

        // --- 3. 拠点間移動 (Transfer) ---
        TransShptHeader.Reset();
        if TransShptHeader.FindSet() then begin
            repeat
                Rec.Init();
                Rec."Entry No." := NextEntryNo;

                Rec."Source Type" := '03.Transfer';

                Rec."Bill-to Customer No." := TransShptHeader."Transfer-from Code";
                Rec."Bill-to Name" := TransShptHeader."Transfer-from Name";
                Rec."Posting Date" := TransShptHeader."Posting Date";
                Rec."Document No." := TransShptHeader."No.";
                Rec."Sell-to Customer No." := TransShptHeader."Transfer-to Code";
                Rec."Sell-to Customer Name" := TransShptHeader."Transfer-to Name";

                Rec."Total Selling Price" := 0;
                Rec."Discount" := 0;
                Rec."Total Amount" := 0;
                Rec."Total Before VAT" := 0;
                Rec."CIF" := 0;
                Rec."Pct of Sales Total" := 0;
                Rec."Amount" := 0;
                Rec."VAT" := 0;
                Rec."Transaction Type" := 'Transfer'; // 元々16列目に入れていたものと同じ値になりますが念のため残しています
                Rec."Consignment Return" := false;

                Rec.Insert();
                NextEntryNo += 1;
            until TransShptHeader.Next() = 0;
        end;
    end;
}