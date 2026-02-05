page 50604 "JAS Interview Location"
{
    ApplicationArea = All;
    Caption = 'Interview Location';
    PageType = List;
    SourceTable = "JAS Interview Location";
    UsageCategory = Lists;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the value of the Code field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Location Name"; Rec."Location Name")
                {
                    ToolTip = 'Specifies the value of the Location Name field.', Comment = '%';
                    ApplicationArea = all;
                }
            }
        }
    }
}
