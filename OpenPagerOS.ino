#include <Adafruit_LiquidCrystal.h>

Adafruit_LiquidCrystal lcd_1(0);

void setup() {
  lcd_1.begin(16, 2);
  lcd_1.print("PagerOS");
  delay(1000);
  lcd_1.setCursor(0, 1); // Go to second row
  lcd_1.print("Ready");
  delay(1000);
}

void loop() {
  lcd_1.setCursor(5, 1);  // Position for blinking cursor after "Ready"
  lcd_1.print("_");
  delay(400);

  lcd_1.setCursor(5, 1);
  lcd_1.print(" ");
  delay(400);
}
