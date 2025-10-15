unit BARBER.Front.View.Pages.Reserva;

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
  TPgReserva = class(TForm, iRouter4DComponent)
    imgBack   : TImage;
    lblPro    : TLabel;
    lblServico: TLabel;
    lblTitulo : TLabel;
    lstPro    : TListBox;
    lytBack   : TLayout;
    lytReserva: TLayout;
    lytTitulo : TLayout;
    lytToolBar: TLayout;
    rctReserva: TRectangle;
    procedure FormShow(Sender: TObject);
    procedure lblTituloClick(Sender: TObject);
    procedure lstProItemClick(const Sender: TCustomListBox; const Item:
        TListBoxItem);

  private
    procedure AdicionarProfissionais(AId: Integer; ANome: string; AValor: Double);
    procedure RenovarProfissionais;

  public
    function Render: TFMXObject;

    procedure TerminarProfissionais(Sender: TObject);
    procedure UnRender;
  end;

var
  PgReserva: TPgReserva;

implementation

uses
  BARBER.Front.Utils.Loading,
  BARBER.Front.View.Frames.Profissionais,

  Router4D;

{$R *.fmx}

procedure TPgReserva.AdicionarProfissionais(AId: Integer; ANome: string; AValor: Double);
var
  LFrame: TFrameProfissionais;
  LItem : TListBoxItem;
begin
  LItem                := TListBoxItem.Create(lstPro);
  LItem.Selectable     := False;
  LItem.Text           := '';
  LItem.Height         := 55;
  LItem.Tag            := AId;
  LFrame               := TFrameProfissionais.Create(LItem);
  LFrame.lblNome.Text  := ANome;
  LFrame.lblValor.Text := FormatFloat('##0.00 €', AValor);

  LItem.AddObject(LFrame);
  lstPro.AddObject(LItem);
end;

procedure TPgReserva.FormShow(Sender: TObject);
begin
  RenovarProfissionais;
end;

procedure TPgReserva.lblTituloClick(Sender: TObject);
begin
  TRouter4D
    .Link
      .&To('Servicos');
end;

procedure TPgReserva.lstProItemClick(const Sender: TCustomListBox; const Item: TListBoxItem);
begin
  TRouter4D
    .Link
      .&To('Agendamentos');
end;

function TPgReserva.Render: TFMXObject;
begin
  RenovarProfissionais;

  Result := lytReserva;
end;

procedure TPgReserva.RenovarProfissionais;
begin
  lstPro.Items.Clear;
  TLoading.Mostrar(Self);

  TLoading.ExecutarThread(procedure
  begin
    Sleep(500);
  end,
  TerminarProfissionais);
end;

procedure TPgReserva.TerminarProfissionais(Sender: TObject);
begin
  TLoading.Esconder;

  if Assigned(TThread(Sender).FatalException) then
     begin
       ShowMessage(Exception(TThread(Sender).FatalException).Message);
       Exit;
     end;

  AdicionarProfissionais(1, 'Rodolfo', 30);
  AdicionarProfissionais(2, 'Kleber', 35.5);
  AdicionarProfissionais(3, 'Bernardo', 45);
  AdicionarProfissionais(4, 'Danilo', 30);
end;

procedure TPgReserva.UnRender;
begin

end;

end.
