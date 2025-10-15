unit BARBER.Front.View.Pages.Main;

interface

uses
  FMX.Controls,
  FMX.Dialogs,
  FMX.Forms,
  FMX.Graphics,
  FMX.Layouts,
  FMX.Objects,
  FMX.Types,

  Router4D.Interfaces,

  System.Classes,
  System.SysUtils,
  System.Types,
  System.UITypes,
  System.Variants;

type
  TPgIndex = class(TForm, iRouter4DComponent)
    imgLogo : TImage;
    lytIndex: TLayout;
    lytLogo : TLayout;
    rctIndex: TRectangle;

    procedure imgLogoClick(Sender: TObject);

  public
    function Render: TFmxObject;

    procedure UnRender;
  end;

var
  PgIndex: TPgIndex;

implementation

uses
  Router4D,

  BARBER.Front.View.Pages.Login;

{$R *.fmx}

procedure TPgIndex.imgLogoClick(Sender: TObject);
begin
  TRouter4D
    .Render<TPgLogin>
    .SetElement(lytIndex, lytIndex);
end;

function TPgIndex.Render: TFmxObject;
begin
  Result := lytIndex;
end;

procedure TPgIndex.UnRender;
begin

end;

end.
