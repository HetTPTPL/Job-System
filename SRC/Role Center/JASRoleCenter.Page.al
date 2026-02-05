page 50611 "JAS Role Center"
{
    ApplicationArea = All;
    Caption = 'JAS Role Center';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(Headline; "JAS Role Center Headline")
            {
                ApplicationArea = all;
            }
            part(Cues; "JAS Overview Cue")
            {
                ApplicationArea = all;
            }
        }
    }
    
    actions
    {
        area(Sections)
        {
            group("Job Applicant System")
            {
                action("Job Applicant Mgt. Setup")
                {
                    ApplicationArea = all;
                    Caption = 'Job Applicant Mgt. Setup';
                    ToolTip = 'Job Applicant Mgt. Setup';
                    RunObject = page "JAS Managment Setup";
                }
                action(Vacancy)
                {
                    ApplicationArea = all;
                    Caption = 'Vacancy';
                    ToolTip = 'Vacancy';
                    RunObject = page "JAS Vacancy List";
                }
                action("Candidate Application")
                {
                    ApplicationArea = all;
                    Caption = 'Candidate Application';
                    ToolTip = 'Candidate Application';
                    RunObject = page "JAS Candidate Application List";
                }
                action(Designation)
                {
                    ApplicationArea = all;
                    Caption = 'Designation';
                    ToolTip = 'Designation';
                    RunObject = page "JAS Designation";
                }
                action("Interview Committee")
                {
                    ApplicationArea = all;
                    Caption = 'Interview Committee';
                    ToolTip = 'Interview Committee';
                    RunObject = page "JAS Interview Commitee";
                }
                action("Interview Location")
                {
                    ApplicationArea = all;
                    Caption = 'Interview Location';
                    ToolTip = 'Interview Location';
                    RunObject = page "JAS Interview Location";
                }
                action("Training Application")
                {
                    ApplicationArea = all;
                    Caption = 'Training Application';
                    ToolTip = 'Training Application';
                    RunObject = page "JAS Training Application List";
                }
                action(Qualification)
                {
                    ApplicationArea = all;
                    Caption = 'Qualification';
                    ToolTip = 'Qualification';
                    RunObject = page "JAS Qualification List";
                }
            }
        }

        area(Embedding)
        {
            action(Designation_Emb)
            {
                ApplicationArea = all;
                Caption = 'Designation';
                ToolTip = 'Designation';
                RunObject = page "JAS Designation";
            }
            action(Vacancy_Emb)
            {
                ApplicationArea = all;
                Caption = 'Vacancy';
                ToolTip = 'Vacancy';
                RunObject = page "JAS Vacancy List";
            }
        }
        area(Creation)
        {
            action(Vacancy_CRE)
            {
                ApplicationArea = all;
                Caption = 'Vacancy';
                ToolTip = 'Vacancy';
                RunObject = page "JAS Vacancy Card";
                RunPageMode = Create;
            }
            action("Candidate Application CRE")
            {
                ApplicationArea = all;
                Caption = 'Candidate Application';
                ToolTip = 'Candidate Application';
                RunObject = page "JAS Candidate Application Card";
                RunPageMode = Create;
            }
            action(Designation_CRE)
            {
                ApplicationArea = all;
                Caption = 'Designation';
                ToolTip = 'Designation';
                RunObject = page "JAS Designation";
                RunPageMode = Create;
            }
            action("Interview Committee CRE")
            {
                ApplicationArea = all;
                Caption = 'Interview Committee';
                ToolTip = 'Interview Committee';
                RunObject = page "JAS Interview Commitee";
                RunPageMode = Create;
            }
            action("Interview Location CRE")
            {
                ApplicationArea = all;
                Caption = 'Interview Location';
                ToolTip = 'Interview Location';
                RunObject = page "JAS Interview Location";
                RunPageMode = Create;
            }
            action("Training Application CRE")
            {
                ApplicationArea = all;
                Caption = 'Training Application';
                ToolTip = 'Training Application';
                RunObject = page "JAS Training Application Card";
                RunPageMode = Create;
            }
            action(Qualification_CRE)
            {
                ApplicationArea = all;
                Caption = 'Qualification';
                ToolTip = 'Qualification';
                RunObject = page "JAS Qualification List";
                RunPageMode = Create;
            }
        }

        area(Processing)
        {
            action("Job Applicant Mgt. Setup Pro")
            {
                ApplicationArea = all;
                Caption = 'Job Applicant Mgt. Setup';
                ToolTip = 'Job Applicant Mgt. Setup';
                RunObject = page "JAS Managment Setup";
            }
            action(Vacancy_Pro)
            {
                ApplicationArea = all;
                Caption = 'Vacancy';
                ToolTip = 'Vacancy';
                RunObject = page "JAS Vacancy List";
            }
            action("Interview Committee Pro")
            {
                ApplicationArea = all;
                Caption = 'Interview Committee';
                ToolTip = 'Interview Committee';
                RunObject = page "JAS Interview Commitee";
            }
        }
    }
}

profile "Job Applicant System"
{
    ProfileDescription = 'Job Applicant System';
    RoleCenter = "JAS Role Center";
    Caption = 'Job Applicant System';
}