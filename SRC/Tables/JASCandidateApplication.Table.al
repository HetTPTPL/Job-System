table 50603 "JAS Candidate Application"
{
    Caption = 'JAS Candidate Applicatio';
    DataClassification = ToBeClassified;
    DataCaptionFields = "No.", "First Name";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "First Name"; Text[30])
        {
            Caption = 'First Name';
        }
        field(3; "Middle Name"; Text[30])
        {
            Caption = 'Middle Name';
        }
        field(4; "Last Name"; Text[30])
        {
            Caption = 'Last Name';
        }
        field(5; "Vacancy No."; Code[20])
        {
            Caption = 'Vacancy No.';
            TableRelation = "JAS Vacancy";
        }
        field(6; Gender; enum "JAS Application Gender")
        {
            Caption = 'Gender';
        }
        field(7; "Date of Birth"; Date)
        {
            Caption = 'Date of Birth';
        }
        field(8; "Marital Status"; enum "JAS Marital Status")
        {
            Caption = 'Marital Status ';
        }
        field(9; Status; enum "JAS Application Status")
        {
            Caption = 'Status';
        }
        field(10; "Contact No."; Text[30])
        {
            Caption = 'Contact No.';
            Numeric = true;
        }
        field(11; Address; Text[50])
        {
            Caption = 'Address';
        }
        field(12; "Address 2"; Text[100])
        {
            Caption = 'Address 2';
        }
        field(13; City; Text[30])
        {
            Caption = 'City';
        }
        field(14; State; Code[20])
        {
            Caption = 'State';
        }
        field(15; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code ';
        }
        field(16; "E-mail"; Text[80])
        {
            Caption = 'E-mail ';
        }
        field(17; "Experienced"; Boolean)
        {
            Caption = 'Experienced ';
        }
        field(18; "Company Name"; Text[50])
        {
            Caption = 'Company Name';
        }
        field(19; "Company Experience"; Decimal)
        {
            Caption = 'Company Experience';
        }
        field(20; "Current Designation"; Code[20])
        {
            Caption = 'Current Designation';
        }
        field(21; "Company Address"; Text[150])
        {
            Caption = 'Company Address';
        }
        field(22; "Applied Designation"; Code[20])
        {
            Caption = 'Applied Designation';
        }
        field(23; "Total Experience in years"; Decimal)
        {
            Caption = 'Total Experience in years';
        }
        field(24; "Current CTC"; Decimal)
        {
            Caption = 'Current CTC';
        }
        field(25; "Expected CTC"; Decimal)
        {
            Caption = 'Expected CTC ';
        }
        field(26; "Notice Period in Days"; Integer)
        {
            Caption = 'Notice Period in Days';
        }
        field(27; "Manager No."; Code[20])
        {
            Caption = 'Manager No. ';
            TableRelation = Employee;
        }
        field(28; "First Responsible Interviewer"; Code[20])
        {
            Caption = 'First Responsible Interviewer';
            TableRelation = Employee;
        }
        field(29; "First Res. Interviewer Name"; Text[100])
        {
            Caption = 'First Responsible Interviewer Name';
        }
        field(30; "First Interview Committee"; Code[20])
        {
            Caption = 'First Interview Committee';
        }
        field(31; "First Interview Committee Desc"; Text[30])
        {
            Caption = 'First Interview Committee Description';
        }
        field(32; "First Interview Location"; Code[20])
        {
            Caption = 'First Interview Location';
        }
        field(33; "First Remarks"; Text[200])
        {
            Caption = 'First Remarks';
        }
        field(34; "First Priority"; enum "JAS First Priority")
        {
            Caption = 'First Priority';
        }
        field(35; "First Best Day to Reach"; Date)
        {
            Caption = 'First Best Day to Reach';
        }
        field(36; "First Best Time to Reach"; Time)
        {
            Caption = 'First Best Time to Reach';
        }
        field(37; "Second Responsible Interviewer"; Code[20])
        {
            Caption = 'Second Responsible Interviewer';
            TableRelation = Employee;
        }
        field(38; "Second Respo. Interviewer Name"; Text[100])
        {
            Caption = 'Second Responsible Interviewer Name';
        }
        field(39; "Second Interview Committee"; Code[20])
        {
            Caption = 'Second Interview Committee';
        }
        field(40; "Second Interview Committee Des"; Text[30])
        {
            Caption = 'Second Interview Committee Description';
        }
        field(41; "Second Interview Location"; Code[20])
        {
            Caption = 'Second Interview Location';
        }
        field(42; "Second Remarks"; Text[200])
        {
            Caption = 'Second Remarks';
        }
        field(43; "Second Priority"; enum "JAS First Priority")
        {
            Caption = 'Second Priority';
        }
        field(44; "Second Best Day to Reach"; Date)
        {
            Caption = 'Second Best Day to Reach';
        }
        field(45; "Second Best Time to Reach"; Time)
        {
            Caption = 'Second Best Time to Reach';
        }
        field(46; "Third Responsible Interviewer"; Code[20])
        {
            Caption = 'Third Responsible Interviewer';
            TableRelation = Employee;
        }
        field(47; "Third Respo Interviewer Name"; Text[100])
        {
            Caption = 'Third Responsible Interviewer Name';
        }
        field(48; "Third Interview Committee"; Code[20])
        {
            Caption = 'Third Interview Committee';
        }
        field(49; "Third Interview Committee Desc"; Text[30])
        {
            Caption = 'Third Interview Committee Description';
        }
        field(50; "Third Interview Location"; Code[20])
        {
            Caption = 'Third Interview Location';
        }
        field(51; "Third Remarks"; Text[200])
        {
            Caption = 'Third Remarks';
        }
        field(52; "Third Priority"; enum "JAS First Priority")
        {
            Caption = 'Third Priority';
        }
        field(53; "Third Best Day to Reach"; Date)
        {
            Caption = 'Third Best Day to Reach';
        }
        field(54; "Third Best Time to Reach"; Time)
        {
            Caption = 'Third Best Time to Reach';
        }
        field(55; "Fourth Responsible Interviewer"; Code[20])
        {
            Caption = 'Fourth Responsible Interviewer';
            TableRelation = Employee;
        }
        field(56; "Fourth Respo Interviewer Name"; Text[100])
        {
            Caption = 'Fourth Responsible Interviewer Name';
        }
        field(57; "Fourth Interview Committee"; Code[20])
        {
            Caption = 'Fourth Interview Committee';
        }
        field(58; "Fourth Interview Committee Des"; Text[30])
        {
            Caption = 'Fourth Interview Committee Description';
        }
        field(59; "Fourth Interview Location"; Code[20])
        {
            Caption = 'Fourth Interview Location';
        }
        field(60; "Fourth Remarks"; Text[200])
        {
            Caption = 'Fourth Remarks';
        }
        field(61; "Fourth Priority"; enum "JAS First Priority")
        {
            Caption = 'Fourth Priority';
        }
        field(62; "Fourth Best Day to Reach"; Date)
        {
            Caption = 'Fourth Best Day to Reach';
        }
        field(63; "Fourth Best Time to Reach"; Time)
        {
            Caption = 'Fourth Best Time to Reach';
        }
        field(64; "Fifth Responsible Interviewer"; Code[20])
        {
            Caption = 'Fifth Responsible Interviewer';
            TableRelation = Employee;
        }
        field(65; "Fifth Respo Interviewer Name"; Text[100])
        {
            Caption = 'Fifth Responsible Interviewer Name';
        }
        field(66; "Fifth Interview Committee"; Code[20])
        {
            Caption = 'Fifth Interview Committee';
        }
        field(67; "Fifth Interview Committee Desc"; Text[30])
        {
            Caption = 'Fifth Interview Committee Description';
        }
        field(68; "Fifth Interview Location"; Code[20])
        {
            Caption = 'Fifth Interview Location';
        }
        field(69; "Fifth Remarks"; Text[200])
        {
            Caption = 'Fifth Remarks';
        }
        field(70; "Fifth Priority"; enum "JAS First Priority")
        {
            Caption = 'Fifth Priority';
        }
        field(71; "Fifth Best Day to Reach"; Date)
        {
            Caption = 'Fifth Best Day to Reach';
        }
        field(72; "Fifth Best Time to Reach"; Time)
        {
            Caption = 'Fifth Best Time to Reach';
        }
        // field(73; "License No."; Text[16])
        // {
        //     Caption = 'License No.';
        //     trigger OnValidate()
        //     var
        //         ErrMsg: Text;
        //         TempLicenseNo: Text[16];
        //     begin
        //         if (StrLen("License No.") = 15) and not (("License No."[3] = '-') or ("License No."[3] = ' ')) then begin
        //             TempLicenseNo := CopyStr("License No.", 1, 2) + ' ' + CopyStr("License No.", 3, 13);
        //             "License No." := TempLicenseNo;
        //         end;

        //         if not (("License No."[1] in ['A' .. 'Z']) and ("License No."[2] in ['A' .. 'Z'])) then
        //             ErrMsg := 'First two characters must be upper-case alphabets (state code).';

        //         if not (("License No."[3] = '-') or ("License No."[3] = ' ')) then
        //             ErrMsg := 'Third character must be a hyphen or space.';

        //         if not (("License No."[4] in ['0' .. '9']) and ("License No."[5] in ['0' .. '9'])) then
        //             ErrMsg := 'Characters 4-5 must be digits (RTO code).';

        //         if not (("License No."[6] in ['0' .. '9']) and ("License No."[7] in ['0' .. '9']) and
        //                 ("License No."[8] in ['0' .. '9']) and ("License No."[9] in ['0' .. '9'])) then
        //             ErrMsg := 'Characters 6-9 must be digits (year issued).';

        //         if not (("License No."[10] in ['0' .. '9']) and ("License No."[11] in ['0' .. '9']) and
        //                 ("License No."[12] in ['0' .. '9']) and ("License No."[13] in ['0' .. '9']) and
        //                 ("License No."[14] in ['0' .. '9']) and ("License No."[15] in ['0' .. '9']) and
        //                 ("License No."[16] in ['0' .. '9'])) then
        //             ErrMsg := 'Characters 10-16 must be digits (serial number).';

        //         if ErrMsg <> '' then
        //             Error(ErrMsg);
        //     end;
        // }
        field(73; "Profile Photo"; Media)
        {
            Caption = 'Profile Photo';
            ExtendedDatatype = Person;
        }

    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        if "No." = '' then
            GenerateNo();
    end;

    local procedure GenerateNo()
    var
        Setup: Record "JAS Mgt Setup";
        NoSeriesMgt: Codeunit "No. Series";
    begin
        if not Setup.Get('') then
            Error('Setup record not found. Please create a JAS Candidate Mgt Setup record with Primary Key = SETUP.');

        Setup.TestField("Candidate Application Nos.");

        "No." := NoSeriesMgt.GetNextNo(Setup."Candidate Application Nos.", WorkDate(), true);
    end;
}
