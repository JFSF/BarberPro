unit BARBER.Front.Utils.Calendario;

interface

uses
  BARBER.Front.Utils.MarcadorDia,
  BARBER.Front.Utils.ComponentesDia,
  BARBER.Front.Servicos.Globais,

  FMX.Forms,
  FMX.Graphics,
  FMX.Layouts,
  FMX.Objects,
  FMX.StdCtrls,
  FMX.Types,

  System.DateUtils,
  System.Generics.Collections,
  System.SysUtils,
  System.Types,
  System.UITypes;

type
  TExecutarClickWin = procedure(Sender: TObject) of Object;

  TCalendario = class
  private
    FAlturaMaxima      : Single;
    FComponentesDia    : array[1..MAX_DIAS_MES] of TComponentesDia;
    FCorDiaSeleccionado: Cardinal;
    FCorFonteDia       : Cardinal;
    FCorFundo          : Cardinal;
    FDataSeleccionada  : TDate;
    FLarguraMaxima     : Single;
    FMarcadores        : TDictionary<Integer, TMarcadorDia>;
    FNomeMes           : string;
    FOnClick           : TExecutarClickWin;
    FRectCalendario    : TRectangle;
    FRectsDiasSemana   : array[1..DIAS_POR_SEMANA] of TRectangle;
    FTamanhoFonte      : Integer;

    function CalcularLinhas                                                        : Integer;
    function CriarCirculoDia(APai: TRectangle; const ANome: string)                : TCircle;
    function CriarEtiquetaDia(APai: TRectangle; const ANome: string; ADia: Integer): TLabel;
    function CriarRectanguloDia(APai: TRectangle; const ANome: string)             : TRectangle;

    procedure ActualizarVisibilidadeCirculo(AIndice            : Integer);
    procedure AplicarMarcador(AIndice: Integer; const AMarcador: TMarcadorDia);
    procedure CalcularDias(AAltura                             : Single);
    procedure CriarCabecalhosDias(APai                         : TRectangle);
    procedure CriarComponentesDias(APai                        : TRectangle);
    procedure DefinirCorFonteDia(const ACor                    : Cardinal);
    procedure DefinirCorFundo(const ACor                       : Cardinal);
    procedure DefinirDataSeleccionada(const AData              : TDate);
    procedure RemoverMarcador(AIndice                          : Integer);

  public
    constructor Create(ALayout: TLayout);
    destructor  Destroy; override;

    procedure AdicionarMarcador(ADia: Integer; ACorTexto: TAlphaColor = COR_PADRAO_TEXTO; ACorFundo: TAlphaColor = COR_PADRAO_MARCADOR);
    procedure ApagarMarcador(ADia: Integer);
    procedure ClicarDia(Sender: TObject);
    procedure LimparMarcadores;
    procedure MesAnterior;
    procedure MostrarCalendario;
    procedure ProximoMes;
    procedure SeleccionarDia(ADia: Integer);

  published
    property OnClick           : TExecutarClickWin read FOnClick            write FOnClick;
    property CorDiaSeleccionado: Cardinal          read FCorDiaSeleccionado write FCorDiaSeleccionado;
    property CorFonteDia       : Cardinal          read FCorFonteDia        write FCorFonteDia;
    property CorFundo          : Cardinal          read FCorFundo           write FCorFundo;
    property DataSeleccionada  : TDate             read FDataSeleccionada   write FDataSeleccionada;
    property NomeMes           : string            read FNomeMes            write FNomeMes;
    property TamanhoFonte      : Integer           read FTamanhoFonte       write FTamanhoFonte;
  end;

implementation

uses
  BARBER.Front.Utils.Rotinas;

procedure TCalendario.ActualizarVisibilidadeCirculo(AIndice: Integer);
begin

end;

procedure TCalendario.AdicionarMarcador(ADia: Integer; ACorTexto, ACorFundo: TAlphaColor);
var
  LMarcador: TMarcadorDia;
begin
  if (ADia < 1) or (ADia > MAX_DIAS_MES) then
     Exit;

  LMarcador.Dia         := ADia;
  LMarcador.CorTexto    := ACorTexto;
  LMarcador.CorFundo    := ACorFundo;
  LMarcador.EstaMarcado := True;

  FMarcadores.AddOrSetValue(ADia, LMarcador);
  AplicarMarcador(ADia, LMarcador);
end;

