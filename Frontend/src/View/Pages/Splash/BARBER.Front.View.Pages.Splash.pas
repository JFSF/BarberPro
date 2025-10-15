unit BARBER.Front.View.Pages.Splash;

interface

uses
  FMX.Controls,
  FMX.Controls.Presentation,
  FMX.Dialogs,
  FMX.Forms,
  FMX.Graphics,
  FMX.Layouts,
  FMX.Objects,
  FMX.Skia,
  FMX.StdCtrls,
  FMX.Types,

  System.Classes,
  System.Generics.Collections,
  System.Skia,
  System.SysUtils,
  System.Threading,
  System.Types,
  System.UITypes,
  System.Variants;

type
  TPgSplash = class(TForm)
    imgSplash   : TSkAnimatedImage;
    lytSplash   : TLayout;
    rctSplash   : TRectangle;
    tmrSplash   : TTimer;

    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tmrSplashTimer(Sender: TObject);

  private
    FCompleto    : Boolean;
    Finicializado: Boolean;

    procedure AbrirMainForm;
    procedure CarregarRecursos;

  public
  end;

var
  PgSplash: TPgSplash;

implementation

uses
  BARBER.Front.View.Pages.Main;

{$R *.fmx}

procedure TPgSplash.AbrirMainForm;
var
  LMainForm: TPgIndex;
begin
  try
    LMainForm            := TPgIndex.Create(Application);
    Application.MainForm := LMainForm;

    LMainForm.Show;

    Close;
  except
    on E: Exception do
       begin
         ShowMessage('Erro ao abrir aplicação: ' + E.Message);
         Application.Terminate;
       end;
  end;
end;

procedure TPgSplash.CarregarRecursos;
begin
  TTask.Run(
    procedure
      begin
        try
          Sleep(1500);
          TThread.Synchronize(nil,
            procedure
              begin
                FCompleto := True;
              end);
        except
          on E: Exception do
             begin
               TThread.Synchronize(nil,
                 procedure
                   begin
                     ShowMessage('Erro ao carregar base de dados: ' + E.Message);
                     Application.Terminate;
                   end);
             end;
        end;
      end);
end;

procedure TPgSplash.FormCreate(Sender: TObject);
begin
  Finicializado      := False;
  FCompleto          := False;
  tmrSplash.Enabled  := False;
  tmrSplash.Interval := 100;
end;

procedure TPgSplash.FormShow(Sender: TObject);
begin
  if Assigned(imgSplash) and imgSplash.Animation.Enabled then
     imgSplash.Animation.Start;

  CarregarRecursos;

  tmrSplash.Enabled := True;
end;

procedure TPgSplash.tmrSplashTimer(Sender: TObject);
begin
  if FCompleto and not Finicializado then
     begin
       Finicializado     := True;
       tmrSplash.Enabled := False;

       if Assigned(imgSplash) and imgSplash.Animation.Enabled then
          imgSplash.Animation.Stop;

       AbrirMainForm;
     end;
end;

end.
