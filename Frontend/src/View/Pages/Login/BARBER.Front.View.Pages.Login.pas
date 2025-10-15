unit BARBER.Front.View.Pages.Login;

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
  TPgLogin = class(TForm, iRouter4DComponent)
    btnLogin    : TSpeedButton;
    edtEmail    : TEdit;
    edtPassword : TEdit;
    imgLogo     : TImage;
    lblEmail    : TLabel;
    lblPassword : TLabel;
    lblRegistar : TLabel;
    lytFormLogin: TLayout;
    lytMainLogin: TLayout;
    rctBotao    : TRectangle;

    procedure btnLoginClick(Sender: TObject);
    procedure lblRegistarClick(Sender: TObject);

  public
    function Render: TFmxObject;

    procedure TerminarLogin(Sender: TObject);
    procedure UnRender;
  end;

var PgLogin: TPgLogin;

implementation

uses
  BARBER.Front.Utils.Loading,

  Router4D;

{$R *.fmx}

{$R *.LgXhdpiPh.fmx ANDROID}

procedure TPgLogin.btnLoginClick(Sender: TObject);
begin
  TLoading.Mostrar(Self);

  TLoading.ExecutarThread(procedure
  begin
    Sleep(500);
  end,
  TerminarLogin);
end;

procedure TPgLogin.lblRegistarClick(Sender: TObject);
begin
  TRouter4D
    .Link
      .&To('CriarConta');
end;

function TPgLogin.Render: TFmxObject;
begin
  Result := lytMainLogin;
end;

procedure TPgLogin.TerminarLogin(Sender: TObject);
begin
  TLoading.Esconder;

  if Assigned(TThread(Sender).FatalException) then
     begin
       ShowMessage(Exception(TThread(Sender).FatalException).Message);
       Exit;
     end;

  TRouter4D
    .Link
      .&To('Servicos');
end;

procedure TPgLogin.UnRender;
begin

end;

end.
