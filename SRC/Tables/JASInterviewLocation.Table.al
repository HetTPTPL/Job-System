table 50606 "JAS Interview Location"
{
    Caption = 'JAS Interview Location';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(2; "Location Name"; Text[50])
        {
            Caption = 'Location Name';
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
