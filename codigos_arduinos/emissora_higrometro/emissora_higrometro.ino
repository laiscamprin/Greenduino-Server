#include <WiFi.h>
#include <ESP32_NOW.h>
#include <atomic>
#include <esp_err.h>

#define HIBERNACAO 600000000  // 60 segundos em microssegundos


#define PINO_HIGROMETRO 0 
uint8_t macReceptora[] = {0x98, 0xA3, 0x16, 0x91, 0x17, 0x58}; 



struct PacoteHigrometro {
  float umidadeSolo;
};

PacoteHigrometro dadosH;

constexpr uint8_t CANAL_ESPNOW = 1; 

class PlacaEmissora : public ESP_NOW_Peer {
public:
  explicit PlacaEmissora(const uint8_t *mac)
      : ESP_NOW_Peer(mac, CANAL_ESPNOW, WIFI_IF_STA, nullptr) {}

  bool inicializar() {
    return add();
  }

  void enviar(const uint8_t *dados, size_t tamanho) {
    if (send(dados, tamanho) != tamanho) {
      Serial.println("ESP-NOW: falha ao iniciar o envio.");
      return;
    }

    const unsigned long inicio = millis();
    while (resultado.load() == PENDENTE && millis() - inicio < 1000) {
      delay(1);
    }

    switch (resultado.load()) {
      case CONFIRMADO:
        Serial.println("ESP-NOW: entrega confirmada pelo radio da receptora.");
        break;
      case FALHOU:
        Serial.println("ESP-NOW: entrega falhou. Confira o canal e o MAC.");
        break;
      case PENDENTE:
        Serial.println("ESP-NOW: sem retorno do radio em 1 s.");
        break;
    }
  }

protected:
  void onSent(bool success) override {
    resultado.store(success ? CONFIRMADO : FALHOU);
  }

private:
  enum Resultado { PENDENTE, CONFIRMADO, FALHOU };
  std::atomic<Resultado> resultado{PENDENTE};
};

void enviarLeitura(const uint8_t *dados, size_t tamanho) {
  if (!WiFi.mode(WIFI_STA) || WiFi.setChannel(CANAL_ESPNOW) != ESP_OK) {
    Serial.println("ESP-NOW: falha ao configurar o canal Wi-Fi.");
    return;
  }

  Serial.print("MAC STA da emissora: ");
  Serial.println(WiFi.macAddress());
  Serial.print("Canal Wi-Fi da emissora: ");
  Serial.println(WiFi.channel());

  if (!ESP_NOW.begin()) {
    Serial.println("ESP-NOW: falha na inicializacao.");
    return;
  }

  static PlacaEmissora receptora(macReceptora);
  if (!receptora.inicializar()) {
    Serial.println("ESP-NOW: falha ao cadastrar a receptora.");
    return;
  }

  receptora.enviar(dados, tamanho);
}

void setup() {
  Serial.begin(115200);
  delay(1000);


  analogReadResolution(12); 
  int leituraInicial= analogRead(PINO_HIGROMETRO); 
  dadosH.umidadeSolo = map(leituraInicial, 3000, 1500, 0, 100); 
  dadosH.umidadeSolo = constrain(dadosH.umidadeSolo, 0, 100); 
  Serial.print("Umidade do solo realizada: ");
  Serial.print(dadosH.umidadeSolo);
  Serial.println("%");

  enviarLeitura(reinterpret_cast<const uint8_t *>(&dadosH), sizeof(dadosH));

  Serial.println("hibernação");

  esp_sleep_enable_timer_wakeup(HIBERNACAO); 
  Serial.flush();
  esp_deep_sleep_start(); // desliga a placa
}

void loop() {
}
