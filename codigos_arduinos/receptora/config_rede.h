#ifndef CONFIG_REDE_H
#define CONFIG_REDE_H


#include <WiFi.h>
#include <ESP32_NOW.h>
#include <ArduinoJson.h>
#include <HTTPClient.h>
#include <esp_wifi.h>

// Credenciais de Wi-Fi e API


const char* ssid = "Bia e Lais";
const char* password = "Biaelais@231708@";
const char* tokenEstufa = "G0001I2";
IPAddress local_IP(192, 168, 2, 104);   
IPAddress gateway(192, 168, 2, 1);     
IPAddress subnet(255, 255, 255, 0);    
IPAddress primaryDNS(8, 8, 8, 8);       
IPAddress secondaryDNS(8, 8, 4, 4);

const String urlParametros = "http://192.168.2.104:3000/api/parametros/";
const String urlTelemetria = "http://192.168.2.104:3000/api/telemetria";


const uint8_t macHigrometro[] = {0x58, 0xE6, 0xC5, 0x1A, 0x56, 0xF8};  
const uint8_t macTermometro[] = {0x58, 0xE6, 0xC5, 0x1B, 0x53, 0xF0};

struct PacoteHigrometro { float umidadeSolo; };
struct PacoteTermometro { float temperatura; float umidade; };

PacoteHigrometro dadosHigrometro;
PacoteTermometro dadosTermometro;

bool ndadoHigrometro = false;
bool ndadoTermometro = false;

float umidadeMin = 0.0;
unsigned long tempoIrrigacao = 0;

class GestorEmissora : public ESP_NOW_Peer {
private:
  int _idEmissora;

public:
  GestorEmissora(const uint8_t *mac, int id) : ESP_NOW_Peer(mac, 0, WIFI_IF_STA, nullptr), _idEmissora(id) {}

  bool inicializar() {
    return add();
  }

protected:
  void onReceive(const uint8_t *data, size_t len, bool broadcast) override {
    if (len > 0) {
      if (_idEmissora == 1 && len == sizeof(PacoteHigrometro)) {
        memcpy(&dadosHigrometro, data, sizeof(PacoteHigrometro));
        ndadoHigrometro = true;
      }
      else if (_idEmissora == 2 && len == sizeof(PacoteTermometro)) {
        memcpy(&dadosTermometro, data, sizeof(PacoteTermometro));
        ndadoTermometro = true;
      }
    }
  }
};

GestorEmissora Higrometro(macHigrometro, 1);
GestorEmissora Termometro(macTermometro, 2);

void getParametros() {
  if (WiFi.status() == WL_CONNECTED) {
    HTTPClient http;
    http.begin(urlParametros + String(tokenEstufa));
    int codigoResposta = http.GET();
    if (codigoResposta == 200) {
      String jsonRecebido = http.getString();
      JsonDocument doc;
      if (!deserializeJson(doc, jsonRecebido)) {
        umidadeMin = doc["umidade_minima"];
        tempoIrrigacao = doc["tempo_irrigacao_ms"];
        Serial.println("Parâmetros atualizados!");
      }
    } else {
      Serial.print("Falha GET HTTP: "); Serial.println(codigoResposta);
    }
    http.end();
  }
}

void postTelemetria(bool statusBomba) {
  if (WiFi.status() == WL_CONNECTED) {
    HTTPClient http;
    http.begin(urlTelemetria);
    http.addHeader("Content-Type", "application/json");

    JsonDocument doc;
    doc["token_estufa"] = tokenEstufa;
    doc["temperatura_ar"] = dadosTermometro.temperatura;
    doc["umidade_ar"] = dadosTermometro.umidade;
    doc["umidade_solo"] = dadosHigrometro.umidadeSolo;
    doc["bomba_acionada"] = statusBomba ? 1 : 0;

    String payloadJSON;
    serializeJson(doc, payloadJSON);

    int codigoResposta = http.POST(payloadJSON);
    if (codigoResposta == 201) {
      Serial.println("Telemetria gravada no servidor.");
    } else {
      Serial.print("Falha POST HTTP: "); Serial.println(codigoResposta);
    }
    http.end();
  }
}

void conectarRede() {
  WiFi.mode(WIFI_STA);
  WiFi.setSleep(false);   // <<< ÚNICA ALTERAÇÃO: rádio sempre ligado
  WiFi.begin(ssid, password);
  Serial.print("Conectando Wi-Fi");
  while (WiFi.status() != WL_CONNECTED) {
    delay(500); Serial.print(".");
  }

    Serial.print("MAC da receptora: ");
Serial.println(WiFi.macAddress());

  Serial.println("\nWi-Fi Conectado!");
  Serial.print("Canal Wi-Fi da receptora: ");
  Serial.println(WiFi.channel());

  if (ESP_NOW.begin()) {
    Serial.println(Higrometro.inicializar() ? "ESP-NOW: higrometro cadastrado." : "ESP-NOW: falha ao cadastrar higrometro.");
    Serial.println(Termometro.inicializar() ? "ESP-NOW: termometro cadastrado." : "ESP-NOW: falha ao cadastrar termometro.");
  } else {
    Serial.println("Erro ao inicializar ESP-NOW!");
  }
}

#endif