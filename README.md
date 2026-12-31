

**Add to your git project:**
```
git submodule add https://github.com/EloiStree/2026_12_31_gdp_wled_udp_64x64.git addons/2026_12_31_gdp_wled_udp_64x64
```

**Add to your project:**
```
git clone https://github.com/EloiStree/2026_12_31_gdp_wled_udp_64x64.git addons/2026_12_31_gdp_wled_udp_64x64
```

# 2026_12_31_gdp_wled_udp_64x64

> Godot tool to send UDP data to a Matrix Hub 75 (64×64).

See: [What a HUB75 Display](https://github.com/EloiStree/2026_03_23_doc_micro_bit_sensor/issues/533)

<img width="786" height="592" alt="image" src="https://github.com/user-attachments/assets/96344cab-6da5-45d6-8a5a-22343428517d" />


This tool allows you to send color array to the WLED display with UDP for your to have fun creating game to learn code.

It is focus on 64x64 and 128x64.
- 64x64 because it is the basic kit you can buy online
- 128x64 because it is the same format that SSD1306

It can also send 1D array on leds strip, if you want to do 1D games:
- [What is a 1D Game ?](https://github.com/EloiStree/2026_03_23_doc_micro_bit_sensor/issues/385)


## Why this tool.
I created my first game in Java for Oculus DK1... I had not idea of what was a game engine.
So I created animation of images, collision of those square, some time tools, some user interface....

Without knowing it I was creating a game engine in Java for 2D application in VR 😲

When I when on Unity3D, I was like: "OOOhhh that how they do it"
But everything, I coded was in the engine. So I was in the good direction.

All that to say, if you want to pratice a language, I really encourage you to create a game from zero.
And I think that a RGB 2D screen or a 1D array is the good exercice to have fun creating something unique by praticing code.

Not everybody have the money to buy those 30-90$. If it is your case, I invite you to play my game [CodeLabTV](https://github.com/EloiStree/CodeLabTV) or to create your own in Godot with [Learn with Sensors GitHub](https://github.com/EloiStree/2026_04_11_gdp_learn_with_sensors)





**Note:** If you come as junior from video game industry you could be used of color but not to color space. The idea is that TV, Screen and your eyes dont have the same reach to color. For example, blue leds was impossible in some past years. When you use a hub matrice, depending of the quality, you have less mixed color. Red, Green Blue, Black and White are there. But the transition is a bit tricky.

**Screen and TV**
<img width="879" height="777" alt="image" src="https://github.com/user-attachments/assets/63aafbcd-0e56-4b36-94d7-bd688dff8f46" />
_AI🤖 Genereated image_

**HUB LEDs RGB** 
<img width="688" height="558" alt="image" src="https://github.com/user-attachments/assets/eb7065cc-8a0a-44b9-a3db-15e276c31e70" />
_AI🤖 Genereated image_
