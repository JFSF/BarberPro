unit BARBER.Front.Utils.DownloadFotos;

interface

uses
  FMX.Graphics,
  FMX.ListView,
  FMX.ListView.Appearances,
  FMX.ListView.Types,

  System.Classes,
  System.Net.HttpClient,
  System.Net.HttpClientComponent,
  System.SysUtils;

procedure DownloadImgLstBox(ALstBx: TListView; AObjt: string);
procedure LoadImagemFromURL(AImg: TBitmap; AUrl     : string);

implementation

procedure DownloadImgLstBox(ALstBx: TListView; AObjt: string);
var
  LFoto  : TBitmap;
  LImage : TListItemImage;
  LThread: TThread;
begin
  LThread := TThread.CreateAnonymousThread(procedure
  var
    LIndex: Integer;
  begin
    for LIndex := 0 to ALstBx.Items.Count - 1 do
        begin
          LImage := TListItemImage(ALstBx.Items[LIndex].Objects.FindDrawable(AObjt));

          if LImage.TagString <> '' then
             begin
               LFoto := TBitmap.Create;

               LoadImagemFromURL(LFoto, LImage.TagString);

               LImage.TagString  := '';
               LImage.Bitmap     := LFoto;
               LImage.OwnsBitmap := True;
             end;
        end;
  end);

  LThread.Start;
end;

procedure LoadImagemFromURL(AImg: TBitmap; AUrl: string);
var
  LHttp    : TNetHTTPClient;
  LResposta: IHTTPResponse;
  LStream  : TMemoryStream;
begin
  try
    try
      LHttp   := TNetHTTPClient.Create(nil);
      LStream := TMemoryStream.Create;

      LResposta := LHttp.Get(AUrl, LStream);

      if LResposta.StatusCode = 200 then
         begin
           LStream.Position := 0;

           AImg.LoadFromStream(LStream);
         end;
    except
      on E: Exception do
         raise Exception.Create('Erro ao carregar imagem: ' + E.Message);
    end;
  finally
    LStream.Free;
    LHttp.Free;
  end;
end;

end.
