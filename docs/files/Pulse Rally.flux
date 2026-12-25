{
  "fadeSeconds" : 0,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "09B61B39-80AD-42D4-8872-FC990A850B82",
        "name" : "Press"
      },
      "target" : {
        "id" : "C99D3765-7C0C-4328-ADC7-1F921D8159E8",
        "name" : "P1"
      }
    },
    {
      "source" : {
        "id" : "F8D3D1F1-F5AB-4E4F-868E-391E09EC0695",
        "name" : "Press"
      },
      "target" : {
        "id" : "C99D3765-7C0C-4328-ADC7-1F921D8159E8",
        "name" : "P2"
      }
    },
    {
      "source" : {
        "id" : "9F5F7C0D-246A-4805-9D5A-F48FDC59F9BD",
        "name" : "Press"
      },
      "target" : {
        "id" : "C99D3765-7C0C-4328-ADC7-1F921D8159E8",
        "name" : "P3"
      }
    },
    {
      "source" : {
        "id" : "2C80A09A-AC5E-47DD-8177-C16D58B5A2E6",
        "name" : "Press"
      },
      "target" : {
        "id" : "C99D3765-7C0C-4328-ADC7-1F921D8159E8",
        "name" : "P4"
      }
    },
    {
      "source" : {
        "id" : "C99D3765-7C0C-4328-ADC7-1F921D8159E8",
        "name" : "Hit"
      },
      "target" : {
        "id" : "D123166F-1219-4422-8114-AD6DF96FCD71",
        "name" : "Burst"
      }
    },
    {
      "source" : {
        "id" : "E7973A3C-DC7D-4C28-92C7-4B40DC89AE78",
        "name" : "Particles"
      },
      "target" : {
        "id" : "D123166F-1219-4422-8114-AD6DF96FCD71",
        "name" : "Particles"
      }
    },
    {
      "source" : {
        "id" : "D123166F-1219-4422-8114-AD6DF96FCD71",
        "name" : "Particles"
      },
      "target" : {
        "id" : "CDB85E82-9B23-4867-83F5-1D4F6F23C750",
        "name" : "Particles"
      }
    },
    {
      "source" : {
        "id" : "C99D3765-7C0C-4328-ADC7-1F921D8159E8",
        "name" : "Image"
      },
      "target" : {
        "id" : "93A20D9D-DB2B-4513-A874-2C3206294B75",
        "name" : "Base"
      }
    },
    {
      "source" : {
        "id" : "CDB85E82-9B23-4867-83F5-1D4F6F23C750",
        "name" : "Image"
      },
      "target" : {
        "id" : "93A20D9D-DB2B-4513-A874-2C3206294B75",
        "name" : "Layer"
      }
    },
    {
      "source" : {
        "id" : "93A20D9D-DB2B-4513-A874-2C3206294B75",
        "name" : "Image"
      },
      "target" : {
        "id" : "FDD32661-DD0C-4D55-8FD9-72EA2FEEDD74",
        "name" : "Image"
      }
    }
  ],
  "mappings" : [

  ],
  "patches" : [
    {
      "colors" : {

      },
      "id" : "09B61B39-80AD-42D4-8872-FC990A850B82",
      "kind" : "Player Corner",
      "numbers" : {
        "Player" : 0
      },
      "position" : [
        0,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "F8D3D1F1-F5AB-4E4F-868E-391E09EC0695",
      "kind" : "Player Corner",
      "numbers" : {
        "Player" : 1
      },
      "position" : [
        0,
        465
      ]
    },
    {
      "colors" : {

      },
      "id" : "9F5F7C0D-246A-4805-9D5A-F48FDC59F9BD",
      "kind" : "Player Corner",
      "numbers" : {
        "Player" : 2
      },
      "position" : [
        0,
        930
      ]
    },
    {
      "colors" : {

      },
      "id" : "2C80A09A-AC5E-47DD-8177-C16D58B5A2E6",
      "kind" : "Player Corner",
      "numbers" : {
        "Player" : 3
      },
      "position" : [
        0,
        1395
      ]
    },
    {
      "colors" : {

      },
      "id" : "C99D3765-7C0C-4328-ADC7-1F921D8159E8",
      "kind" : "Pulse Rally",
      "numbers" : {
        "Period" : 1.25,
        "Window" : 0.13
      },
      "position" : [
        300,
        500
      ]
    },
    {
      "colors" : {
        "Color" : {
          "a" : 1,
          "b" : 1,
          "g" : 0.81,
          "r" : 0.7
        }
      },
      "id" : "E7973A3C-DC7D-4C28-92C7-4B40DC89AE78",
      "kind" : "Point Emitter",
      "numbers" : {
        "Life" : 1.35,
        "Speed" : 0.04,
        "Spread" : 0.024
      },
      "position" : [
        570,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "D123166F-1219-4422-8114-AD6DF96FCD71",
      "kind" : "Particle System",
      "numbers" : {
        "Count" : 850,
        "Damping" : 0.55
      },
      "position" : [
        830,
        220
      ]
    },
    {
      "colors" : {

      },
      "id" : "CDB85E82-9B23-4867-83F5-1D4F6F23C750",
      "kind" : "Particle Renderer",
      "numbers" : {
        "Opacity" : 0.32,
        "Size" : 2
      },
      "position" : [
        1090,
        210
      ]
    },
    {
      "colors" : {

      },
      "id" : "93A20D9D-DB2B-4513-A874-2C3206294B75",
      "kind" : "Blend",
      "numbers" : {
        "Mode" : 1,
        "Opacity" : 0.68
      },
      "position" : [
        1350,
        420
      ]
    },
    {
      "colors" : {

      },
      "id" : "FDD32661-DD0C-4D55-8FD9-72EA2FEEDD74",
      "kind" : "Render",
      "numbers" : {

      },
      "position" : [
        1600,
        420
      ]
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "B8E06248-0C2C-4A76-BA8B-738422E4BF86",
      "label" : "Period",
      "signal" : "number",
      "socket" : {
        "id" : "C99D3765-7C0C-4328-ADC7-1F921D8159E8",
        "name" : "Period"
      }
    },
    {
      "direction" : "input",
      "id" : "B6A4C880-214D-4C79-9631-F7DE6EE1AAA3",
      "label" : "Window",
      "signal" : "number",
      "socket" : {
        "id" : "C99D3765-7C0C-4328-ADC7-1F921D8159E8",
        "name" : "Window"
      }
    },
    {
      "direction" : "input",
      "id" : "874BF5FA-3CE3-48F0-ADB7-A075FF4FB4D0",
      "label" : "New match",
      "signal" : "event",
      "socket" : {
        "id" : "C99D3765-7C0C-4328-ADC7-1F921D8159E8",
        "name" : "Reset"
      }
    },
    {
      "direction" : "output",
      "id" : "1467D4C6-2484-4C0F-AE65-D99580DC0F48",
      "label" : "Victory",
      "signal" : "event",
      "socket" : {
        "id" : "C99D3765-7C0C-4328-ADC7-1F921D8159E8",
        "name" : "Won"
      }
    }
  ],
  "presets" : [
    {
      "id" : "F52C1D73-B1FA-4852-BCAC-3AE01F4DF03B",
      "name" : "Classic",
      "values" : {
        "@B6A4C880-214D-4C79-9631-F7DE6EE1AAA3" : {
          "number" : {
            "_0" : 0.13
          }
        },
        "@B8E06248-0C2C-4A76-BA8B-738422E4BF86" : {
          "number" : {
            "_0" : 1.25
          }
        }
      }
    },
    {
      "id" : "77DF61AB-6AE5-408B-BDF8-0C6037398B28",
      "name" : "Practice",
      "values" : {
        "@B6A4C880-214D-4C79-9631-F7DE6EE1AAA3" : {
          "number" : {
            "_0" : 0.19
          }
        },
        "@B8E06248-0C2C-4A76-BA8B-738422E4BF86" : {
          "number" : {
            "_0" : 1.8
          }
        }
      }
    },
    {
      "id" : "2DA0DAEF-73B2-4505-B7BE-5D9CF4226BCD",
      "name" : "Turbo",
      "values" : {
        "@B6A4C880-214D-4C79-9631-F7DE6EE1AAA3" : {
          "number" : {
            "_0" : 0.08
          }
        },
        "@B8E06248-0C2C-4A76-BA8B-738422E4BF86" : {
          "number" : {
            "_0" : 0.85
          }
        }
      }
    }
  ],
  "version" : 7
}