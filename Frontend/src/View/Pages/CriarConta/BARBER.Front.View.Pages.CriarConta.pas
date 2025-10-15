unit BARBER.Front.View.Pages.CriarConta;

interface

uses
  FMX.Controls,
  FMX.Controls.Presentation,
  FMX.Dialogs,
  FMX.Edit,
  FMX.Forms,
  FMX.Graphics,
  FMX.Layouts,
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
  TPgCriarConta = class(TForm, iRouter4DComponent)
    btnCriar       : TSpeedButton;
    edtConfPassword: TEdit;
    edtEmail       : TEdit;
    edtNome        : TEdit;
    edtPassword    : TEdit;
    imgLogo        : TImage;
    lblConfPassword: TLabel;
    lblEmail       : TLabel;
    lblNome        : TLabel;
    lblPassword    : TLabel;
    lblRegistar    : TLabel;
    lytConta       : TLayout;
    lytMain        : TLayout;
    rctCriar       : TRectangle;
    procedure imgLogoClick(Sender: TObject);
    procedure lblRegistarClick(Sender: TObject);
  private
    { Private declarations }
  public
    function Render: TFmxObject;

    procedure UnRender;
  end;

var
  PgCriarConta: TPgCriarConta;

implementation

uses
  Router4D;

{$R *.fmx}

procedure TPgCriarConta.imgLogoClick(Sender: TObject);
begin
  TRouter4D
    .Link
      .&To('Main');
end;

procedure TPgCriarConta.lblRegistarClick(Sender: TObject);
begin
  TRouter4D
    .Link
      .&To('Login');
end;

function TPgCriarConta.Render: TFmxObject;
begin
  Result := lytMain;
end;

procedure TPgCriarConta.UnRender;
begin

end;

end.
