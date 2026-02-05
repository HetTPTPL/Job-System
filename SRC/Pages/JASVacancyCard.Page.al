page 50606 "JAS Vacancy Card"
{
    Caption = 'Vacancy Card';
    PageType = Card;
    SourceTable = "JAS Vacancy";
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {

            group("General Information")
            {
                Caption = 'General Information';
                Editable = IsEditable;

                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                    ApplicationArea = All;
                    ShowMandatory = true;

                    trigger OnAssistEdit()
                    var
                        Setup: Record "JAS Mgt Setup";
                        NoSeriesMgt: Codeunit "No. Series";
                        NewNo: Code[20];
                        IsHandled: Boolean;
                    begin
                        if not Setup.Get() then
                            exit;
                        Setup.TestField("Vacancy Nos.");

                        IsHandled := NoSeriesMgt.LookupRelatedNoSeries(
                            Setup."Vacancy Nos.", Rec."No.", NewNo);

                        if IsHandled then begin
                            NewNo := NoSeriesMgt.GetNextNo(Setup."Vacancy Nos.", WorkDate());
                            Rec."No." := NewNo;
                        end;
                    end;
                }
                field("Opening Date"; Rec."Opening Date")
                {
                    ToolTip = 'Specifies the value of the Opening Date field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Designation"; Rec."Designation")
                {
                    ToolTip = 'Specifies the value of the Designation field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("No. of Vacancy"; Rec."No. of Vacancy")
                {
                    ToolTip = 'Specifies the value of the No. of Vacancy field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Description"; Rec."Description")
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                    ApplicationArea = All;
                    StyleExpr = statusStyle;
                    Style = Favorable;
                    trigger OnValidate()
                    begin
                        if Rec.Status = Rec.Status::Open then
                            StatusStyle := 'Favorable'
                        else
                            if Rec.Status = Rec.Status::Close then
                                StatusStyle := 'Unfavorable';
                    end;

                }
            }
            group("Department Details")
            {
                Caption = 'Department Details';
                Editable = IsEditable;

                field("Department Code"; Rec."Department Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Department Code field.', Comment = '%';
                    LookupPageId = "JAS Department List";
                }
                field("Responsible Person"; Rec."Responsible Person")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Responsible Person field.', Comment = '%';
                }
            }
            group(Compensation)
            {
                Caption = 'Compensation';
                Editable = IsEditable;


                field("Budgeted CTC"; Rec."Budgeted CTC")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Budgeted CTC field.', Comment = '%';
                }
                field("Expected Onboard Date"; Rec."Expected Onboard Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Expected Onboard Date field.', Comment = '%';
                }
            }
            group("Experience & Skills")
            {
                Caption = 'Experience & Skills';
                Editable = IsEditable;

                field("Required Skill"; Rec."Required Skill")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Required Skill field.', Comment = '%';
                }
                field("Required Experienced"; Rec."Required Experienced")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Required Experienced field.', Comment = '%';
                }
                field("Experience (No. of yrs)"; Rec."Experience (No. of yrs)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Experience (No. of yrs) field.', Comment = '%';
                }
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
        statusStyle: Text;
}