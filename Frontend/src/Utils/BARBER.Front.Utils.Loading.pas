unit BARBER.Front.Utils.Loading;

interface

uses
  FMX.Ani,
  FMX.Controls,
  FMX.Effects,
  FMX.Forms,
  FMX.Graphics,
  FMX.Layouts,
  FMX.Objects,
  FMX.Platform,
  FMX.StdCtrls,
  FMX.Types,
  FMX.VirtualKeyboard,

  System.Classes,
  System.SysUtils,
  System.UITypes;

type
  TThreadMetodo = procedure(Sender: TObject) of object;

  TLoading = class
  private
    class var FAnimacao: TFloatAnimation;
    class var FArco    : TArc;
    class var FFundo   : TRectangle;
    class var FLayout  : TLayout;
    class var FMensagem: TLabel;

  public
    class procedure AlterarTexto(ATexto                    : string); static;
    class procedure Esconder;
    class procedure ExecutarThread(AProc: TProc; ATerminate: TThreadMetodo);
    class procedure Mostrar(const AFrm: TForm; const AMsg  : string = '');
  end;

implementation

class procedure TLoading.AlterarTexto(ATexto: string);
begin
  if Assigned(FLayout) then
     begin
       try
         if Assigned(FMensagem) then
            FMensagem.Text := ATexto;
       except
         //
       end;
     end;
end;

class procedure TLoading.Esconder;
begin
  if Assigned(FLayout) then
     begin
       try
         if Assigned(FMensagem) then FMensagem.Free;
         if Assigned(FAnimacao) then FAnimacao.Free;
         if Assigned(FArco)     then FArco.Free;
         if Assigned(FFundo)    then FFundo.Free;
         if Assigned(FLayout)   then FLayout.Free;
       except
         //
       end;
     end;

  FAnimacao := nil;
  FArco     := nil;
  FFundo    := nil;
  FLayout   := nil;
  FMensagem := nil;
end;

class procedure TLoading.ExecutarThread(AProc: TProc; ATerminate: TThreadMetodo);
var
  LThread: TThread;
begin
  LThread := TThread.CreateAnonymousThread(AProc);

  if Assigned(ATerminate) then
     LThread.OnTerminate := ATerminate;

  LThread.Start;
end;

class procedure TLoading.Mostrar(const AFrm: TForm; const AMsg: string);
var
  LServico: IFMXVirtualKeyboardService;
begin
  FFundo                  := TRectangle.Create(AFrm);
  FFundo.Opacity          := 0;
  FFundo.Parent           := AFrm;
  FFundo.Visible          := True;
  FFundo.Align            := TAlignLayout.Contents;
  FFundo.Fill.Color       := TAlphaColorRec.Black;
  FFundo.Stroke.Kind      := TBrushKind.None;
  FLayout                 := TLayout.Create(AFrm);
  FLayout.Opacity         := 0;
  FLayout.Parent          := AFrm;
  FLayout.Visible         := True;
  FLayout.Align           := TAlignLayout.Contents;
  FLayout.Width           := 250;
  FLayout.Height          := 78;
  FArco                   := TArc.Create(AFrm);
  FArco.Visible           := True;
  FArco.Parent            := FLayout;
  FArco.Align             := TAlignLayout.Center;
  FArco.Margins.Bottom    := 55;
  FArco.Width             := 25;
  FArco.Height            := 25;
  FArco.EndAngle          := 280;
  FArco.Stroke.Color      := $FFFEFFFF;
  FArco.Stroke.Thickness  := 2;
  FArco.Position.X        := Trunc((FLayout.Width - FArco.Width) / 2);
  FArco.Position.Y        := 0;
  FAnimacao               := TFloatAnimation.Create(AFrm);
  FAnimacao.Parent        := FArco;
  FAnimacao.StartValue    := 0;
  FAnimacao.StopValue     := 360;
  FAnimacao.Duration      := 0.8;
  FAnimacao.Loop          := True;
  FAnimacao.PropertyName  := 'RotationAngle';
  FAnimacao.AnimationType := TAnimationType.InOut;
  FAnimacao.Interpolation := TInterpolationType.Linear;

  FAnimacao.Start;

  FMensagem                        := TLabel.Create(AFrm);
  FMensagem.Parent                 := FLayout;
  FMensagem.Align                  := TAlignLayout.Center;
  FMensagem.Margins.Top            := 60;
  FMensagem.Font.Size              := 13;
  FMensagem.Height                 := 70;
  FMensagem.Width                  := AFrm.Width - 100;
  FMensagem.FontColor              := $FFFEFFFF;
  FMensagem.TextSettings.HorzAlign := TTextAlign.Center;
  FMensagem.TextSettings.VertAlign := TTextAlign.Leading;
  FMensagem.StyledSettings         := [TStyledSetting.Family, TStyledSetting.Style];
  FMensagem.Text                   := AMsg;
  FMensagem.VertTextAlign          := TTextAlign.Leading;
  FMensagem.Trimming               := TTextTrimming.None;
  FMensagem.TabStop                := False;

  FMensagem.SetFocus;

  FFundo.AnimateFloat('Opacity', 0.7);
  FLayout.AnimateFloat('Opacity', 1);
  FLayout.BringToFront;
  TPlatformServices.Current.SupportsPlatformService(IFMXVirtualKeyboardService, IInterface(LServico));

  if (LServico <> nil) then
     LServico.HideVirtualKeyboard;

  LServico := nil;
end;

end.
