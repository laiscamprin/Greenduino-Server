#include "config_rede.h"

#define PINO_BOMBA 2
#define PINO_CHAVE_MANUAL 3

bool irrigouDesdeUltimoEnvio = false;
bool bombaAtiva = false;
unsigned long tempoUltimoEnvio = 0;
const unsigned long INTERVALO_ENVIO_NODE = 10UL * 60 * 1000; // 1 minuto em milissegundos


unsigned long tempoUltimaAtualizacaoParametros = 0;
const unsigned long INTERVALO_ATUALIZACAO_PARAMETROS = 10UL * 60 * 1000; // 1 minuto em milissegundos

// Protótipos das funções
void acionarBomba(unsigned long tempo);
void avaliarIrrigacaoAutomatica(float umidadeAtual);

void setup() {

  Serial.begin(115200);
  delay(1000);

  pinMode(PINO_BOMBA, OUTPUT);
  digitalWrite(PINO_BOMBA, HIGH);
  pinMode(PINO_CHAVE_MANUAL, INPUT_PULLUP);

  conectarRede();
  getParametros(); 
}

void loop() {
  if (ndadoHigrometro) {
    ndadoHigrometro = false;

    Serial.print("Umidade solo: ");
    Serial.print(dadosHigrometro.umidadeSolo);
    Serial.println("%");

    avaliarIrrigacaoAutomatica(dadosHigrometro.umidadeSolo);
  }

  if (ndadoTermometro) {
    ndadoTermometro = false;

    Serial.print("Temperatura: "); Serial.print(dadosTermometro.temperatura); Serial.println(" °C");
    Serial.print("Umidade ar: "); Serial.print(dadosTermometro.umidade); Serial.println(" %");
  }

  /*if (digitalRead(PINO_CHAVE_MANUAL) == LOW && !bombaAtiva) {
    acionarBomba(tempoIrrigacao); 
  }*/

if (millis() - tempoUltimoEnvio >= INTERVALO_ENVIO_NODE) {
  tempoUltimoEnvio = millis();
  postTelemetria(irrigouDesdeUltimoEnvio);
  irrigouDesdeUltimoEnvio = false;
}

 
  if (millis() - tempoUltimaAtualizacaoParametros >= INTERVALO_ATUALIZACAO_PARAMETROS) {
    tempoUltimaAtualizacaoParametros = millis();
    getParametros();
  }
}

void avaliarIrrigacaoAutomatica(float umidadeAtual) {
  if (umidadeAtual < umidadeMin && umidadeMin > 0 && !bombaAtiva) { 
    Serial.println("Solo seco. Iniciando irrigação automatizada...");
    acionarBomba(tempoIrrigacao);
  }
}

void acionarBomba(unsigned long tempo) {
  if (tempo == 0) return;

  Serial.print("Iniciando irrigação por "); 
  Serial.print(tempo / 1000);
  Serial.println(" segundos.");

  bombaAtiva = true;
  irrigouDesdeUltimoEnvio = true;
  digitalWrite(PINO_BOMBA, LOW); 

  delay(tempo);

  digitalWrite(PINO_BOMBA, HIGH); 
  bombaAtiva = false;

  Serial.println("Irrigação finalizada.");
}