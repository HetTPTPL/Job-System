page 50602 "JAS Managment Setup"
{
    ApplicationArea = All;
    Caption = 'Job Applicant Setup';
    PageType = Card;
    UsageCategory = Administration;
    SourceTable = "JAS Mgt Setup";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Primary Key"; Rec."Primary Key")
                {
                    ToolTip = 'Specifies the value of the Primary Key field.', Comment = '%';
                    ApplicationArea = all;
                    Visible = false;
                    Editable = false;
                }
                field("Candidate Application Nos."; Rec."Candidate Application Nos.")
                {
                    ToolTip = 'Specifies the value of the Candidate Application Nos. field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Vacancy Nos."; Rec."Vacancy Nos.")
                {
                    ToolTip = 'Specifies the value of the Vacancy Nos. field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Training Application Nos."; Rec."Training Application Nos.")
                {
                    ToolTip = 'Specifies the value of the Training Application Nos. field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Employee Nos."; Rec."Employee Nos.")
                {
                    ToolTip = 'Specifies the value of the Employee Nos. field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Interview Rounds"; Rec."Interview Rounds")
                {
                    ToolTip = 'Specifies the value of the Interview Rounds field.', Comment = '%';
                    ApplicationArea = all;
                }
            }
        }
    }

    trigger OnOpenPage()
    var 
        Setup: Record "JAS Mgt Setup";
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
        Setup := Rec;
    end;
}
