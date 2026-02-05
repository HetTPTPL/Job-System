page 50612 "JAS Role Center Headline"
{
    ApplicationArea = All;
    Caption = 'JAS Role Center Headline';
    PageType = HeadlinePart;

    layout
    {
        area(Content)
        {
            field(HeadLineTxt1; HeadLineTxt1_Lbl)
            {
                ApplicationArea = all;
            }
            field(HeadLineTxt2_Lbl; HeadLineTxt2_Lbl)
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    DrillDownURLTxt: Label 'https://tripearltech.com/', Locked = True;
                begin
                    Hyperlink(DrillDownURLTxt)
                end;
            }
        }
    }

    var
        HeadLineTxt1_Lbl: Label 'Welcome to the Job Applicant System';
        HeadLineTxt2_Lbl: Label '<qualifier>Job Application System</qualifier><payload>This system is designed to support the <emphasize>Company Recruitment Process</emphasize>.</payload>';

}
