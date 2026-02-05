page 50615 "JAS Profile Photo"
{
    ApplicationArea = All;
    Caption = 'JAS Profile Photo';
    PageType = CardPart;
    SourceTable = "JAS Candidate Application";

    layout
    {
        area(Content)
        {
            field("Profile Photo"; Rec."Profile Photo")
            {
                ApplicationArea = All;
                Caption = '';
                ToolTip = 'Specifies the value of the Profile Photo field.', Comment = '%';
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(TakePicture)
            {
                ApplicationArea = all;
                Caption = 'Take Picture';
                Image = Camera;
                ToolTip = 'Executes the Take Picture action.';

                trigger OnAction()
                begin
                    TakeNewPicture();
                end;
            }
            action(ImportPicture)
            {
                Caption = 'Import';
                Image = Import;
                ApplicationArea = All;
                ToolTip = 'Executes the Import action.';
                trigger OnAction()
                var
                    FileMgt: Codeunit "File Management";
                    InStream: InStream;
                    FromFileName: Text;
                begin
                    if UploadIntoStream('Select a picture', '', 'All Files (*.*)|*.*', FromFileName, InStream) then begin
                        Rec."Profile Photo".ImportStream(InStream, FileMgt.GetFileName(''));
                        Rec.Modify();
                        Message('Picture imported successfully.');
                    end;
                end;
            }
            action(ExportPicture)
            {
                Caption = 'Export';
                Image = Export;
                ApplicationArea = All;
                ToolTip = 'Executes the Export action.';
                trigger OnAction()
                var
                    TempBlob: Codeunit "Temp Blob";
                    OutStream: OutStream;
                    InStream: InStream;
                    FileName: Text;
                    CustomerPictureFormat_Lbl: Label 'CustomerPicture_%1.jpg', Comment = '%1 = No.';
                begin
                    if Rec."Profile Photo".HasValue then begin
                        // Create an OutStream from TempBlob
                        TempBlob.CreateOutStream(OutStream);
                        Rec."Profile Photo".ExportStream(OutStream); // Ensure the media exports to the stream

                        // Set the file name
                        FileName := StrSubstNo(CustomerPictureFormat_Lbl, Rec."No.");

                        // Download the file
                        TempBlob.CreateInStream(InStream);
                        DownloadFromStream(InStream, '', '', '', FileName);
                        Message('Picture exported successfully.');
                    end else
                        Message('No picture available to export.');
                end;
            }
            action(Delete)
            {
                ApplicationArea = all;
                Caption = 'Delete';
                Image = Delete;
                ToolTip = 'Executes the Delete action.';

                trigger OnAction()
                var
                    DeletePhoto_Lbl: Label 'Are you sure want to delete this photo?';
                begin
                    if Rec."Profile Photo".HasValue then begin
                        if not Confirm(DeletePhoto_Lbl) then
                            exit;
                        Clear(Rec."Profile Photo");
                        Rec.Modify();
                    end;
                end;
            }
        }
    }

    var
        Camera: Codeunit Camera;
        OverrideImageQst: Label 'The existing picture will be replaced. Do you want to continue?';

    procedure TakeNewPicture()
    var
        PictureInstream: InStream;
        PictureDescription: Text;
    begin
        if Rec."Profile Photo".HasValue() then
            if not Confirm(OverrideImageQst) then
                exit;

        if Camera.GetPicture(PictureInstream, PictureDescription) then begin
            Clear(Rec."Profile Photo");
            Rec."Profile Photo".ImportStream(PictureInstream, PictureDescription, '');
            Rec.Modify(true)
        end;
    end;
}
