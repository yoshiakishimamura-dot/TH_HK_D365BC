page 95003 "SACGLAccount"
{
    PageType = API;
    Caption = 'GL Accounts API';

    // APIのエンドポイントURLを構成するプロパティ
    APIPublisher = 'kose';
    APIGroup = 'kose';
    APIVersion = 'v1.0';
    EntityName = 'SACGLAccount';
    EntitySetName = 'SACGLAccount';

    // データソースとなるテーブル
    SourceTable = "G/L Account";
    DelayedInsert = true;

    // APIのプライマリキーとしてSystemId（GUID）を使用するのがベストプラクティスです
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                // APIのレスポンスに含まれるフィールド
                field(id; Rec.SystemId)
                {
                    Caption = 'Id';
                    ApplicationArea = All;
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ApplicationArea = All;
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                    ApplicationArea = All;
                }
                field(accountType; Rec."Account Type")
                {
                    Caption = 'Account Type';
                    ApplicationArea = All;
                }
                field(incomeBalance; Rec."Income/Balance")
                {
                    Caption = 'Income/Balance';
                    ApplicationArea = All;
                }
                field(directPosting; Rec."Direct Posting")
                {
                    Caption = 'Direct Posting';
                    ApplicationArea = All;
                }
                field(blocked; Rec.Blocked)
                {
                    Caption = 'Blocked';
                    ApplicationArea = All;
                }
            }
        }
    }
}