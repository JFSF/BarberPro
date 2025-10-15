unit BARBER.Front.Utils.Rotinas;

interface

uses
  BARBER.Front.Servicos.Globais,

  System.DateUtils,
  System.SysUtils;

function ObterNomeDiaSemana(ADia: Integer): string;
function ObterNomeMes(AData: TDate)       : string;

implementation

function ObterNomeDiaSemana(ADia: Integer): string;
begin
  if (ADia >= Low(NOMES_DIAS_SEMANA)) and (ADia <= High(NOMES_DIAS_SEMANA)) then
     Result := NOMES_DIAS_SEMANA[ADia]
  else
    Result := '';
end;

function ObterNomeMes(AData: TDate): string;
begin
  Result := NOMES_MESES[MonthOf(AData)] + ' ' + FormatDateTime('YYYY', AData);
end;

end.
