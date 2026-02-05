page 50613 "JAS Overview Cue"
{
    Caption = 'Overview';
    PageType = CardPart;
    SourceTable = "JAS Cue Overview";

    layout
    {
        area(Content)
        {
            cuegroup(General)
            {
                ShowCaption = false;
                CuegroupLayout = Wide;
                field("Total Candidates"; Rec."Total Candidates")
                {
                    ToolTip = 'Specifies the value of the Total Candidates field.', Comment = '%';
                    ApplicationArea = all;
                    DrillDownPageId = "JAS Candidate Application List";
                    Caption = 'Total Candidates';
                }
                field("Total Vacancy"; Rec."Total Vacancy")
                {
                    ToolTip = 'Specifies the value of the Total Vacancy field.', Comment = '%';
                    ApplicationArea = all;
                    DrillDownPageId = "JAS Vacancy List";
                    Caption = 'Total Vacancy';
                }
            }
            cuegroup("Job Applicant System Candidate Status")
            {
                field("In Interview Round"; Rec."In Interview Round")
                {
                    ToolTip = 'Specifies the value of the In Interview Round field.', Comment = '%';
                    ApplicationArea = all;
                    Caption = 'In Interview Round';
                    DrillDownPageId = "JAS Candidate Application List";
                }
                field(Open; Rec.Open)
                {
                    ToolTip = 'Specifies the value of the Open field.', Comment = '%';
                    ApplicationArea = all;
                    Caption = 'Open';
                    DrillDownPageId = "JAS Candidate Application List";
                }
                field(Rejected; Rec.Rejected)
                {
                    ToolTip = 'Specifies the value of the Rejected field.', Comment = '%';
                    ApplicationArea = all;
                    Caption = 'Rejected';
                    DrillDownPageId = "JAS Candidate Application List";
                }
                field(Selected; Rec.Selected)
                {
                    ToolTip = 'Specifies the value of the Selected field.', Comment = '%';
                    ApplicationArea = all;
                    Caption = 'Selected';
                    DrillDownPageId = "JAS Candidate Application List";
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
            Commit();
        end;
    end;
}
