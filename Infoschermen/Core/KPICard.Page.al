Page 60001 "PTE KPI Card"
{
    PageType = Card;
    SourceTable = "PTE KPI Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    ApplicationArea = Basic;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic;
                }
                field("Codeunit ID"; Rec."Codeunit ID")
                {
                    ApplicationArea = Basic;
                }
                field("Resp. Center"; Rec."Resp. Center")
                {
                    ApplicationArea = Basic;
                }
                field(Frequence; Rec.Frequence)
                {
                    ApplicationArea = Basic;
                }
                field(Sorting; Rec.Sorting)
                {
                    ApplicationArea = Basic;
                }
                field(Explanation; Rec.Explanation)
                {
                    ApplicationArea = Basic;
                    MultiLine = true;
                }
                field(Monday; Rec.Monday)
                {
                    ApplicationArea = Basic;
                }
                field(Tuesday; Rec.Tuesday)
                {
                    ApplicationArea = Basic;
                }
                field(Wednesday; Rec.Wednesday)
                {
                    ApplicationArea = Basic;
                }
                field(Thursday; Rec.Thursday)
                {
                    ApplicationArea = Basic;
                }
                field(Friday; Rec.Friday)
                {
                    ApplicationArea = Basic;
                }
                field(Saturday; Rec.Saturday)
                {
                    ApplicationArea = Basic;
                }
                field(Sunday; Rec.Sunday)
                {
                    ApplicationArea = Basic;
                }
                field(Protected; Rec.Protected)
                {
                    ApplicationArea = Basic;
                }
                field(Services; Rec.Services)
                {
                    ApplicationArea = Basic;
                }
            }
            part(Lines; "PTE KPI Subform")
            {
                Caption = 'Regels';
                SubPageLink = "KPI Code" = field(Code);
            }
            group(Columns)
            {
                Caption = 'Columns';
                field("Kolom 1"; Rec."Kolom 1")
                {
                    ApplicationArea = Basic;
                    Importance = Promoted;
                }
                field("Kolom 2"; Rec."Kolom 2")
                {
                    ApplicationArea = Basic;
                    Importance = Promoted;
                }
                field("Kolom 3"; Rec."Kolom 3")
                {
                    ApplicationArea = Basic;
                    Importance = Promoted;
                }
                field("Kolom 4"; Rec."Kolom 4")
                {
                    ApplicationArea = Basic;
                    Importance = Promoted;
                }
                field("Kolom 5"; Rec."Kolom 5")
                {
                    ApplicationArea = Basic;
                    Importance = Promoted;
                }
                field("Kolom 6"; Rec."Kolom 6")
                {
                    ApplicationArea = Basic;
                }
                field("Kolom 7"; Rec."Kolom 7")
                {
                    ApplicationArea = Basic;
                }
                field("Kolom 8"; Rec."Kolom 8")
                {
                    ApplicationArea = Basic;
                }
            }
            group("Columns (Continued)")
            {
                Caption = 'Columns (Continued)';
                field("Kolom 9"; Rec."Kolom 9")
                {
                    ApplicationArea = Basic;
                    Importance = Promoted;
                }
                field("Kolom 10"; Rec."Kolom 10")
                {
                    ApplicationArea = Basic;
                    Importance = Promoted;
                }
                field("Kolom 11"; Rec."Kolom 11")
                {
                    ApplicationArea = Basic;
                    Importance = Promoted;
                }
                field("Kolom 12"; Rec."Kolom 12")
                {
                    ApplicationArea = Basic;
                    Importance = Promoted;
                }
                field("Kolom 13"; Rec."Kolom 13")
                {
                    ApplicationArea = Basic;
                    Importance = Promoted;
                }
                field("Kolom 14"; Rec."Kolom 14")
                {
                    ApplicationArea = Basic;
                }
                field("Kolom 15"; Rec."Kolom 15")
                {
                    ApplicationArea = Basic;
                }
                field("Kolom 16"; Rec."Kolom 16")
                {
                    ApplicationArea = Basic;
                }
                field("Kolom 17"; Rec."Kolom 17")
                {
                    ApplicationArea = Basic;
                }
                field("Kolom 18"; Rec."Kolom 18")
                {
                    ApplicationArea = Basic;
                }
                field("Kolom 19"; Rec."Kolom 19")
                {
                    ApplicationArea = Basic;
                }
                field("Kolom 20"; Rec."Kolom 20")
                {
                    ApplicationArea = Basic;
                }
                field("Kolom 21"; Rec."Kolom 21")
                {
                    ApplicationArea = Basic;
                }
                field("Kolom 22"; Rec."Kolom 22")
                {
                    ApplicationArea = Basic;
                }
            }
            group(Options)
            {
                Caption = 'Options';
                field("Test E-mail"; Rec."Test E-mail")
                {
                    ApplicationArea = Basic;
                    Importance = Promoted;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = Basic;
                    Importance = Promoted;
                }
                field(Company; Rec.Company)
                {
                    ApplicationArea = Basic;
                    Importance = Promoted;
                }
                field("Descending"; Rec.Descending)
                {
                    ApplicationArea = Basic;
                    Importance = Promoted;
                }
                field("Use Description"; Rec."Use Description")
                {
                    ApplicationArea = Basic;
                    Importance = Promoted;
                }
                field("Trip Type"; Rec."Trip Type")
                {
                    ApplicationArea = Basic;
                }
                field("Filter Code 1"; Rec."Filter Code 1")
                {
                    ApplicationArea = Basic;
                }
                field("Filter Code 2"; Rec."Filter Code 2")
                {
                    ApplicationArea = Basic;
                }
                field("Planning Code"; Rec."Planning Code")
                {
                    ApplicationArea = Basic;
                }
                field(Test; Rec.Test)
                {
                    ApplicationArea = Basic;
                }
                field("Show in List"; Rec."Show in List")
                {
                    ApplicationArea = Basic;
                }
                field(Stylesheet; Rec.Stylesheet)
                {
                    ApplicationArea = Basic;
                }
                field(Refreshrate; Rec.Refreshrate)
                {
                    ApplicationArea = Basic;
                }
                field("IT Message"; Rec."IT Message")
                {
                    ApplicationArea = Basic;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(CreateValues)
            {
                ApplicationArea = Basic;
                Caption = 'Create Values';
                Image = CreateLedgerBudget;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'F9';

                trigger OnAction()
                begin
                    Rec.GenerateValues;
                    Rec.Modify;
                end;
            }
            action("Send Test Email")
            {
                ApplicationArea = Basic;
                Caption = 'Send Test Email';
                Image = MailAttachment;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.SendEmail;
                end;
            }
        }
    }
}

