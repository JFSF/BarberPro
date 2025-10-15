program Frontend;

uses
  System.StartUpCopy,
  FMX.Forms,
  BARBER.Front.View.Pages.Login in 'src\View\Pages\Login\BARBER.Front.View.Pages.Login.pas' {PgLogin},
  BARBER.Front.View.Pages.CriarConta in 'src\View\Pages\CriarConta\BARBER.Front.View.Pages.CriarConta.pas' {PgCriarConta},
  BARBER.Front.Rotas in 'src\Router\BARBER.Front.Rotas.pas',
  BARBER.Front.View.Pages.Main in 'src\View\Pages\BARBER.Front.View.Pages.Main.pas' {PgIndex},
  BARBER.Front.View.Pages.Servicos in 'src\View\Pages\Servicos\BARBER.Front.View.Pages.Servicos.pas' {PgServicos},
  BARBER.Front.View.Frames.Servicos in 'src\View\Frames\BARBER.Front.View.Frames.Servicos.pas' {FrameServico: TFrame},
  BARBER.Front.Servicos.Globais in 'src\Servicos\BARBER.Front.Servicos.Globais.pas',
  BARBER.Front.View.Pages.Splash in 'src\View\Pages\Splash\BARBER.Front.View.Pages.Splash.pas' {PgSplash},
  BARBER.Front.Utils.Loading in 'src\Utils\BARBER.Front.Utils.Loading.pas',
  BARBER.Front.Utils.DownloadFotos in 'src\Utils\BARBER.Front.Utils.DownloadFotos.pas',
  BARBER.Front.View.Pages.Reserva in 'src\View\Pages\Reserva\BARBER.Front.View.Pages.Reserva.pas' {PgReserva},
  BARBER.Front.View.Frames.Profissionais in 'src\View\Frames\BARBER.Front.View.Frames.Profissionais.pas' {FrameProfissionais: TFrame},
  BARBER.Front.View.Pages.Agendamento in 'src\View\Pages\Agenda\BARBER.Front.View.Pages.Agendamento.pas' {PgAgendamentos},
  BARBER.Front.Utils.Calendario in 'src\Utils\BARBER.Front.Utils.Calendario.pas',
  BARBER.Front.Utils.MarcadorDia in 'src\Utils\BARBER.Front.Utils.MarcadorDia.pas',
  BARBER.Front.Utils.ComponentesDia in 'src\Utils\BARBER.Front.Utils.ComponentesDia.pas',
  BARBER.Front.Utils.Rotinas in 'src\Utils\BARBER.Front.Utils.Rotinas.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TPgSplash, PgSplash);
  Application.CreateForm(TPgAgendamentos, PgAgendamentos);
  Application.Run;
end.
