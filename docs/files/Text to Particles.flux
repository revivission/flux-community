{
  "version": 7,
  "library": [],
  "mappings": [],
  "presets": [],
  "fadeSeconds": 0,
  "patches": [
    {
      "kind": "Text",
      "id": "B768F295-688E-44CE-B795-9C5EE8BCD346",
      "position": [
        0,
        0
      ],
      "numbers": {
        "Size": 0.44
      },
      "colors": {
        "Color": {
          "r": 0.23,
          "g": 0.86,
          "b": 1,
          "a": 1
        }
      },
      "text": "FLUX"
    },
    {
      "kind": "Image Emitter",
      "id": "B02302C9-1E3B-411B-935D-013010754602",
      "position": [
        252,
        0
      ],
      "numbers": {
        "Threshold": 0.12,
        "Speed": 0.025,
        "Depth": 0.055,
        "Life": 6
      },
      "colors": {}
    },
    {
      "kind": "Touch Field",
      "id": "385146AA-9C6B-41D2-BBFF-97CF69BF7A5D",
      "position": [
        252,
        284
      ],
      "numbers": {
        "Strength": -3.6,
        "Radius": 0.31
      },
      "colors": {}
    },
    {
      "kind": "Particle System",
      "id": "8665F0D1-6286-493D-B292-F36F243E163C",
      "position": [
        504,
        0
      ],
      "numbers": {
        "Count": 30000,
        "Damping": 2.4,
        "Home": 10,
        "Seed": 7
      },
      "colors": {}
    },
    {
      "kind": "Particle Renderer",
      "id": "837A8836-1661-423E-9EC0-E5B570968744",
      "position": [
        756,
        0
      ],
      "numbers": {
        "Size": 2.05,
        "Opacity": 0.8
      },
      "colors": {}
    },
    {
      "kind": "Render",
      "id": "49A362BE-3F11-49E4-B9FD-C3C7D80EEFF4",
      "position": [
        1008,
        0
      ],
      "numbers": {},
      "colors": {
        "Backdrop": {
          "r": 0.012,
          "g": 0.019,
          "b": 0.055,
          "a": 1
        }
      }
    }
  ],
  "links": [
    {
      "source": {
        "id": "B768F295-688E-44CE-B795-9C5EE8BCD346",
        "name": "Image"
      },
      "target": {
        "id": "B02302C9-1E3B-411B-935D-013010754602",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "B02302C9-1E3B-411B-935D-013010754602",
        "name": "Particles"
      },
      "target": {
        "id": "8665F0D1-6286-493D-B292-F36F243E163C",
        "name": "Particles"
      }
    },
    {
      "source": {
        "id": "385146AA-9C6B-41D2-BBFF-97CF69BF7A5D",
        "name": "Field"
      },
      "target": {
        "id": "8665F0D1-6286-493D-B292-F36F243E163C",
        "name": "Field"
      }
    },
    {
      "source": {
        "id": "8665F0D1-6286-493D-B292-F36F243E163C",
        "name": "Particles"
      },
      "target": {
        "id": "837A8836-1661-423E-9EC0-E5B570968744",
        "name": "Particles"
      }
    },
    {
      "source": {
        "id": "837A8836-1661-423E-9EC0-E5B570968744",
        "name": "Image"
      },
      "target": {
        "id": "49A362BE-3F11-49E4-B9FD-C3C7D80EEFF4",
        "name": "Image"
      }
    }
  ],
  "ports": [
    {
      "direction": "input",
      "id": "93865ECD-DCE5-44C8-9BC4-1CEE1D6973DE",
      "label": "Burst",
      "signal": "event",
      "socket": {
        "id": "8665F0D1-6286-493D-B292-F36F243E163C",
        "name": "Burst"
      }
    },
    {
      "direction": "input",
      "id": "B3BC72DB-200E-4024-A4CF-0EAAFB066C4B",
      "label": "Reform",
      "signal": "event",
      "socket": {
        "id": "8665F0D1-6286-493D-B292-F36F243E163C",
        "name": "Reset"
      }
    },
    {
      "direction": "input",
      "id": "05E1AC77-1A4E-41C2-B9A3-97EBBAE82CB8",
      "label": "Home",
      "signal": "number",
      "socket": {
        "id": "8665F0D1-6286-493D-B292-F36F243E163C",
        "name": "Home"
      }
    },
    {
      "direction": "input",
      "id": "9B6133C0-0D9E-46E0-BC82-ADF35F7B0D39",
      "label": "Push or pull",
      "signal": "number",
      "socket": {
        "id": "385146AA-9C6B-41D2-BBFF-97CF69BF7A5D",
        "name": "Strength"
      }
    },
    {
      "direction": "input",
      "id": "6C44AF74-15C8-4DD0-9353-78247678F684",
      "label": "Letter size",
      "signal": "number",
      "socket": {
        "id": "B768F295-688E-44CE-B795-9C5EE8BCD346",
        "name": "Size"
      }
    },
    {
      "direction": "input",
      "id": "3F106EA3-B524-4C44-A0A3-DB1A85189683",
      "label": "Drift",
      "signal": "number",
      "socket": {
        "id": "B02302C9-1E3B-411B-935D-013010754602",
        "name": "Speed"
      }
    },
    {
      "direction": "input",
      "id": "036D360A-0AC4-490C-93A7-F5BBFAB6C12D",
      "label": "Orbit",
      "signal": "number",
      "socket": {
        "id": "837A8836-1661-423E-9EC0-E5B570968744",
        "name": "Yaw"
      }
    }
  ],
  "surface": {
    "title": "Text to Particles",
    "instructions": "Press Burst or sweep across the Pad. Lift to let the letters return. In Editor, select the Text patch to change the word.",
    "widgets": [
      {
        "kind": "Button",
        "name": "Burst",
        "id": "808B1F07-40D0-4A56-954A-61E4E8485C5B",
        "port": "93865ECD-DCE5-44C8-9BC4-1CEE1D6973DE"
      },
      {
        "kind": "Button",
        "name": "Reform",
        "id": "26DD6C95-EF44-44E4-9BCA-2C2E0E9399C6",
        "port": "B3BC72DB-200E-4024-A4CF-0EAAFB066C4B"
      },
      {
        "kind": "Slider",
        "name": "Home",
        "id": "A2E94508-B231-449E-BF19-0A0A993786F7",
        "port": "05E1AC77-1A4E-41C2-B9A3-97EBBAE82CB8"
      },
      {
        "kind": "Slider",
        "name": "Push or pull",
        "id": "D513D555-89C8-43A8-86C4-897166835935",
        "port": "9B6133C0-0D9E-46E0-BC82-ADF35F7B0D39"
      },
      {
        "kind": "Slider",
        "name": "Letter size",
        "id": "4820A269-D118-443E-8E77-0909ADDF312B",
        "port": "6C44AF74-15C8-4DD0-9353-78247678F684"
      },
      {
        "kind": "Slider",
        "name": "Drift",
        "id": "2E1EFBB5-B03C-42DC-A761-9E8DB92A1DEB",
        "port": "3F106EA3-B524-4C44-A0A3-DB1A85189683"
      },
      {
        "kind": "Slider",
        "name": "Orbit",
        "id": "C546CEA8-B808-4303-B759-0E7D7A23597F",
        "port": "036D360A-0AC4-490C-93A7-F5BBFAB6C12D"
      }
    ],
    "color": {
      "r": 0.23,
      "g": 0.86,
      "b": 1,
      "a": 1
    },
    "background": {
      "r": 0.012,
      "g": 0.019,
      "b": 0.055,
      "a": 1
    },
    "typography": "Rounded",
    "automation": [],
    "duration": 16,
    "loop": true,
    "autoPlay": false,
    "installation": false,
    "saveState": false
  }
}
