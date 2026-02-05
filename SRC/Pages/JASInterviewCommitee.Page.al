page 50603 "JAS Interview Commitee"
{
    ApplicationArea = All;
    Caption = 'Interview Commitee';
    PageType = List;
    SourceTable = "JAS Interview Committee";
    UsageCategory = Lists;
    

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the value of the Code field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Committee Name"; Rec."Committee Name")
                {
                    ToolTip = 'Specifies the value of the Committee Name field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Interviewer 1"; Rec."Interviewer 1")
                {
                    ToolTip = 'Specifies the value of the Interviewer 1 field.', Comment = '%';
                    ApplicationArea = all;
                    LookupPageId = "Employee List";
                    ShowMandatory = true;
                }
                field("Interviewer 2"; Rec."Interviewer 2")
                {
                    ToolTip = 'Specifies the value of the Interviewer 2 field.', Comment = '%';
                    ApplicationArea = all;
                    LookupPageId = "Employee List";
                    ShowMandatory = true;
                }
                field("Interviewer 3"; Rec."Interviewer 3")
                {
                    ToolTip = 'Specifies the value of the Interviewer 3 field.', Comment = '%';
                    ApplicationArea = all;
                    LookupPageId = "Employee List";
                    ShowMandatory = true;
                }
            }
        }
    }
}
