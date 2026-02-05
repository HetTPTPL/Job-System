page 50609 "JAS Candidate Application Card"
{
    Caption = 'Applicant Card';
    PageType = Card;
    SourceTable = "JAS Candidate Application";

    layout
    {
        area(Content)
        {
            group("Personal Information")
            {
                Caption = 'Personal Information';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                    ApplicationArea = all;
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
                        Setup.TestField("Candidate Application Nos.");

                        IsHandled := NoSeriesMgt.LookupRelatedNoSeries(
                            Setup."Candidate Application Nos.", Rec."No.", NewNo);

                        if IsHandled then begin
                            NewNo := NoSeriesMgt.GetNextNo(Setup."Candidate Application Nos.", WorkDate());
                            Rec."No." := NewNo;
                        end;
                    end;
                }
                field("First Name"; Rec."First Name")
                {
                    ToolTip = 'Specifies the value of the First Name field.', Comment = '%';
                    ApplicationArea = all;
                    ShowMandatory = true;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    ToolTip = 'Specifies the value of the Middle Name field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Last Name"; Rec."Last Name")
                {
                    ToolTip = 'Specifies the value of the Last Name field.', Comment = '%';
                    ApplicationArea = all;
                }
                field(Gender; Rec.Gender)
                {
                    ToolTip = 'Specifies the value of the Gender field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ToolTip = 'Specifies the value of the Date of Birth field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Marital Status"; Rec."Marital Status")
                {
                    ToolTip = 'Specifies the value of the Marital Status field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Vacancy No."; Rec."Vacancy No.")
                {
                    ToolTip = 'Specifies the value of the Vacancy No. field.', Comment = '%';
                    ApplicationArea = all;
                }

            }
            group("Contact & Address Info")
            {
                Caption = 'Contact & Address Info';
                field("Contact No."; Rec."Contact No.")
                {
                    ToolTip = 'Specifies the value of the Contact No. field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("E-mail "; Rec."E-mail")
                {
                    ToolTip = 'Specifies the value of the E-mail field.', Comment = '%';
                    ApplicationArea = all;
                }
                field(Address; Rec.Address)
                {
                    ToolTip = 'Specifies the value of the Address field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Address 2"; Rec."Address 2")
                {
                    ToolTip = 'Specifies the value of the Address 2 field.', Comment = '%';
                    ApplicationArea = all;
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the value of the City field.', Comment = '%';
                    ApplicationArea = all;
                }
                field(State; Rec.State)
                {
                    ToolTip = 'Specifies the value of the State field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ToolTip = 'Specifies the value of the Country/Region Code field.', Comment = '%';
                    ApplicationArea = all;
                }
            }
            group("Application Details")
            {
                Caption = 'Application Details';
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Applied Designation"; Rec."Applied Designation")
                {
                    ToolTip = 'Specifies the value of the Applied Designation field.', Comment = '%';
                    ApplicationArea = all;
                }
            }
            group("Professional Experience")
            {
                Caption = 'Professional Experience';
                field("Experienced "; Rec."Experienced")
                {
                    ToolTip = 'Specifies the value of the Experienced field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Company Name"; Rec."Company Name")
                {
                    ToolTip = 'Specifies the value of the Company Name field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Company Address"; Rec."Company Address")
                {
                    ToolTip = 'Specifies the value of the Company Address field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Company Experience"; Rec."Company Experience")
                {
                    ToolTip = 'Specifies the value of the Company Experience field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Current Designation"; Rec."Current Designation")
                {
                    ToolTip = 'Specifies the value of the Current Designation field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Total Experience in years"; Rec."Total Experience in years")
                {
                    ToolTip = 'Specifies the value of the Total Experience in years field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Current CTC"; Rec."Current CTC")
                {
                    ToolTip = 'Specifies the value of the Current CTC field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Expected CTC"; Rec."Expected CTC")
                {
                    ToolTip = 'Specifies the value of the Expected CTC field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Notice Period in Days"; Rec."Notice Period in Days")
                {
                    ToolTip = 'Specifies the value of the Notice Period in Days field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Manager No. "; Rec."Manager No.")
                {
                    ToolTip = 'Specifies the value of the Manager No. field.', Comment = '%';
                    ApplicationArea = all;
                }
            }
            group("Interview Round 1")
            {
                Caption = 'Interview Round 1';
                Visible = MaxInterviewRounds >= 1;

                field("First Responsible Interviewer"; Rec."First Responsible Interviewer")
                {
                    ToolTip = 'Specifies the value of the First Responsible Interviewer field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("First Res. Interviewer Name"; Rec."First Res. Interviewer Name")
                {
                    ToolTip = 'Specifies the value of the First Responsible Interviewer Name field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("First Interview Committee"; Rec."First Interview Committee")
                {
                    ToolTip = 'Specifies the value of the First Interview Committee field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("First Interview Committee Desc"; Rec."First Interview Committee Desc")
                {
                    ToolTip = 'Specifies the value of the First Interview Committee Description field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("First Interview Location"; Rec."First Interview Location")
                {
                    ToolTip = 'Specifies the value of the First Interview Location field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("First Remarks"; Rec."First Remarks")
                {
                    ToolTip = 'Specifies the value of the First Remarks field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("First Priority"; Rec."First Priority")
                {
                    ToolTip = 'Specifies the value of the First Priority field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("First Best Day to Reach"; Rec."First Best Day to Reach")
                {
                    ToolTip = 'Specifies the value of the First Best Day to Reach field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("First Best Time to Reach"; Rec."First Best Time to Reach")
                {
                    ToolTip = 'Specifies the value of the First Best Time to Reach field.', Comment = '%';
                    ApplicationArea = all;
                }
            }
            group("Interview Round 2")
            {
                Caption = 'Interview Round 2';
                Visible = MaxInterviewRounds >= 2;

                field("Second Responsible Interviewer"; Rec."Second Responsible Interviewer")
                {
                    ToolTip = 'Specifies the value of the Second Responsible Interviewer field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Second Respo. Interviewer Name"; Rec."Second Respo. Interviewer Name")
                {
                    ToolTip = 'Specifies the value of the Second Responsible Interviewer Name field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Second Interview Committee"; Rec."Second Interview Committee")
                {
                    ToolTip = 'Specifies the value of the Second Interview Committee field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Second Interview Committee Des"; Rec."Second Interview Committee Des")
                {
                    ToolTip = 'Specifies the value of the Second Interview Committee Description field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Second Interview Location"; Rec."Second Interview Location")
                {
                    ToolTip = 'Specifies the value of the Second Interview Location field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Second Remarks"; Rec."Second Remarks")
                {
                    ToolTip = 'Specifies the value of the Second Remarks field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Second Priority"; Rec."Second Priority")
                {
                    ToolTip = 'Specifies the value of the Second Priority field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Second Best Day to Reach"; Rec."Second Best Day to Reach")
                {
                    ToolTip = 'Specifies the value of the Second Best Day to Reach field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Second Best Time to Reach"; Rec."Second Best Time to Reach")
                {
                    ToolTip = 'Specifies the value of the Second Best Time to Reach field.', Comment = '%';
                    ApplicationArea = all;
                }
            }
            group("Interview Round 3")
            {
                Caption = 'Interview Round 3';
                Visible = MaxInterviewRounds >= 3;
                field("Third Responsible Interviewer"; Rec."Third Responsible Interviewer")
                {
                    ToolTip = 'Specifies the value of the Third Responsible Interviewer field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Third Respo Interviewer Name"; Rec."Third Respo Interviewer Name")
                {
                    ToolTip = 'Specifies the value of the Third Responsible Interviewer Name field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Third Interview Committee"; Rec."Third Interview Committee")
                {
                    ToolTip = 'Specifies the value of the Third Interview Committee field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Third Interview Committee Desc"; Rec."Third Interview Committee Desc")
                {
                    ToolTip = 'Specifies the value of the Third Interview Committee Description field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Third Interview Location"; Rec."Third Interview Location")
                {
                    ToolTip = 'Specifies the value of the Third Interview Location field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Third Remarks"; Rec."Third Remarks")
                {
                    ToolTip = 'Specifies the value of the Third Remarks field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Third Priority"; Rec."Third Priority")
                {
                    ToolTip = 'Specifies the value of the Third Priority field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Third Best Day to Reach"; Rec."Third Best Day to Reach")
                {
                    ToolTip = 'Specifies the value of the Third Best Day to Reach field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Third Best Time to Reach"; Rec."Third Best Time to Reach")
                {
                    ToolTip = 'Specifies the value of the Third Best Time to Reach field.', Comment = '%';
                    ApplicationArea = all;
                }
            }
            group("Interview Round 4")
            {
                Caption = 'Interview Round 4';
                Visible = MaxInterviewRounds >= 4;
                field("Fourth Responsible Interviewer"; Rec."Fourth Responsible Interviewer")
                {
                    ToolTip = 'Specifies the value of the Fourth Responsible Interviewer field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fourth Respo Interviewer Name"; Rec."Fourth Respo Interviewer Name")
                {
                    ToolTip = 'Specifies the value of the Fourth Responsible Interviewer Name field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fourth Interview Committee"; Rec."Fourth Interview Committee")
                {
                    ToolTip = 'Specifies the value of the Fourth Interview Committee field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fourth Interview Committee Des"; Rec."Fourth Interview Committee Des")
                {
                    ToolTip = 'Specifies the value of the Fourth Interview Committee Description field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fourth Interview Location"; Rec."Fourth Interview Location")
                {
                    ToolTip = 'Specifies the value of the Fourth Interview Location field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fourth Remarks"; Rec."Fourth Remarks")
                {
                    ToolTip = 'Specifies the value of the Fourth Remarks field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fourth Priority"; Rec."Fourth Priority")
                {
                    ToolTip = 'Specifies the value of the Fourth Priority field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fourth Best Day to Reach"; Rec."Fourth Best Day to Reach")
                {
                    ToolTip = 'Specifies the value of the Fourth Best Day to Reach field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fourth Best Time to Reach"; Rec."Fourth Best Time to Reach")
                {
                    ToolTip = 'Specifies the value of the Fourth Best Time to Reach field.', Comment = '%';
                    ApplicationArea = all;
                }
            }
            group("Interview Round 5")
            {
                Caption = 'Interview Round 5';
                Visible = MaxInterviewRounds >= 5;
                field("Fifth Responsible Interviewer"; Rec."Fifth Responsible Interviewer")
                {
                    ToolTip = 'Specifies the value of the Fifth Responsible Interviewe field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fifth Respo Interviewer Name"; Rec."Fifth Respo Interviewer Name")
                {
                    ToolTip = 'Specifies the value of the Fifth Responsible Interviewer Name field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fifth Interview Committee"; Rec."Fifth Interview Committee")
                {
                    ToolTip = 'Specifies the value of the Fifth Interview Committee field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fifth Interview Committee Desc"; Rec."Fifth Interview Committee Desc")
                {
                    ToolTip = 'Specifies the value of the Fifth Interview Committee Description field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fifth Interview Location"; Rec."Fifth Interview Location")
                {
                    ToolTip = 'Specifies the value of the Fifth Interview Location field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fifth Remarks"; Rec."Fifth Remarks")
                {
                    ToolTip = 'Specifies the value of the Fifth Remarks field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fifth Priority"; Rec."Fifth Priority")
                {
                    ToolTip = 'Specifies the value of the Fifth Priority field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fifth Best Day to Reach"; Rec."Fifth Best Day to Reach")
                {
                    ToolTip = 'Specifies the value of the Fifth Best Day to Reach field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Fifth Best Time to Reach"; Rec."Fifth Best Time to Reach")
                {
                    ToolTip = 'Specifies the value of the Fifth Best Time to Reach field.', Comment = '%';
                    ApplicationArea = all;
                }
            }
        }

        area(FactBoxes)
        {
            part("Profile Photo"; "JAS Profile Photo")
            {
                Caption = 'Profile Photo';
                ApplicationArea = all;
                SubPageLink = "No." = field("No.");
            }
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
            action(Email)
            {
                ApplicationArea = All;
                Caption = 'Send Email';
                Image = Email;
                ToolTip = 'Send an email to this Candidate.';

                trigger OnAction()
                var
                    TempEmailItem: Record "Email Item" temporary;
                    EmailScenario: Enum "Email Scenario";
                begin
                    TempEmailItem.AddSourceDocument(Database::"JAS Candidate Application", Rec.SystemId);
                    TempEmailitem."Send to" := Rec."E-mail";
                    TempEmailItem.Send(false, EmailScenario::Default);
                end;
            }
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
            actionref(Email_Promoted; Email)
            {
            }
        }
    }
    trigger OnOpenPage()
    begin
        if Setup.Get() then
            MaxInterviewRounds := Setup."Interview Rounds";
    end;


    var
        Setup: Record "JAS Mgt Setup";
        MaxInterviewRounds: Integer;

}
