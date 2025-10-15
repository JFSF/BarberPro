unit BARBER.Front.Rotas;

interface

type
  TRotas = class
  public
    constructor Create;
    destructor  Destroy; override;
  end;

var Rotas: TRotas;

implementation

uses
  Router4D,

  BARBER.Front.View.Pages.CriarConta,
  BARBER.Front.View.Pages.Login,
  BARBER.Front.View.Pages.Main,
  BARBER.Front.View.Pages.Servicos,
  BARBER.Front.View.Pages.Reserva,
  BARBER.Front.View.Pages.Agendamento;

constructor TRotas.Create;
begin
  TRouter4D
    .Switch
      .Router('Main',         TPgIndex)
      .Router('Login',        TPgLogin)
      .Router('CriarConta',   TPgCriarConta)
      .Router('Servicos',     TPgServicos)
      .Router('Reservas',     TPgReserva)
      .Router('Agendamentos', TPgAgendamentos);
end;

destructor TRotas.Destroy;
begin

  inherited;
end;

initialization
  Rotas := TRotas.Create;

finalization
  Rotas.Free;

end.