procedure TCalendario.ApagarMarcador(ADia: Integer);
begin
  if (ADia < 1) or (ADia > MAX_DIAS_MES) then
     Exit;

  FMarcadores.Remove(ADia);
  RemoverMarcador(ADia);

  if DayOf(FDataSeleccionada) = ADia then
     SeleccionarDia(ADia);
end;

procedure TCalendario.AplicarMarcador(AIndice: Integer; const AMarcador: TMarcadorDia);
begin
  with FComponentesDia[AIndice] do
       begin
         Circulo.Visible    := True;
         Circulo.Fill.Kind  := TBrushKind.Solid;
         Circulo.Fill.Color := AMarcador.CorFundo;
         Circulo.Tag        := 1;
         Etiqueta.FontColor := AMarcador.CorTexto;
         Etiqueta.TagString := 'M';
       end;
end;

procedure TCalendario.CalcularDias(AAltura: Single);
var
  LAnoActual: Single;
  LDia      : Integer;
  LDiaSemana: Integer;
  LDiasMes  : Integer;
begin
  LAnoActual := AAltura;
  LDiasMes   := MonthDays[IsLeapYear(YearOf(FDataSeleccionada)), MonthOf(FDataSeleccionada)];

  for LDia := 1 to MAX_DIAS_MES do
      begin
        if LDia <= LDiasMes then
           begin
             FComponentesDia[LDia].Rectangulo.Visible := True;
             LDiaSemana                               := DayOfWeek(EncodeDate(YearOf(FDataSeleccionada), MonthOf(FDataSeleccionada), LDia));

             with FComponentesDia[LDia].Rectangulo do
                  begin
                    Position.X := (LDiaSemana - 1) * Width;
                    Position.Y := LAnoActual;
                    Height     := AAltura;
                  end;

             if LDiaSemana = DIAS_POR_SEMANA then
                LAnoActual := LAnoActual + AAltura;
           end
        else
          FComponentesDia[LDia].Rectangulo.Visible := False;

          if FComponentesDia[LDia].Etiqueta.TagString = '' then
             FComponentesDia[LDia].Etiqueta.FontColor := FCorFonteDia;
      end;
end;

function TCalendario.CalcularLinhas: Integer;
var
  LDia       : Integer;
  LDiaSemana : Integer;
  LDiasMes   : Integer;
begin
  Result   := 1;
  LDiasMes := MonthDays[IsLeapYear(YearOf(FDataSeleccionada)), MonthOf(FDataSeleccionada)];

  for LDia := 1 to LDiasMes do
      begin
        LDiaSemana := DayOfWeek(EncodeDate(YearOf(FDataSeleccionada), MonthOf(FDataSeleccionada), LDia));

        if LDiaSemana = DIAS_POR_SEMANA then
           Inc(Result)
        else if (LDiaSemana <> DIAS_POR_SEMANA) and (LDia = LDiasMes) then
             Inc(Result);

      end;
end;

procedure TCalendario.ClicarDia(Sender: TObject);
var
  LAno: Integer;
  LDia: Integer;
  LMes: Integer;
begin
  if not (Sender is TLabel) then
     Exit;

  LDia              := TLabel(Sender).Tag;
  LMes              := MonthOf(FDataSeleccionada);
  LAno              := YearOf(FDataSeleccionada);
  FDataSeleccionada := EncodeDate(LAno, LMes, LDia);
  FNomeMes          := ObterNomeMes(FDataSeleccionada);

  if Assigned(FOnClick) then
     FOnClick(Sender);

  SeleccionarDia(LDia);
end;

constructor TCalendario.Create(ALayout: TLayout);
begin
  inherited Create;

  FTamanhoFonte               := TAM_PADRAO_FONTE;
  FCorFonteDia                := COR_PADRAO_FONTE;
  FCorFundo                   := COR_PADRAO_FUNDO;
  FDataSeleccionada           := Now;
  FNomeMes                    := ObterNomeMes(FDataSeleccionada);
  FCorDiaSeleccionado         := COR_PADRAO_SELECCAO;
  FLarguraMaxima              := ALayout.Width;
  FAlturaMaxima               := ALayout.Height;
  FMarcadores                 := TDictionary<Integer, TMarcadorDia>.Create;
  FRectCalendario             := TRectangle.Create(ALayout);
  FRectCalendario.Fill.Color  := FCorFundo;
  FRectCalendario.Fill.Kind   := TBrushKind.Solid;
  FRectCalendario.Stroke.Kind := TBrushKind.None;
  FRectCalendario.Align       := TAlignLayout.Contents;

  CriarCabecalhosDias(FRectCalendario);
  CriarComponentesDias(FRectCalendario);
  ALayout.AddObject(FRectCalendario);
