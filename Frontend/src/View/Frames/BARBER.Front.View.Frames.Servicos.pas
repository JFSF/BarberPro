unit BARBER.Front.View.Frames.Servicos;

interface

uses
  FMX.Controls,
  FMX.Controls.Presentation,
  FMX.Dialogs,
  FMX.Forms,
  FMX.Graphics,
  FMX.Layouts,
  FMX.Objects,
  FMX.StdCtrls,
  FMX.Types,

  System.Classes,
  System.SysUtils,
  System.Types,
  System.UITypes,
  System.Variants;

type
  TFrameServico = class(TFrame)
    imgServico   : TImage;
    lblDescricao : TLabel;
    lytDescricao : TLayout;
    lytImagem    : TLayout;
    lytServico   : TLayout;
    rctBackground: TRectangle;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.fmx}

end.
