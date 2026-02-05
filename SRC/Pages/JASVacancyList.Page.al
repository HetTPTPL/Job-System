page 50600 "JAS Vacancy List"
{
    ApplicationArea = All;
    Caption = 'Vacancy List';
    PageType = List;
    AdditionalSearchTerms = 'Vac';
    SourceTable = "JAS Vacancy";
    UsageCategory = Lists;
    CardPageId = "JAS Vacancy Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                Editable = IsEditable;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Opening Date"; Rec."Opening Date")
                {
                    ToolTip = 'Specifies the value of the Opening Date field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Designation"; Rec."Designation")
                {
                    ToolTip = 'Specifies the value of the Designation field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("No. of Vacancy"; Rec."No. of Vacancy")
                {
                    ToolTip = 'Specifies the value of the No. of Vacancy field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Department Code"; Rec."Department Code")
                {
                    ToolTip = 'Specifies the value of the Department Code field.', Comment = '%';
                    ApplicationArea = all;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                    ApplicationArea = all;
                    StyleExpr = StatusStyle;
                    Style = Favorable;
                }
            }
        }
        area(FactBoxes)
        {
            part(CandidateApplications; "JAS Candidate App ListPart")
            {
                ApplicationArea = All;
                SubPageLink = "Vacancy No." = FIELD("No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(CloseVacancy)
            {
                Caption = 'Close Vacancy';
                Image = Close;
                ApplicationArea = All;
                ToolTip = 'Close Vacancy';
                Enabled = Rec.Status = Rec.Status::Open;
                trigger OnAction()
                var
                    ConfirmClose: Boolean;
                begin
                    if Rec.Status = Rec.Status::Close then
                        Error('This vacancy is already closed.');

                    ConfirmClose := Confirm('Do you want to close this vacancy?');
                    if ConfirmClose then begin
                        Rec.Status := Rec.Status::Close;
                        Rec.Modify(true);
                        CurrPage.Update();
                    end;
                end;
            }

            action(ReopenVacancy)
            {
                Caption = 'Re-open Vacancy';
                Image = New;
                ApplicationArea = All;
                ToolTip = 'Re-Open Vacancy';
                Enabled = Rec.Status = Rec.Status::Close;

                trigger OnAction()
                var
                    Setup: Record "JAS Mgt Setup";
                    NewVacancy: Record "JAS Vacancy";
                    NoSeriesMgt: Codeunit "No. Series";
                    NewNo: Code[20];
                begin
                    Setup.Get();
                    Setup.TestField("Vacancy Nos.");
                    NewNo := NoSeriesMgt.GetNextNo(Setup."Vacancy Nos.", WorkDate(), true);
                    NewVacancy.Init();
                    NewVacancy.TransferFields(Rec, true);
                    NewVacancy."No." := NewNo;
                    NewVacancy.Status := NewVacancy.Status::Open;
                    NewVacancy.Insert();
                end;
            }
        }

        area(Promoted)
        {
            actionref(CloseVacancy_promoted; CloseVacancy)
            {
            }
            actionref(ReopenVacancy_promoted; ReopenVacancy)
            {
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IsEditable := Rec.Status <> Rec.Status::Close;
    end;

    trigger OnAfterGetRecord()
    begin
        if Rec.Status = Rec.Status::Open then
            StatusStyle := 'Favorable'
        else
            if Rec.Status = Rec.Status::Close then
                StatusStyle := 'Unfavorable';
    end;

    var
        IsEditable: Boolean;
        StatusStyle: Text;

}