end;

procedure TCalendario.CriarCabecalhosDias(APai: TRectangle);
var
  LEtiquetaDia: TLabel;
  LIndex      : Integer;
  LLarguraDia : Single;
  LRectDia    : TRectangle;
begin
  LLarguraDia := Trunc(FLarguraMaxima / DIAS_POR_SEMANA);

  for LIndex := 1 to DIAS_POR_SEMANA do
      begin
        LRectDia                            := CriarRectanguloDia(APai, 'nome_dia' + LIndex.ToString);
        LRectDia.Width                      := LLarguraDia;
        LRectDia.Height                     := LLarguraDia;
        LRectDia.Visible                    := False;
        LEtiquetaDia                        := TLabel.Create(LRectDia);
        LEtiquetaDia.Align                  := TAlignLayout.Client;
        LEtiquetaDia.TextSettings.HorzAlign := TTextAlign.Center;
        LEtiquetaDia.Text                   := ObterNomeDiaSemana(LIndex);
        LEtiquetaDia.StyledSettings         := LETiquetaDia.StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor];
        LEtiquetaDia.FontColor              := COR_PADRAO_DIA_SEMANA;
        LEtiquetaDia.Font.Size              := FTamanhoFonte;

        LRectDia.AddObject(LEtiquetaDia);

        FRectsDiasSemana[LIndex] := LRectDia;
      end;
end;

function TCalendario.CriarCirculoDia(APai: TRectangle; const ANome: string): TCircle;
begin
  Result                  := TCircle.Create(APai);
  Result.Align            := TAlignLayout.Center;
  Result.Fill.Kind        := TBrushKind.Solid;
  Result.Fill.Color       := COR_PADRAO_MARCADOR;
  Result.Name             := ANome;
  Result.Stroke.Kind      := TBrushKind.None;
  Result.Stroke.Thickness := 2;
  Result.Visible          := False;
  Result.HitTest          := False;
  Result.Width            := TAM_PADRAO_CIRCULO;
  Result.Height           := TAM_PADRAO_CIRCULO;
  Result.Tag              := 0;
end;

procedure TCalendario.CriarComponentesDias(APai: TRectangle);
var
  LIndex     : Integer;
  LLarguraDia: Single;
begin
  LLarguraDia := Trunc(FLarguraMaxima / DIAS_POR_SEMANA);

  for LIndex := 1 to MAX_DIAS_MES do
      begin
        FComponentesDia[LIndex].Rectangulo         := CriarRectanguloDia(APai, 'dia' + LIndex.ToString);
        FComponentesDia[LIndex].Rectangulo.Width   := LLarguraDia;
        FComponentesDia[LIndex].Rectangulo.Height  := LLarguraDia;
        FComponentesDia[LIndex].Rectangulo.Visible := False;
        FComponentesDia[LIndex].Circulo            := CriarCirculoDia(FComponentesDia[LIndex].Rectangulo, 'circulo_dia' + LIndex.ToString);
        FComponentesDia[LIndex].Etiqueta           := CriarEtiquetaDia(FComponentesDia[LIndex].Rectangulo, 'etiqueta_dia' + LIndex.ToString, LIndex);

        FComponentesDia[LIndex].Rectangulo.AddObject(FComponentesDia[LIndex].Circulo);
        FComponentesDia[LIndex].Rectangulo.AddObject(FComponentesDia[LIndex].Etiqueta);
      end;
end;

function TCalendario.CriarEtiquetaDia(APai: TRectangle; const ANome: string; ADia: Integer): TLabel;
begin
  Result                        := TLabel.Create(APai);
  Result.Align                  := TAlignLayout.Contents;
  Result.TextSettings.HorzAlign := TTextAlign.Center;
  Result.TextSettings.VertAlign := TTextAlign.Center;
  Result.Text                   := ADia.ToString;
  Result.StyledSettings         := Result.StyledSettings - [TStyledSetting.Style, TStyledSetting.Size, TStyledSetting.FontColor];
  Result.Font.Style             := [TFontStyle.fsBold];
  Result.FontColor              := FCorFonteDia;
  Result.Font.Size              := FTamanhoFonte;
  Result.HitTest                := True;
  Result.OnClick                := ClicarDia;
  Result.Name                   := ANome;
  Result.Tag                    := ADia;
  Result.TagString              := '';
