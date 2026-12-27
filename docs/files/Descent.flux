{
  "fadeSeconds" : 0,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "76BE562A-B7E2-400C-91A4-0BBD1736F2D4",
        "name" : "Phase"
      },
      "target" : {
        "id" : "8EADF99D-1B3A-4440-B4FF-8E89A4B61840",
        "name" : "Phase"
      }
    },
    {
      "source" : {
        "id" : "8EADF99D-1B3A-4440-B4FF-8E89A4B61840",
        "name" : "Phase"
      },
      "target" : {
        "id" : "DA731F3F-9414-4B7F-AB5B-8D9F0764BF06",
        "name" : "Phase"
      }
    },
    {
      "source" : {
        "id" : "76BE562A-B7E2-400C-91A4-0BBD1736F2D4",
        "name" : "Progress"
      },
      "target" : {
        "id" : "B476FB6F-E2D5-4F0E-8757-FBEFF5F293DB",
        "name" : "progress"
      }
    },
    {
      "source" : {
        "id" : "B476FB6F-E2D5-4F0E-8757-FBEFF5F293DB",
        "name" : "Value"
      },
      "target" : {
        "id" : "DA731F3F-9414-4B7F-AB5B-8D9F0764BF06",
        "name" : "Flow"
      }
    },
    {
      "source" : {
        "id" : "76BE562A-B7E2-400C-91A4-0BBD1736F2D4",
        "name" : "Phase"
      },
      "target" : {
        "id" : "F224FACB-A26B-4658-9769-47DD0F770C3E",
        "name" : "Phase"
      }
    },
    {
      "source" : {
        "id" : "F224FACB-A26B-4658-9769-47DD0F770C3E",
        "name" : "Audio"
      },
      "target" : {
        "id" : "592CC216-102C-474F-AA1B-5B707AC7623A",
        "name" : "Audio"
      }
    },
    {
      "source" : {
        "id" : "DA731F3F-9414-4B7F-AB5B-8D9F0764BF06",
        "name" : "Image"
      },
      "target" : {
        "id" : "FCC75CBB-3E56-4472-A4BD-45AACD1E551E",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "FCC75CBB-3E56-4472-A4BD-45AACD1E551E",
        "name" : "Image"
      },
      "target" : {
        "id" : "4137A2C0-A023-485C-A0A1-ABADD3C4DF5D",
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
      "id" : "76BE562A-B7E2-400C-91A4-0BBD1736F2D4",
      "kind" : "Frequency Journey",
      "numbers" : {
        "Calibration" : 0,
        "High" : 12,
        "Low" : 6,
        "Minutes" : 20
      },
      "position" : [
        0,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "DA731F3F-9414-4B7F-AB5B-8D9F0764BF06",
      "kind" : "Cymatics",
      "numbers" : {
        "Motion" : 0.66,
        "Order" : 5,
        "Radius" : 0.91
      },
      "position" : [
        636,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "B476FB6F-E2D5-4F0E-8757-FBEFF5F293DB",
      "kind" : "Expression",
      "numbers" : {

      },
      "position" : [
        318,
        410
      ],
      "text" : "smoothstep(0.15, 0.6, progress) * (1 - smoothstep(0.85, 1, progress))"
    },
    {
      "colors" : {

      },
      "id" : "8EADF99D-1B3A-4440-B4FF-8E89A4B61840",
      "kind" : "Harmonic Divider",
      "numbers" : {
        "Divide" : 128
      },
      "position" : [
        318,
        0
      ],
      "title" : "÷ 128"
    },
    {
      "colors" : {

      },
      "id" : "F224FACB-A26B-4658-9769-47DD0F770C3E",
      "kind" : "Binaural Oscillator",
      "numbers" : {
        "Gate" : 1,
        "Level" : 0.12,
        "Reference" : 200
      },
      "position" : [
        318,
        890
      ]
    },
    {
      "colors" : {

      },
      "id" : "592CC216-102C-474F-AA1B-5B707AC7623A",
      "kind" : "Audio Output",
      "numbers" : {

      },
      "position" : [
        636,
        890
      ]
    },
    {
      "colors" : {

      },
      "id" : "FCC75CBB-3E56-4472-A4BD-45AACD1E551E",
      "kind" : "Bloom",
      "numbers" : {
        "Intensity" : 0.22,
        "Radius" : 8
      },
      "position" : [
        954,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "4137A2C0-A023-485C-A0A1-ABADD3C4DF5D",
      "kind" : "Render",
      "numbers" : {
        "Glow" : 0.06
      },
      "position" : [
        1272,
        0
      ]
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "95D86F52-069B-4A1D-A2EB-6B1E6F5BAF41",
      "label" : "Radius",
      "signal" : "number",
      "socket" : {
        "id" : "DA731F3F-9414-4B7F-AB5B-8D9F0764BF06",
        "name" : "Radius"
      }
    },
    {
      "direction" : "input",
      "id" : "1D3A6E3C-5481-4D82-B527-F7CAD6E1D927",
      "label" : "Order",
      "signal" : "number",
      "socket" : {
        "id" : "DA731F3F-9414-4B7F-AB5B-8D9F0764BF06",
        "name" : "Order"
      }
    },
    {
      "direction" : "input",
      "id" : "63B7FEA2-770C-4166-954C-4FA651CEE899",
      "label" : "Motion",
      "signal" : "number",
      "socket" : {
        "id" : "DA731F3F-9414-4B7F-AB5B-8D9F0764BF06",
        "name" : "Motion"
      }
    },
    {
      "direction" : "input",
      "id" : "86B95C86-867D-4C49-A69C-FBD40D5F41EE",
      "label" : "Minutes",
      "signal" : "number",
      "socket" : {
        "id" : "76BE562A-B7E2-400C-91A4-0BBD1736F2D4",
        "name" : "Minutes"
      }
    },
    {
      "direction" : "input",
      "id" : "884C9555-EA5B-4CF7-80E0-71D734F299F9",
      "label" : "High",
      "signal" : "number",
      "socket" : {
        "id" : "76BE562A-B7E2-400C-91A4-0BBD1736F2D4",
        "name" : "High"
      }
    },
    {
      "direction" : "input",
      "id" : "8F6500AE-1EAD-4772-A7CE-F46E9CE30D44",
      "label" : "Low",
      "signal" : "number",
      "socket" : {
        "id" : "76BE562A-B7E2-400C-91A4-0BBD1736F2D4",
        "name" : "Low"
      }
    },
    {
      "direction" : "input",
      "id" : "DE051210-CBA3-4C22-9E94-66DCB3615D62",
      "label" : "Reference",
      "signal" : "number",
      "socket" : {
        "id" : "F224FACB-A26B-4658-9769-47DD0F770C3E",
        "name" : "Reference"
      }
    },
    {
      "direction" : "input",
      "id" : "3AFB2CCE-73C6-4711-81AD-1BF39A44A80F",
      "label" : "Level",
      "signal" : "number",
      "socket" : {
        "id" : "F224FACB-A26B-4658-9769-47DD0F770C3E",
        "name" : "Level"
      }
    },
    {
      "direction" : "input",
      "id" : "C750AB82-B66A-4DA7-8559-D33762498855",
      "label" : "Gate",
      "signal" : "number",
      "socket" : {
        "id" : "F224FACB-A26B-4658-9769-47DD0F770C3E",
        "name" : "Gate"
      }
    },
    {
      "direction" : "input",
      "id" : "913ED861-F32F-4FDF-B0B5-E255C63E96C4",
      "label" : "Calibration",
      "signal" : "number",
      "socket" : {
        "id" : "76BE562A-B7E2-400C-91A4-0BBD1736F2D4",
        "name" : "Calibration"
      }
    },
    {
      "direction" : "output",
      "id" : "CC56D03E-B6D9-43DB-844E-9D2A93C5CD65",
      "label" : "Phase",
      "signal" : "phase",
      "socket" : {
        "id" : "8EADF99D-1B3A-4440-B4FF-8E89A4B61840",
        "name" : "Phase"
      }
    },
    {
      "direction" : "output",
      "id" : "79255A3B-260B-410B-BE34-4728427121A8",
      "label" : "Progress",
      "signal" : "number",
      "socket" : {
        "id" : "76BE562A-B7E2-400C-91A4-0BBD1736F2D4",
        "name" : "Progress"
      }
    },
    {
      "direction" : "output",
      "id" : "0D8D9E03-5C32-4069-B856-D325CEDFD9A9",
      "label" : "Difference",
      "signal" : "number",
      "socket" : {
        "id" : "76BE562A-B7E2-400C-91A4-0BBD1736F2D4",
        "name" : "Frequency"
      }
    },
    {
      "direction" : "input",
      "id" : "F7AA1340-520A-49D7-8F72-AC9320C56F0A",
      "label" : "Bloom",
      "signal" : "number",
      "socket" : {
        "id" : "FCC75CBB-3E56-4472-A4BD-45AACD1E551E",
        "name" : "Intensity"
      }
    }
  ],
  "presets" : [
    {
      "id" : "A8AA4078-31B6-4491-AF33-0C2CB0212F1C",
      "name" : "Descent",
      "values" : {
        "@1D3A6E3C-5481-4D82-B527-F7CAD6E1D927" : {
          "number" : {
            "_0" : 5
          }
        },
        "@63B7FEA2-770C-4166-954C-4FA651CEE899" : {
          "number" : {
            "_0" : 0.66
          }
        },
        "@884C9555-EA5B-4CF7-80E0-71D734F299F9" : {
          "number" : {
            "_0" : 12
          }
        },
        "@8F6500AE-1EAD-4772-A7CE-F46E9CE30D44" : {
          "number" : {
            "_0" : 6
          }
        },
        "@95D86F52-069B-4A1D-A2EB-6B1E6F5BAF41" : {
          "number" : {
            "_0" : 0.91
          }
        },
        "@DE051210-CBA3-4C22-9E94-66DCB3615D62" : {
          "number" : {
            "_0" : 200
          }
        },
        "@F7AA1340-520A-49D7-8F72-AC9320C56F0A" : {
          "number" : {
            "_0" : 0.22
          }
        }
      }
    },
    {
      "id" : "D2ADEE7F-2610-4337-ABD9-524BBC5A35C6",
      "name" : "Crystal",
      "values" : {
        "@1D3A6E3C-5481-4D82-B527-F7CAD6E1D927" : {
          "number" : {
            "_0" : 8
          }
        },
        "@63B7FEA2-770C-4166-954C-4FA651CEE899" : {
          "number" : {
            "_0" : 0.66
          }
        },
        "@884C9555-EA5B-4CF7-80E0-71D734F299F9" : {
          "number" : {
            "_0" : 12
          }
        },
        "@8F6500AE-1EAD-4772-A7CE-F46E9CE30D44" : {
          "number" : {
            "_0" : 6
          }
        },
        "@95D86F52-069B-4A1D-A2EB-6B1E6F5BAF41" : {
          "number" : {
            "_0" : 0.8
          }
        },
        "@DE051210-CBA3-4C22-9E94-66DCB3615D62" : {
          "number" : {
            "_0" : 200
          }
        },
        "@F7AA1340-520A-49D7-8F72-AC9320C56F0A" : {
          "number" : {
            "_0" : 0.22
          }
        }
      }
    },
    {
      "id" : "87E557B5-3AF9-4C25-8BF0-1FE2F0E920FF",
      "name" : "Rosette",
      "values" : {
        "@1D3A6E3C-5481-4D82-B527-F7CAD6E1D927" : {
          "number" : {
            "_0" : 4
          }
        },
        "@63B7FEA2-770C-4166-954C-4FA651CEE899" : {
          "number" : {
            "_0" : 0.66
          }
        },
        "@884C9555-EA5B-4CF7-80E0-71D734F299F9" : {
          "number" : {
            "_0" : 12
          }
        },
        "@8F6500AE-1EAD-4772-A7CE-F46E9CE30D44" : {
          "number" : {
            "_0" : 6
          }
        },
        "@95D86F52-069B-4A1D-A2EB-6B1E6F5BAF41" : {
          "number" : {
            "_0" : 1.12
          }
        },
        "@DE051210-CBA3-4C22-9E94-66DCB3615D62" : {
          "number" : {
            "_0" : 200
          }
        },
        "@F7AA1340-520A-49D7-8F72-AC9320C56F0A" : {
          "number" : {
            "_0" : 0.22
          }
        }
      }
    },
    {
      "id" : "31663D0B-CEA5-4590-B766-06872FA44F53",
      "name" : "Wide arc",
      "values" : {
        "@1D3A6E3C-5481-4D82-B527-F7CAD6E1D927" : {
          "number" : {
            "_0" : 3
          }
        },
        "@63B7FEA2-770C-4166-954C-4FA651CEE899" : {
          "number" : {
            "_0" : 0.82
          }
        },
        "@884C9555-EA5B-4CF7-80E0-71D734F299F9" : {
          "number" : {
            "_0" : 12
          }
        },
        "@8F6500AE-1EAD-4772-A7CE-F46E9CE30D44" : {
          "number" : {
            "_0" : 6
          }
        },
        "@95D86F52-069B-4A1D-A2EB-6B1E6F5BAF41" : {
          "number" : {
            "_0" : 1.26
          }
        },
        "@DE051210-CBA3-4C22-9E94-66DCB3615D62" : {
          "number" : {
            "_0" : 200
          }
        },
        "@F7AA1340-520A-49D7-8F72-AC9320C56F0A" : {
          "number" : {
            "_0" : 0.22
          }
        }
      }
    },
    {
      "id" : "F70BDCC3-77F2-4C95-BC76-D3DF2B05600C",
      "name" : "In miniature",
      "values" : {
        "@1D3A6E3C-5481-4D82-B527-F7CAD6E1D927" : {
          "number" : {
            "_0" : 6
          }
        },
        "@63B7FEA2-770C-4166-954C-4FA651CEE899" : {
          "number" : {
            "_0" : 0.24
          }
        },
        "@884C9555-EA5B-4CF7-80E0-71D734F299F9" : {
          "number" : {
            "_0" : 12
          }
        },
        "@8F6500AE-1EAD-4772-A7CE-F46E9CE30D44" : {
          "number" : {
            "_0" : 6
          }
        },
        "@95D86F52-069B-4A1D-A2EB-6B1E6F5BAF41" : {
          "number" : {
            "_0" : 0.61
          }
        },
        "@DE051210-CBA3-4C22-9E94-66DCB3615D62" : {
          "number" : {
            "_0" : 200
          }
        },
        "@F7AA1340-520A-49D7-8F72-AC9320C56F0A" : {
          "number" : {
            "_0" : 0.22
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
      "b" : 0.38,
      "g" : 0.75,
      "r" : 0.95
    },
    "duration" : 1200,
    "installation" : false,
    "instructions" : "Watch the plate dissolve into waves and return. Lower Minutes to preview the full arc. For sound, use stereo headphones at low volume and enable Sound.",
    "loop" : false,
    "saveState" : false,
    "title" : "Descent",
    "typography" : "Rounded",
    "widgets" : [
      {
        "id" : "06BB96BE-9FC0-4FC8-9617-3EF09CC0F0F4",
        "kind" : "Presets",
        "name" : "Looks"
      },
      {
        "id" : "24922D35-A297-484B-85CA-66E5ED302735",
        "kind" : "Slider",
        "name" : "Radius",
        "port" : "95D86F52-069B-4A1D-A2EB-6B1E6F5BAF41"
      },
      {
        "id" : "80D24D5F-3182-43C8-9101-9924F0746F53",
        "kind" : "Slider",
        "name" : "Order",
        "port" : "1D3A6E3C-5481-4D82-B527-F7CAD6E1D927"
      },
      {
        "id" : "ACEDB22C-5103-4A63-9104-FC91BB4D7364",
        "kind" : "Slider",
        "name" : "Motion",
        "port" : "63B7FEA2-770C-4166-954C-4FA651CEE899"
      },
      {
        "id" : "1081500B-16DB-48C5-AB8B-D43FA4DD33D3",
        "kind" : "Slider",
        "name" : "Minutes",
        "port" : "86B95C86-867D-4C49-A69C-FBD40D5F41EE"
      },
      {
        "id" : "80E1D2EC-5F38-480E-991A-7F782A2CD085",
        "kind" : "Slider",
        "name" : "High",
        "port" : "884C9555-EA5B-4CF7-80E0-71D734F299F9"
      },
      {
        "id" : "CF531298-45CF-46BC-A8F9-87DCEE7F0C57",
        "kind" : "Slider",
        "name" : "Low",
        "port" : "8F6500AE-1EAD-4772-A7CE-F46E9CE30D44"
      },
      {
        "id" : "545B44D3-112D-41D7-B734-133EBC300646",
        "kind" : "Slider",
        "name" : "Reference",
        "port" : "DE051210-CBA3-4C22-9E94-66DCB3615D62"
      },
      {
        "id" : "4B5FB91C-5B2F-44A2-BF63-BF9C7EEE0648",
        "kind" : "Slider",
        "name" : "Level",
        "port" : "3AFB2CCE-73C6-4711-81AD-1BF39A44A80F"
      },
      {
        "id" : "CFDA09CE-5F5D-4E70-B7D5-EC1A616D1B04",
        "kind" : "Slider",
        "name" : "Gate",
        "port" : "C750AB82-B66A-4DA7-8559-D33762498855"
      },
      {
        "id" : "24B3165B-C71B-4077-B27E-E7DE1642B06E",
        "kind" : "Slider",
        "name" : "Calibration",
        "port" : "913ED861-F32F-4FDF-B0B5-E255C63E96C4"
      },
      {
        "id" : "6938F3C5-46FC-4799-8D1E-873EBABFD97D",
        "kind" : "Meter",
        "name" : "Progress",
        "port" : "79255A3B-260B-410B-BE34-4728427121A8"
      },
      {
        "id" : "56E42CE0-D643-4BDD-8254-244B5CE9D1D5",
        "kind" : "Meter",
        "name" : "Difference",
        "port" : "0D8D9E03-5C32-4069-B856-D325CEDFD9A9"
      },
      {
        "id" : "A9D0F854-6DAD-4DEE-8B65-181946D7226B",
        "kind" : "Slider",
        "name" : "Bloom",
        "port" : "F7AA1340-520A-49D7-8F72-AC9320C56F0A"
      },
      {
        "id" : "63974BA0-63F8-4DBE-9827-D284E5FEE0A9",
        "kind" : "Multitouch",
        "name" : "Pad"
      }
    ]
  },
  "version" : 10
}