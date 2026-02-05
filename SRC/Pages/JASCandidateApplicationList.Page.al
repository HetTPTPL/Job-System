page 50608 "JAS Candidate Application List"
{
    ApplicationArea = All;
    Caption = 'Candidate Application List';
    PageType = List;
    SourceTable = "JAS Candidate Application";
    UsageCategory = Lists;
    CardPageId = "JAS Candidate Application Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field("First Name"; Rec."First Name")
                {
                    ToolTip = 'Specifies the value of the First Name field.', Comment = '%';
                }
                field("Last Name"; Rec."Last Name")
                {
                    ToolTip = 'Specifies the value of the Last Name field.', Comment = '%';
                }
                field(Gender; Rec.Gender)
                {
                    ToolTip = 'Specifies the value of the Gender field.', Comment = '%';
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ToolTip = 'Specifies the value of the Date of Birth field.', Comment = '%';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
                field("Applied Designation"; Rec."Applied Designation")
                {
                    ToolTip = 'Specifies the value of the Applied Designation field.', Comment = '%';
                }
                field("Vacancy No."; Rec."Vacancy No.")
                {
                    ToolTip = 'Specifies the value of the Vacancy No. field.', Comment = '%';
                }
            }
        }

        area(FactBoxes)
        {
            part("Attached Documents"; "Document Attachment Factbox")
            {
                ObsoleteTag = '25.0';
                ObsoleteState = Pending;
                ObsoleteReason = 'The "Document Attachment FactBox" has been replaced by "Doc. Attachment List Factbox", which supports multiple files upload.';
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = const(Database::"JAS Candidate Application"),
                            "No." = FIELD("No.");
            }
            part("Attached Documents List"; "Doc. Attachment List Factbox")
            {
                ApplicationArea = All;
                Caption = 'Documents';
                UpdatePropagation = Both;
                SubPageLink = "Table ID" = const(Database::"JAS Candidate Application"), "No." = field("No.");
            }

        }
    }

    actions
    {
        area(Processing)
        {
            action(ScheduleInterview)
            {
                Caption = 'Schedule Interview';
                Image = SplitChecks;
                ApplicationArea = All;
                ToolTip = 'Schedule Interview';

                trigger OnAction()
                var
                    Confirmed: Boolean;
                begin
                    if (Rec."First Best Day to Reach" = 0D) or (Rec."First Best Time to Reach" = 0T) then
                        Error('Please fill in "First Best Day to Reach" and "First Best Time to Reach" before scheduling.');

                    if Rec.Status = Rec.Status::"Interview Rounds" then
                        Error('Interview has already been scheduled for this candidate.');

                    Confirmed := Confirm('Do you want to schedule the first interview round for candidate %1?', false, Rec."First Name");
                    if not Confirmed then
                        exit;

                    Rec.Status := Rec.Status::"Interview Rounds";
                    Rec.Modify(true);
                    Message('Interview scheduled successfully. Candidate status updated to "Interview Rounds".');
                end;
            }
            action(NextRound)
            {
                ApplicationArea = all;
                Caption = 'Next Round';
                ToolTip = 'Move to the Next Round.';
                Image = NextRecord;
                trigger OnAction()
                var
                    Setup: Record "JAS Mgt Setup";
                    RoundsofInterview: Integer;
                    CurrentRound: Integer;

                begin
                    if not Setup.Get() then
                        exit;

                    RoundsofInterview := Setup."Interview Rounds";
                    CurrentRound := 0;

                    if Rec."First Remarks" <> '' then
                        CurrentRound := 1;
                    if Rec."Second Remarks" <> '' then
                        CurrentRound := 2;
                    if Rec."Third Remarks" <> '' then
                        CurrentRound := 3;
                    if Rec."Fourth Remarks" <> '' then
                        CurrentRound := 4;
                    if Rec."Fifth Remarks" <> '' then
                        CurrentRound := 5;

                    if CurrentRound >= RoundsofInterview then begin
                        Message('All interview rounds have been completed.');
                        exit;
                    end;

                    case CurrentRound of
                        0:
                            if Rec."First Remarks" = '' then
                                Error('Please fill the First remarks before proceeding.');
                        1:
                            if Rec."Second Remarks" = '' then
                                Error('Please fill the Second remarks before proceeding.');
                        2:
                            if Rec."Third Remarks" = '' then
                                Error('Please fill the Third remarks before proceeding.');
                        3:
                            if Rec."Fourth Remarks" = '' then
                                Error('Please fill the Fourth remarks before proceeding.');
                        4:
                            if Rec."Fifth Remarks" = '' then
                                Error('Please fill the Fifth remarks before proceeding.');
                    end;

                    exit;
                end;
            }
            action(Confirm)
            {
                ApplicationArea = all;
                Caption = 'Confirm';
                ToolTip = 'Confirm';
                Image = Confirm;
                trigger OnAction()
                var
                    EmployeeRec: Record Employee;
                    Setup: Record "JAS Mgt Setup";
                    NoSeriesMgt: Codeunit "No. Series";
                    EmpNo: Code[20];
                begin
                    if Rec.Status = Rec.Status::Selected then
                        Error('Applicant is already Selected.');

                    if Rec.Status = Rec.Status::Rejected then
                        Error('Applicant is already rejected.');

                    Setup.Get();
                    Setup.TestField("Vacancy Nos.");
                    EmployeeRec."No. Series" := Setup."Employee Nos.";
                    EmpNo := NoSeriesMgt.GetNextNo(Setup."Employee Nos.", WorkDate(), true);
                    EmployeeRec.Init();
                    EmployeeRec."No." := EmpNo;
                    EmployeeRec."First Name" := Rec."First Name";
                    EmployeeRec."Middle Name" := Rec."Middle Name";
                    EmployeeRec."Last Name" := Rec."Last Name";
                    EmployeeRec.Address := Rec.Address;
                    EmployeeRec."Job Title" := Rec."Applied Designation";
                    EmployeeRec."Phone No." := Rec."Contact No.";
                    EmployeeRec."E-Mail" := Rec."E-mail";
                    EmployeeRec.City := Rec.City;
                    EmployeeRec."Country/Region Code" := Rec."Country/Region Code";
                    EmployeeRec.Insert();

                    Rec.Status := Rec.Status::Selected;
                    Rec.Modify(true);
                    Message('Applicant is confirmed and converted as a Employee');
                    Page.Run(Page::"Employee Card", EmployeeRec);
                end;
            }
            action(Reject)
            {
                ApplicationArea = all;
                Caption = 'Reject';
                ToolTip = 'Reject';
                Image = Delete;

                trigger OnAction()
                var
                    Confirmed: Boolean;
                begin
                    if Rec.Status = Rec.Status::Selected then
                        Error('Candidate is already Selected and successfully completed all the runds of the Interview.');

                    Confirmed := Confirm('Are you sure you want to reject the candidate application for %1?', false, Rec."First Name");
                    if not Confirmed then
                        exit;

                    Rec.Status := Rec.Status::Rejected;
                    Rec.Modify(true);
                    Message('Candidate application for %1 has been rejected.', Rec."First Name");
                end;
            }
        }
        area(Promoted)
        {
            actionref(ScheduleInterview_Promoted; ScheduleInterview)
            {
            }
            actionref(Confirm_Promoted; Confirm)
            {
            }
            actionref(Reject_Promoted; Reject)
            {
            }
            actionref(NextRound_Promoted; NextRound)
            {
            }
        }
    }
}
