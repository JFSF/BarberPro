unit BARBER.Front.View.Pages.Servicos;

interface

uses
  FMX.Controls,
  FMX.Controls.Presentation,
  FMX.Dialogs,
  FMX.Forms,
  FMX.Graphics,
  FMX.Layouts,
  FMX.ListBox,
  FMX.Objects,
  FMX.StdCtrls,
  FMX.Types,

  Router4D.Interfaces,

  System.Classes,
  System.SysUtils,
  System.Types,
  System.UITypes,
  System.Variants;

type
  TPgServicos = class(TForm, iRouter4DComponent)
    imgMenu    : TImage;
    lblServicos: TLabel;
    lstServicos: TListBox;
    lytMain    : TLayout;
    lytMenu    : TLayout;
    lytToolbar : TLayout;
    rctMain    : TRectangle;

    procedure FormShow(Sender: TObject);
    procedure lstServicosItemClick(const Sender: TCustomListBox; const Item: TListBoxItem);
    procedure lstServicosResize(Sender: TObject);

  private
    procedure AdicionarServico(AId: Integer; ADescricao, AUrl: string);
    procedure RenovarServicos;

  public
    function Render: TFMXObject;

    procedure DownloadFotoListbox(ALstbx: TListBox);
    procedure TerminarServicos(Sender: TObject);
    procedure UnRender;
  end;

var
  PgServicos: TPgServicos;

implementation

uses
  BARBER.Front.Utils.DownloadFotos,
  BARBER.Front.Utils.Loading,
  BARBER.Front.Servicos.Globais,
  BARBER.Front.View.Frames.Servicos,

  Router4D;

{$R *.fmx}

procedure TPgServicos.AdicionarServico(AId: Integer; ADescricao, AUrl: string);
var
  LFrame     : TFrameServico;
  LItem      : TListBoxItem;
begin
  LItem                       := TListBoxItem.Create(lstServicos);
  LItem.Selectable            := False;
  LItem.Text                  := '';
  LItem.Height                := 150;
  LItem.Tag                   := AId;
  LFrame                      := TFrameServico.Create(LItem);
  LFrame.lblDescricao.Text    := ADescricao;
  LFrame.imgServico.TagString := AUrl;

  LItem.AddObject(LFrame);
  lstServicos.AddObject(LItem);
end;

procedure TPgServicos.DownloadFotoListbox(ALstbx: TListBox);
var
  LFoto  : TBitmap;
  LFrame : TFrameServico;
  LIndex: Integer;
begin
  for LIndex := 0 to ALstbx.Items.Count - 1 do
      begin
        LFrame := TFrameServico(ALstbx.ItemByIndex(LIndex).Components[0]);

        if LFrame.imgServico.TagString <> '' then
           begin
             LFoto := TBitmap.Create;

             LoadImagemFromURL(LFoto, LFrame.imgServico.TagString);

             LFrame.imgServico.TagString := '';
             LFrame.imgServico.Bitmap    := LFoto;
           end;
      end;
end;

procedure TPgServicos.FormShow(Sender: TObject);
begin
  RenovarServicos;
end;

procedure TPgServicos.lstServicosItemClick(const Sender: TCustomListBox; const Item: TListBoxItem);
begin
  TRouter4D
    .Link
      .&To('Reservas');
end;

procedure TPgServicos.lstServicosResize(Sender: TObject);
begin
  lstServicos.Columns := Trunc(lstServicos.Width / 140);
end;

function TPgServicos.Render: TFMXObject;
begin
  RenovarServicos;

  Result := lytMain;
end;

procedure TPgServicos.RenovarServicos;
begin
  lstServicos.Items.Clear;
  TLoading.Mostrar(Self);

  TLoading.ExecutarThread(procedure
  begin
    Sleep(500);
  end,
  TerminarServicos);
end;

procedure TPgServicos.TerminarServicos(Sender: TObject);
begin
  TLoading.Esconder;

  if Assigned(TThread(Sender).FatalException) then
     begin
       ShowMessage(Exception(TThread(Sender).FatalException).Message);
       Exit;
     end;

  AdicionarServico(1, 'Cabelo',        URL_IMAGENS + 'corte.png');
  AdicionarServico(2, 'Barba',         URL_IMAGENS + 'barba.png');
  AdicionarServico(3, 'Limpeza pele',  URL_IMAGENS + 'limpeza.png');
  AdicionarServico(4, 'Hidratação',    URL_IMAGENS + 'hidratacao.png');
  AdicionarServico(5, 'Sobrancelha',   URL_IMAGENS + 'sobrancelha.png');
  AdicionarServico(6, 'Coloração',     URL_IMAGENS + 'pintura.png');

  DownloadFotoListbox(lstServicos);
end;

procedure TPgServicos.UnRender;
begin

end;

end.
