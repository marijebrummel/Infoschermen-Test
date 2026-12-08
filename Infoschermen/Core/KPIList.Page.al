Page 60000 "PTE KPI List"
{
    CardPageID = "PTE KPI Card";
    PageType = List;
    SourceTable = "PTE KPI Header";
    ApplicationArea = Basic;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1100084000)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = Basic;
                }
                field("Filter Code 1"; Rec."Filter Code 1")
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
                field("Show in List"; Rec."Show in List")
                {
                    ApplicationArea = Basic;
                }
                field(Test; Rec.Test)
                {
                    ApplicationArea = Basic;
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
                field(Services; Rec.Services)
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

