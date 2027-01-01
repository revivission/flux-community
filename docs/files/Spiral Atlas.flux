{
  "fadeSeconds" : 0,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "76CF2067-F124-4D0D-9F96-B95AFF0E2BB0",
        "name" : "Value"
      },
      "target" : {
        "id" : "EDBB549C-0819-4790-8BC6-80CA43B91950",
        "name" : "beat"
      }
    },
    {
      "source" : {
        "id" : "0A90DC28-01D4-4EBF-BF4F-ECBA82750B9B",
        "name" : "Value"
      },
      "target" : {
        "id" : "EDBB549C-0819-4790-8BC6-80CA43B91950",
        "name" : "accent"
      }
    },
    {
      "source" : {
        "id" : "D8141EBE-D063-4F8B-ADD7-3AD617A8E407",
        "name" : "Value"
      },
      "target" : {
        "id" : "EDBB549C-0819-4790-8BC6-80CA43B91950",
        "name" : "depth"
      }
    },
    {
      "source" : {
        "id" : "EDBB549C-0819-4790-8BC6-80CA43B91950",
        "name" : "Value"
      },
      "target" : {
        "id" : "35072939-A4FE-40CA-8028-CB42A60E07CF",
        "name" : "B"
      }
    },
    {
      "source" : {
        "id" : "35072939-A4FE-40CA-8028-CB42A60E07CF",
        "name" : "Value"
      },
      "target" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Julia real"
      }
    },
    {
      "source" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Image"
      },
      "target" : {
        "id" : "B2C34C8C-C04D-45A0-A711-5673AA482FF1",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "B2C34C8C-C04D-45A0-A711-5673AA482FF1",
        "name" : "Particles"
      },
      "target" : {
        "id" : "03974344-2561-4D96-8AA0-4678B6C17F1F",
        "name" : "Particles"
      }
    },
    {
      "source" : {
        "id" : "03974344-2561-4D96-8AA0-4678B6C17F1F",
        "name" : "Particles"
      },
      "target" : {
        "id" : "AC34C324-F7EF-4623-988D-357E8114BACC",
        "name" : "Particles"
      }
    },
    {
      "source" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Image"
      },
      "target" : {
        "id" : "164520A4-36CC-48B9-8D30-3F4A7EE1663C",
        "name" : "Base"
      }
    },
    {
      "source" : {
        "id" : "AC34C324-F7EF-4623-988D-357E8114BACC",
        "name" : "Image"
      },
      "target" : {
        "id" : "164520A4-36CC-48B9-8D30-3F4A7EE1663C",
        "name" : "Layer"
      }
    },
    {
      "source" : {
        "id" : "164520A4-36CC-48B9-8D30-3F4A7EE1663C",
        "name" : "Image"
      },
      "target" : {
        "id" : "6A7EDCAF-3DF7-49C9-8C0A-572146179CE3",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "6A7EDCAF-3DF7-49C9-8C0A-572146179CE3",
        "name" : "Image"
      },
      "target" : {
        "id" : "21F3F774-7992-4BCB-BA9A-D4F62E60118F",
        "name" : "Image"
      }
    }
  ],
  "mappings" : [

  ],
  "minimumReaderBuild" : 36,
  "patches" : [
    {
      "colors" : {

      },
      "id" : "76CF2067-F124-4D0D-9F96-B95AFF0E2BB0",
      "kind" : "Beat Phase",
      "numbers" : {
        "Beats" : 1
      },
      "position" : [
        0,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "0A90DC28-01D4-4EBF-BF4F-ECBA82750B9B",
      "kind" : "Sequencer",
      "numbers" : {
        "1" : 1,
        "2" : 0.24,
        "3" : 0.68,
        "4" : 0.37
      },
      "position" : [
        0,
        215
      ]
    },
    {
      "colors" : {

      },
      "id" : "D8141EBE-D063-4F8B-ADD7-3AD617A8E407",
      "kind" : "Range",
      "numbers" : {
        "To max" : 0.08,
        "Value" : 0.45
      },
      "position" : [
        0,
        525
      ]
    },
    {
      "colors" : {

      },
      "id" : "EDBB549C-0819-4790-8BC6-80CA43B91950",
      "kind" : "Expression",
      "numbers" : {
        "depth" : 0.035
      },
      "position" : [
        300,
        0
      ],
      "text" : "depth * accent * sin(pi * beat)^2",
      "title" : "Julia on the beat"
    },
    {
      "colors" : {

      },
      "id" : "35072939-A4FE-40CA-8028-CB42A60E07CF",
      "kind" : "Add",
      "numbers" : {
        "A" : -0.8
      },
      "position" : [
        620,
        0
      ]
    },
    {
      "colors" : {
        "Interior" : {
          "a" : 1,
          "b" : 0.06,
          "g" : 0.021,
          "r" : 0.012
        }
      },
      "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
      "kind" : "Fractal",
      "numbers" : {
        "Center X" : -0.7436439,
        "Center Y" : 0.1318259,
        "Color scale" : 0.6,
        "Cycle speed" : 0.022,
        "Family" : 0,
        "Iterations" : 144,
        "Julia imaginary" : 0.156,
        "Offset" : 0.11,
        "Palette" : 0,
        "Pause" : 0,
        "Power" : 3,
        "Touch" : 1,
        "Zoom" : 7.35,
        "Zoom speed" : 0.27
      },
      "position" : [
        910,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "B2C34C8C-C04D-45A0-A711-5673AA482FF1",
      "kind" : "Image Emitter",
      "numbers" : {
        "Depth" : 0.04,
        "Life" : 2.6,
        "Speed" : 0.055,
        "Threshold" : 0.36
      },
      "position" : [
        1220,
        280
      ]
    },
    {
      "colors" : {

      },
      "id" : "03974344-2561-4D96-8AA0-4678B6C17F1F",
      "kind" : "Particle System",
      "numbers" : {
        "Count" : 768,
        "Damping" : 2.2,
        "Seed" : 44
      },
      "position" : [
        1520,
        280
      ]
    },
    {
      "colors" : {

      },
      "id" : "AC34C324-F7EF-4623-988D-357E8114BACC",
      "kind" : "Particle Renderer",
      "numbers" : {
        "Opacity" : 0.65,
        "Perspective" : 0,
        "Size" : 2.1
      },
      "position" : [
        1820,
        280
      ]
    },
    {
      "colors" : {

      },
      "id" : "164520A4-36CC-48B9-8D30-3F4A7EE1663C",
      "kind" : "Blend",
      "numbers" : {
        "Mode" : 1,
        "Opacity" : 0.52
      },
      "position" : [
        2120,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "6A7EDCAF-3DF7-49C9-8C0A-572146179CE3",
      "kind" : "Bloom",
      "numbers" : {
        "Intensity" : 0.11,
        "Radius" : 16
      },
      "position" : [
        2420,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "21F3F774-7992-4BCB-BA9A-D4F62E60118F",
      "kind" : "Render",
      "numbers" : {

      },
      "position" : [
        2720,
        0
      ]
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "29CA287A-9B44-4C61-8E3B-D8EAC7C04B3B",
      "label" : "Zoom speed",
      "signal" : "number",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Zoom speed"
      }
    },
    {
      "direction" : "input",
      "id" : "E8539E2A-51F8-4CCB-88E4-531CDC3902E2",
      "label" : "Pause",
      "signal" : "number",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Pause"
      }
    },
    {
      "direction" : "input",
      "id" : "5A494748-F9E1-4AEE-9B0F-9E26C9134CEE",
      "label" : "Reset",
      "signal" : "event",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Reset"
      }
    },
    {
      "direction" : "input",
      "id" : "8441879E-7BC6-4A28-A8E4-24D2685C8A65",
      "label" : "Touch",
      "signal" : "number",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Touch"
      }
    },
    {
      "direction" : "input",
      "id" : "6D853E94-87E5-4467-BCE2-E3C0F440F169",
      "label" : "Family",
      "signal" : "number",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Family"
      }
    },
    {
      "direction" : "input",
      "id" : "C97762ED-EBB4-4923-BE41-E11576CCA4F2",
      "label" : "Zoom",
      "signal" : "number",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Zoom"
      }
    },
    {
      "direction" : "input",
      "id" : "AE1CD8E3-AAA4-4724-82F0-43DC4B619D5F",
      "label" : "Center X",
      "signal" : "number",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Center X"
      }
    },
    {
      "direction" : "input",
      "id" : "4092645B-9D2B-4758-BF3A-8474ADA129B3",
      "label" : "Center Y",
      "signal" : "number",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Center Y"
      }
    },
    {
      "direction" : "input",
      "id" : "04A6089A-6BAE-4986-B7F7-23E0C042CF13",
      "label" : "Iterations",
      "signal" : "number",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Iterations"
      }
    },
    {
      "direction" : "input",
      "id" : "113BA328-F5A4-449B-B0A1-AC23E398B496",
      "label" : "Palette",
      "signal" : "number",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Palette"
      }
    },
    {
      "direction" : "input",
      "id" : "CBB2E671-C023-4900-AA80-2F562A8747EE",
      "label" : "Offset",
      "signal" : "number",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Offset"
      }
    },
    {
      "direction" : "input",
      "id" : "281A397D-027E-41ED-897E-7867F9FD6CBE",
      "label" : "Cycle speed",
      "signal" : "number",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Cycle speed"
      }
    },
    {
      "direction" : "input",
      "id" : "124B0FDB-34D5-4E7E-B3AB-97157C8B899C",
      "label" : "Color scale",
      "signal" : "number",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Color scale"
      }
    },
    {
      "direction" : "input",
      "id" : "CEF11B5C-57C3-445E-964A-83D8A650B40C",
      "label" : "Power",
      "signal" : "number",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Power"
      }
    },
    {
      "direction" : "input",
      "id" : "F88A4ED5-347E-40D8-A721-63923A89432F",
      "label" : "Julia imaginary",
      "signal" : "number",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Julia imaginary"
      }
    },
    {
      "direction" : "input",
      "id" : "6D1F6E5C-4DA8-4885-BCAA-E27A976C37AA",
      "label" : "Julia real",
      "signal" : "number",
      "socket" : {
        "id" : "35072939-A4FE-40CA-8028-CB42A60E07CF",
        "name" : "A"
      }
    },
    {
      "direction" : "input",
      "id" : "E1AFD658-2A60-4F91-91F8-39275664610B",
      "label" : "Beat depth",
      "signal" : "number",
      "socket" : {
        "id" : "D8141EBE-D063-4F8B-ADD7-3AD617A8E407",
        "name" : "Value"
      }
    },
    {
      "direction" : "input",
      "id" : "273419CF-A66A-4A38-8439-7609E569E3DB",
      "label" : "Sparks",
      "signal" : "number",
      "socket" : {
        "id" : "164520A4-36CC-48B9-8D30-3F4A7EE1663C",
        "name" : "Opacity"
      }
    },
    {
      "direction" : "input",
      "id" : "2AFFBC88-89B1-4A18-8255-CF923ECAE20E",
      "label" : "Bloom",
      "signal" : "number",
      "socket" : {
        "id" : "6A7EDCAF-3DF7-49C9-8C0A-572146179CE3",
        "name" : "Intensity"
      }
    },
    {
      "direction" : "input",
      "id" : "3698D6B7-0C47-4C90-94A7-BBC1F9B64353",
      "label" : "Interior",
      "signal" : "color",
      "socket" : {
        "id" : "2DF0E898-1B2E-4F10-B61C-344AFB7643AC",
        "name" : "Interior"
      }
    }
  ],
  "presets" : [
    {
      "id" : "490473A1-83A4-4383-982E-355DBBF0E35B",
      "name" : "Seahorse flight",
      "values" : {
        "@04A6089A-6BAE-4986-B7F7-23E0C042CF13" : {
          "number" : {
            "_0" : 144
          }
        },
        "@113BA328-F5A4-449B-B0A1-AC23E398B496" : {
          "number" : {
            "_0" : 0
          }
        },
        "@124B0FDB-34D5-4E7E-B3AB-97157C8B899C" : {
          "number" : {
            "_0" : 0.6
          }
        },
        "@273419CF-A66A-4A38-8439-7609E569E3DB" : {
          "number" : {
            "_0" : 0.52
          }
        },
        "@281A397D-027E-41ED-897E-7867F9FD6CBE" : {
          "number" : {
            "_0" : 0.022
          }
        },
        "@29CA287A-9B44-4C61-8E3B-D8EAC7C04B3B" : {
          "number" : {
            "_0" : 0.27
          }
        },
        "@2AFFBC88-89B1-4A18-8255-CF923ECAE20E" : {
          "number" : {
            "_0" : 0.11
          }
        },
        "@3698D6B7-0C47-4C90-94A7-BBC1F9B64353" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.06,
              "g" : 0.021,
              "r" : 0.012
            }
          }
        },
        "@4092645B-9D2B-4758-BF3A-8474ADA129B3" : {
          "number" : {
            "_0" : 0.1318259
          }
        },
        "@6D1F6E5C-4DA8-4885-BCAA-E27A976C37AA" : {
          "number" : {
            "_0" : -0.8
          }
        },
        "@6D853E94-87E5-4467-BCE2-E3C0F440F169" : {
          "number" : {
            "_0" : 0
          }
        },
        "@8441879E-7BC6-4A28-A8E4-24D2685C8A65" : {
          "number" : {
            "_0" : 1
          }
        },
        "@AE1CD8E3-AAA4-4724-82F0-43DC4B619D5F" : {
          "number" : {
            "_0" : -0.7436439
          }
        },
        "@C97762ED-EBB4-4923-BE41-E11576CCA4F2" : {
          "number" : {
            "_0" : 7.35
          }
        },
        "@CBB2E671-C023-4900-AA80-2F562A8747EE" : {
          "number" : {
            "_0" : 0.11
          }
        },
        "@CEF11B5C-57C3-445E-964A-83D8A650B40C" : {
          "number" : {
            "_0" : 3
          }
        },
        "@E1AFD658-2A60-4F91-91F8-39275664610B" : {
          "number" : {
            "_0" : 0.45
          }
        },
        "@E8539E2A-51F8-4CCB-88E4-531CDC3902E2" : {
          "number" : {
            "_0" : 0
          }
        },
        "@F88A4ED5-347E-40D8-A721-63923A89432F" : {
          "number" : {
            "_0" : 0.156
          }
        }
      }
    },
    {
      "id" : "8F3AA726-49CF-4003-AE01-0472DF97AF02",
      "name" : "Julia on the beat",
      "values" : {
        "@04A6089A-6BAE-4986-B7F7-23E0C042CF13" : {
          "number" : {
            "_0" : 144
          }
        },
        "@113BA328-F5A4-449B-B0A1-AC23E398B496" : {
          "number" : {
            "_0" : 2
          }
        },
        "@124B0FDB-34D5-4E7E-B3AB-97157C8B899C" : {
          "number" : {
            "_0" : 0.6
          }
        },
        "@273419CF-A66A-4A38-8439-7609E569E3DB" : {
          "number" : {
            "_0" : 0.52
          }
        },
        "@281A397D-027E-41ED-897E-7867F9FD6CBE" : {
          "number" : {
            "_0" : 0.022
          }
        },
        "@29CA287A-9B44-4C61-8E3B-D8EAC7C04B3B" : {
          "number" : {
            "_0" : 0
          }
        },
        "@2AFFBC88-89B1-4A18-8255-CF923ECAE20E" : {
          "number" : {
            "_0" : 0.11
          }
        },
        "@3698D6B7-0C47-4C90-94A7-BBC1F9B64353" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.06,
              "g" : 0.021,
              "r" : 0.012
            }
          }
        },
        "@4092645B-9D2B-4758-BF3A-8474ADA129B3" : {
          "number" : {
            "_0" : 0
          }
        },
        "@6D1F6E5C-4DA8-4885-BCAA-E27A976C37AA" : {
          "number" : {
            "_0" : -0.8
          }
        },
        "@6D853E94-87E5-4467-BCE2-E3C0F440F169" : {
          "number" : {
            "_0" : 1
          }
        },
        "@8441879E-7BC6-4A28-A8E4-24D2685C8A65" : {
          "number" : {
            "_0" : 1
          }
        },
        "@AE1CD8E3-AAA4-4724-82F0-43DC4B619D5F" : {
          "number" : {
            "_0" : 0
          }
        },
        "@C97762ED-EBB4-4923-BE41-E11576CCA4F2" : {
          "number" : {
            "_0" : 0.39
          }
        },
        "@CBB2E671-C023-4900-AA80-2F562A8747EE" : {
          "number" : {
            "_0" : 0.06
          }
        },
        "@CEF11B5C-57C3-445E-964A-83D8A650B40C" : {
          "number" : {
            "_0" : 3
          }
        },
        "@E1AFD658-2A60-4F91-91F8-39275664610B" : {
          "number" : {
            "_0" : 0.45
          }
        },
        "@E8539E2A-51F8-4CCB-88E4-531CDC3902E2" : {
          "number" : {
            "_0" : 0
          }
        },
        "@F88A4ED5-347E-40D8-A721-63923A89432F" : {
          "number" : {
            "_0" : 0.156
          }
        }
      }
    },
    {
      "id" : "A7ED69A6-723C-4FAD-AE95-FB24C789157D",
      "name" : "Burning Ship",
      "values" : {
        "@04A6089A-6BAE-4986-B7F7-23E0C042CF13" : {
          "number" : {
            "_0" : 144
          }
        },
        "@113BA328-F5A4-449B-B0A1-AC23E398B496" : {
          "number" : {
            "_0" : 1
          }
        },
        "@124B0FDB-34D5-4E7E-B3AB-97157C8B899C" : {
          "number" : {
            "_0" : 0.43
          }
        },
        "@273419CF-A66A-4A38-8439-7609E569E3DB" : {
          "number" : {
            "_0" : 0.52
          }
        },
        "@281A397D-027E-41ED-897E-7867F9FD6CBE" : {
          "number" : {
            "_0" : 0.022
          }
        },
        "@29CA287A-9B44-4C61-8E3B-D8EAC7C04B3B" : {
          "number" : {
            "_0" : 0.17
          }
        },
        "@2AFFBC88-89B1-4A18-8255-CF923ECAE20E" : {
          "number" : {
            "_0" : 0.11
          }
        },
        "@3698D6B7-0C47-4C90-94A7-BBC1F9B64353" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.06,
              "g" : 0.021,
              "r" : 0.012
            }
          }
        },
        "@4092645B-9D2B-4758-BF3A-8474ADA129B3" : {
          "number" : {
            "_0" : -0.035
          }
        },
        "@6D1F6E5C-4DA8-4885-BCAA-E27A976C37AA" : {
          "number" : {
            "_0" : -0.8
          }
        },
        "@6D853E94-87E5-4467-BCE2-E3C0F440F169" : {
          "number" : {
            "_0" : 2
          }
        },
        "@8441879E-7BC6-4A28-A8E4-24D2685C8A65" : {
          "number" : {
            "_0" : 1
          }
        },
        "@AE1CD8E3-AAA4-4724-82F0-43DC4B619D5F" : {
          "number" : {
            "_0" : -1.755
          }
        },
        "@C97762ED-EBB4-4923-BE41-E11576CCA4F2" : {
          "number" : {
            "_0" : 4.35
          }
        },
        "@CBB2E671-C023-4900-AA80-2F562A8747EE" : {
          "number" : {
            "_0" : 0.02
          }
        },
        "@CEF11B5C-57C3-445E-964A-83D8A650B40C" : {
          "number" : {
            "_0" : 3
          }
        },
        "@E1AFD658-2A60-4F91-91F8-39275664610B" : {
          "number" : {
            "_0" : 0.45
          }
        },
        "@E8539E2A-51F8-4CCB-88E4-531CDC3902E2" : {
          "number" : {
            "_0" : 0
          }
        },
        "@F88A4ED5-347E-40D8-A721-63923A89432F" : {
          "number" : {
            "_0" : 0.156
          }
        }
      }
    },
    {
      "id" : "3D98DD44-A693-492C-8D72-44A805925828",
      "name" : "Multibrot · five",
      "values" : {
        "@04A6089A-6BAE-4986-B7F7-23E0C042CF13" : {
          "number" : {
            "_0" : 144
          }
        },
        "@113BA328-F5A4-449B-B0A1-AC23E398B496" : {
          "number" : {
            "_0" : 0
          }
        },
        "@124B0FDB-34D5-4E7E-B3AB-97157C8B899C" : {
          "number" : {
            "_0" : 1.35
          }
        },
        "@273419CF-A66A-4A38-8439-7609E569E3DB" : {
          "number" : {
            "_0" : 0.52
          }
        },
        "@281A397D-027E-41ED-897E-7867F9FD6CBE" : {
          "number" : {
            "_0" : 0.022
          }
        },
        "@29CA287A-9B44-4C61-8E3B-D8EAC7C04B3B" : {
          "number" : {
            "_0" : 0
          }
        },
        "@2AFFBC88-89B1-4A18-8255-CF923ECAE20E" : {
          "number" : {
            "_0" : 0.11
          }
        },
        "@3698D6B7-0C47-4C90-94A7-BBC1F9B64353" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.06,
              "g" : 0.021,
              "r" : 0.012
            }
          }
        },
        "@4092645B-9D2B-4758-BF3A-8474ADA129B3" : {
          "number" : {
            "_0" : 0
          }
        },
        "@6D1F6E5C-4DA8-4885-BCAA-E27A976C37AA" : {
          "number" : {
            "_0" : -0.8
          }
        },
        "@6D853E94-87E5-4467-BCE2-E3C0F440F169" : {
          "number" : {
            "_0" : 3
          }
        },
        "@8441879E-7BC6-4A28-A8E4-24D2685C8A65" : {
          "number" : {
            "_0" : 1
          }
        },
        "@AE1CD8E3-AAA4-4724-82F0-43DC4B619D5F" : {
          "number" : {
            "_0" : 0
          }
        },
        "@C97762ED-EBB4-4923-BE41-E11576CCA4F2" : {
          "number" : {
            "_0" : 0.21
          }
        },
        "@CBB2E671-C023-4900-AA80-2F562A8747EE" : {
          "number" : {
            "_0" : 0.04
          }
        },
        "@CEF11B5C-57C3-445E-964A-83D8A650B40C" : {
          "number" : {
            "_0" : 5
          }
        },
        "@E1AFD658-2A60-4F91-91F8-39275664610B" : {
          "number" : {
            "_0" : 0.45
          }
        },
        "@E8539E2A-51F8-4CCB-88E4-531CDC3902E2" : {
          "number" : {
            "_0" : 0
          }
        },
        "@F88A4ED5-347E-40D8-A721-63923A89432F" : {
          "number" : {
            "_0" : 0.156
          }
        }
      }
    }
  ],
  "surface" : {
    "autoPlay" : false,
    "automation" : [

    ],
    "background" : {
      "a" : 1,
      "b" : 0.05,
      "g" : 0.025,
      "r" : 0.022
    },
    "color" : {
      "a" : 1,
      "b" : 0.87,
      "g" : 1,
      "r" : 0.2
    },
    "duration" : 16,
    "installation" : false,
    "instructions" : "Open Pad, drag to pan and pinch to zoom. Pause stops the flight. Reverse with a negative speed. Reset returns to the selected view. Choose Julia to see the four-beat pattern.",
    "loop" : true,
    "saveState" : false,
    "title" : "Spiral Atlas",
    "typography" : "Rounded",
    "widgets" : [
      {
        "id" : "00000000-0000-0000-0000-000000000100",
        "kind" : "Presets",
        "name" : "Looks"
      },
      {
        "id" : "29CA287A-9B44-4C61-8E3B-D8EAC7C04B3B",
        "kind" : "Slider",
        "name" : "Zoom speed",
        "port" : "29CA287A-9B44-4C61-8E3B-D8EAC7C04B3B"
      },
      {
        "id" : "E8539E2A-51F8-4CCB-88E4-531CDC3902E2",
        "kind" : "Slider",
        "name" : "Pause",
        "port" : "E8539E2A-51F8-4CCB-88E4-531CDC3902E2"
      },
      {
        "id" : "5A494748-F9E1-4AEE-9B0F-9E26C9134CEE",
        "kind" : "Button",
        "name" : "Reset",
        "port" : "5A494748-F9E1-4AEE-9B0F-9E26C9134CEE"
      },
      {
        "id" : "8441879E-7BC6-4A28-A8E4-24D2685C8A65",
        "kind" : "Slider",
        "name" : "Touch",
        "port" : "8441879E-7BC6-4A28-A8E4-24D2685C8A65"
      },
      {
        "id" : "6D853E94-87E5-4467-BCE2-E3C0F440F169",
        "kind" : "Slider",
        "name" : "Family",
        "port" : "6D853E94-87E5-4467-BCE2-E3C0F440F169"
      },
      {
        "id" : "C97762ED-EBB4-4923-BE41-E11576CCA4F2",
        "kind" : "Slider",
        "name" : "Zoom",
        "port" : "C97762ED-EBB4-4923-BE41-E11576CCA4F2"
      },
      {
        "id" : "AE1CD8E3-AAA4-4724-82F0-43DC4B619D5F",
        "kind" : "Slider",
        "name" : "Center X",
        "port" : "AE1CD8E3-AAA4-4724-82F0-43DC4B619D5F"
      },
      {
        "id" : "4092645B-9D2B-4758-BF3A-8474ADA129B3",
        "kind" : "Slider",
        "name" : "Center Y",
        "port" : "4092645B-9D2B-4758-BF3A-8474ADA129B3"
      },
      {
        "id" : "04A6089A-6BAE-4986-B7F7-23E0C042CF13",
        "kind" : "Slider",
        "name" : "Iterations",
        "port" : "04A6089A-6BAE-4986-B7F7-23E0C042CF13"
      },
      {
        "id" : "113BA328-F5A4-449B-B0A1-AC23E398B496",
        "kind" : "Slider",
        "name" : "Palette",
        "port" : "113BA328-F5A4-449B-B0A1-AC23E398B496"
      },
      {
        "id" : "CBB2E671-C023-4900-AA80-2F562A8747EE",
        "kind" : "Slider",
        "name" : "Offset",
        "port" : "CBB2E671-C023-4900-AA80-2F562A8747EE"
      },
      {
        "id" : "281A397D-027E-41ED-897E-7867F9FD6CBE",
        "kind" : "Slider",
        "name" : "Cycle speed",
        "port" : "281A397D-027E-41ED-897E-7867F9FD6CBE"
      },
      {
        "id" : "124B0FDB-34D5-4E7E-B3AB-97157C8B899C",
        "kind" : "Slider",
        "name" : "Color scale",
        "port" : "124B0FDB-34D5-4E7E-B3AB-97157C8B899C"
      },
      {
        "id" : "CEF11B5C-57C3-445E-964A-83D8A650B40C",
        "kind" : "Slider",
        "name" : "Power",
        "port" : "CEF11B5C-57C3-445E-964A-83D8A650B40C"
      },
      {
        "id" : "F88A4ED5-347E-40D8-A721-63923A89432F",
        "kind" : "Slider",
        "name" : "Julia imaginary",
        "port" : "F88A4ED5-347E-40D8-A721-63923A89432F"
      },
      {
        "id" : "6D1F6E5C-4DA8-4885-BCAA-E27A976C37AA",
        "kind" : "Slider",
        "name" : "Julia real",
        "port" : "6D1F6E5C-4DA8-4885-BCAA-E27A976C37AA"
      },
      {
        "id" : "E1AFD658-2A60-4F91-91F8-39275664610B",
        "kind" : "Slider",
        "name" : "Beat depth",
        "port" : "E1AFD658-2A60-4F91-91F8-39275664610B"
      },
      {
        "id" : "273419CF-A66A-4A38-8439-7609E569E3DB",
        "kind" : "Slider",
        "name" : "Sparks",
        "port" : "273419CF-A66A-4A38-8439-7609E569E3DB"
      },
      {
        "id" : "2AFFBC88-89B1-4A18-8255-CF923ECAE20E",
        "kind" : "Slider",
        "name" : "Bloom",
        "port" : "2AFFBC88-89B1-4A18-8255-CF923ECAE20E"
      },
      {
        "id" : "00000000-0000-0000-0000-000000000200",
        "kind" : "Multitouch",
        "name" : "Pad"
      }
    ]
  },
  "version" : 11
}