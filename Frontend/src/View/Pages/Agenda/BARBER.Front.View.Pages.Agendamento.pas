unit BARBER.Front.View.Pages.Agendamento;

interface

uses
  BARBER.Front.Utils.Calendario,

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
  TPgAgendamentos = class(TForm, iRouter4DComponent)
    btnConfirmar  : TSpeedButton;
    imgBack       : TImage;
    lblData       : TLabel;
    lblHorario    : TLabel;
    lblServico    : TLabel;
    lblTitulo     : TLabel;
    lstHoras      : TListBox;
    lytAgendamento: TLayout;
    lytBack       : TLayout;
    lytCalendario : TLayout;
    lytTitulo     : TLayout;
    lytToolBar    : TLayout;
    rctAgendamento: TRectangle;
    rctBotao      : TRectangle;

    procedure FormDestroy(Sender: TObject);
    procedure ClickDia(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure imgBackClick(Sender: TObject);

  private
    FCal: TCalendario;
  public
    function Render: TFmxObject;

    procedure UnRender;
  end;

var
  PgAgendamentos: TPgAgendamentos;

implementation

uses
  Router4D;

{$R *.fmx}

procedure TPgAgendamentos.FormDestroy(Sender: TObject);
begin
  FCal.Free;
end;

procedure TPgAgendamentos.ClickDia(Sender: TObject);
begin
  ShowMessage(FormatDateTime('dd-mm-yyyy', FCal.DataSeleccionada));
end;

procedure TPgAgendamentos.FormCreate(Sender: TObject);
begin
  FCal                    := TCalendario.Create(lytCalendario);
  FCal.OnClick            := ClickDia;
  FCal.CorDiaSeleccionado := $FFFE9900;
  FCal.TamanhoFonte       := 14;
  FCal.CorFonteDia        := $FFFFFFFF;
  FCal.CorFundo           := $FF191919;

  FCal.MostrarCalendario;
end;

procedure TPgAgendamentos.imgBackClick(Sender: TObject);
begin
  TRouter4D
    .Link
      .&To('Reservas');
end;

function TPgAgendamentos.Render: TFmxObject;
begin
  Result := lytAgendamento;
end;

procedure TPgAgendamentos.UnRender;
begin

end;

end.