end;

function TCalendario.CriarRectanguloDia(APai: TRectangle; const ANome: string): TRectangle;
begin
  Result             := TRectangle.Create(APai);
  Result.Name        := ANome;
  Result.Parent      := APai;
  Result.Stroke.Kind := TBrushKind.None;
  Result.Fill.Color  := FCorFundo;
  Result.Fill.Kind   := TBrushKind.Solid;
end;

procedure TCalendario.DefinirCorFonteDia(const ACor: Cardinal);
var
  LIndex: Integer;
begin
  FCorFonteDia := ACor;

  for LIndex := 1 to MAX_DIAS_MES do
      if Assigned(FComponentesDia[LIndex].Etiqueta) and (FComponentesDia[LIndex].Etiqueta.TagString = '') then
         FComponentesDia[LIndex].Etiqueta.FontColor := ACor;
end;

procedure TCalendario.DefinirCorFundo(const ACor: Cardinal);
var
  LIndex: Integer;
begin
  FCorFundo := ACor;

  if Assigned(FRectCalendario) then
     begin
       FRectCalendario.Fill.Color := ACor;

       for LIndex := 1 to MAX_DIAS_MES do
           if Assigned(FComponentesDia[LIndex].Rectangulo) then
              FComponentesDia[LIndex].Rectangulo.Fill.Color := ACor;
     end;
end;

procedure TCalendario.DefinirDataSeleccionada(const AData: TDate);
begin
  FDataSeleccionada := AData;
  FNomeMes          := ObterNomeMes(FDataSeleccionada);
end;

destructor TCalendario.Destroy;
begin
  FMarcadores.Free;

  inherited;
end;

procedure TCalendario.LimparMarcadores;
var
  LIndex: Integer;
begin
  FMarcadores.Clear;

  for LIndex := 1 to MAX_DIAS_MES do
      RemoverMarcador(LIndex);
end;

procedure TCalendario.MesAnterior;
begin
  FDataSeleccionada := IncMonth(FDataSeleccionada, -1);
  FNomeMes          := ObterNomeMes(FDataSeleccionada);

  LimparMarcadores;
  MostrarCalendario;
end;

procedure TCalendario.MostrarCalendario;
var
  LAltura     : Single;
  LIndex      : Integer;
  LTotalLinhas: Integer;
begin
  FRectCalendario.Fill.Color := FCorFundo;
  LTotalLinhas               := CalcularLinhas;
  LAltura                    := Trunc(FAlturaMaxima / LTotalLinhas);

  for LIndex := 1 to DIAS_POR_SEMANA do
      begin
        with FRectsDiasSemana[LIndex] do
             begin
               Fill.Color := FCorFundo;
               Position.X := (LIndex - 1) * Width;
               Position.Y := LAltura;
               Visible    := True;
             end;
      end;

  CalcularDias(LAltura);
  SeleccionarDia(DayOf(FDataSeleccionada));
end;

procedure TCalendario.ProximoMes;
begin
  FDataSeleccionada := IncMonth(FDataSeleccionada, 1);
  FNomeMes          := ObterNomeMes(FDataSeleccionada);

  LimparMarcadores;
  MostrarCalendario;
end;

procedure TCalendario.RemoverMarcador(AIndice: Integer);
begin
  with FComponentesDia[AIndice] do
       begin
         Circulo.Visible    := False;
         Circulo.Tag        := 0;
         Etiqueta.FontColor := FCorFonteDia;
         Etiqueta.TagString := '';
       end;
end;

procedure TCalendario.SeleccionarDia(ADia: Integer);
var
  LIndex: Integer;
begin
  if (ADia < 1) or (ADia > MAX_DIAS_MES) then
     Exit;

  for LIndex := 1 to MAX_DIAS_MES do
      FComponentesDia[LIndex].Circulo.Stroke.Kind := TBrushKind.None;

  with FComponentesDia[ADia].Circulo do
       begin
         Visible := True;

         if Tag = 0 then
            Fill.Kind := TBrushKind.None
         else
          Fill.Kind := TBrushKind.Solid;

         Stroke.Kind  := TBrushKind.Solid;
         Stroke.Color := FCorDiaSeleccionado;
       end;
end;

end.
