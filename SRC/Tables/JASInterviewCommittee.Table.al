table 50605 "JAS Interview Committee"
{
    Caption = 'JAS Interview Committee';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(2; "Committee Name"; Text[50])
        {
            Caption = 'Committee Name';
        }
        field(3; "Interviewer 1"; Code[20])
        {
            Caption = 'Interviewer 1';
            TableRelation = Employee;
        }
        field(4; "Interviewer 2"; Code[20])
        {
            Caption = 'Interviewer 2';
            TableRelation = Employee;
        }
        field(5; "Interviewer 3"; Code[20])
        {
            Caption = 'Interviewer 3';
            TableRelation = Employee;
        }
    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
