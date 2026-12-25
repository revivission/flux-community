{
  "fadeSeconds" : 0,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
        "name" : "Energy"
      },
      "target" : {
        "id" : "D467F8E3-70E2-4302-A349-3093CEAB724D",
        "name" : "Value"
      }
    },
    {
      "source" : {
        "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
        "name" : "Pulse"
      },
      "target" : {
        "id" : "D467F8E3-70E2-4302-A349-3093CEAB724D",
        "name" : "Trigger"
      }
    },
    {
      "source" : {
        "id" : "4859EEBC-77E6-4C85-B966-158FE1E29E02",
        "name" : "Value"
      },
      "target" : {
        "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
        "name" : "Echo"
      }
    },
    {
      "source" : {
        "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
        "name" : "Image"
      },
      "target" : {
        "id" : "CFAE7341-2CA4-47B7-BE43-0DFAE976C81F",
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
      "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
      "kind" : "Habitat",
      "numbers" : {
        "Bloom" : 0.6,
        "Competition" : 0.45,
        "Focus X" : 0.5,
        "Focus Y" : 0.5,
        "Kinship" : 0.55,
        "Sun" : 0.66,
        "Tempo" : 1
      },
      "position" : [
        320,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "CFAE7341-2CA4-47B7-BE43-0DFAE976C81F",
      "kind" : "Render",
      "numbers" : {
        "Glow" : 0.22
      },
      "position" : [
        1230,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "D467F8E3-70E2-4302-A349-3093CEAB724D",
      "kind" : "World Send",
      "numbers" : {
        "Gain" : 0.74
      },
      "position" : [
        640,
        530
      ]
    },
    {
      "colors" : {

      },
      "id" : "4859EEBC-77E6-4C85-B966-158FE1E29E02",
      "kind" : "World Receive",
      "numbers" : {

      },
      "position" : [
        0,
        50
      ]
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "03F19DD1-AF08-4DDE-84E0-88A7545712DC",
      "label" : "Sun",
      "signal" : "number",
      "socket" : {
        "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
        "name" : "Sun"
      }
    },
    {
      "direction" : "input",
      "id" : "9242B611-4706-489C-984E-5CECBA52DB00",
      "label" : "Kinship",
      "signal" : "number",
      "socket" : {
        "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
        "name" : "Kinship"
      }
    },
    {
      "direction" : "input",
      "id" : "F47FFCAC-1DFB-46F1-85A9-0ED8A86520F5",
      "label" : "Competition",
      "signal" : "number",
      "socket" : {
        "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
        "name" : "Competition"
      }
    },
    {
      "direction" : "input",
      "id" : "D7F74E00-4740-4A1C-81AC-77BED048615A",
      "label" : "Bloom",
      "signal" : "number",
      "socket" : {
        "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
        "name" : "Bloom"
      }
    },
    {
      "direction" : "input",
      "id" : "12B050E1-39B4-4A31-BFD0-4A95B6353659",
      "label" : "Tempo",
      "signal" : "number",
      "socket" : {
        "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
        "name" : "Tempo"
      }
    },
    {
      "direction" : "input",
      "id" : "3D24F6AA-AF65-4802-BFAD-61FFBF98DF86",
      "label" : "Focus X",
      "signal" : "number",
      "socket" : {
        "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
        "name" : "Focus X"
      }
    },
    {
      "direction" : "input",
      "id" : "333BE61A-458B-4F99-99F9-75F2B4C2EADE",
      "label" : "Focus Y",
      "signal" : "number",
      "socket" : {
        "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
        "name" : "Focus Y"
      }
    },
    {
      "direction" : "input",
      "id" : "9037B4D0-19EF-4232-B187-7167C7C51081",
      "label" : "Impulse",
      "signal" : "event",
      "socket" : {
        "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
        "name" : "Trigger"
      }
    },
    {
      "direction" : "input",
      "id" : "504FB5C0-08BB-45FA-895E-4D12CD83E68E",
      "label" : "Reset",
      "signal" : "event",
      "socket" : {
        "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
        "name" : "Reset"
      }
    },
    {
      "direction" : "output",
      "id" : "8B64F0BB-F93D-40A8-B993-6E469422CF72",
      "label" : "Colony",
      "signal" : "number",
      "socket" : {
        "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
        "name" : "Population"
      }
    },
    {
      "direction" : "output",
      "id" : "FED5D0EB-4D9B-4729-B4C6-1370249550F0",
      "label" : "Surge",
      "signal" : "event",
      "socket" : {
        "id" : "14039A62-EC0B-427B-9752-059D7F2C5D6C",
        "name" : "Pulse"
      }
    }
  ],
  "presets" : [
    {
      "id" : "59010A6C-17E9-4592-A80B-384C06C949D7",
      "name" : "Lagoon",
      "values" : {
        "@03F19DD1-AF08-4DDE-84E0-88A7545712DC" : {
          "number" : {
            "_0" : 0.66
          }
        },
        "@12B050E1-39B4-4A31-BFD0-4A95B6353659" : {
          "number" : {
            "_0" : 1
          }
        },
        "@333BE61A-458B-4F99-99F9-75F2B4C2EADE" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@3D24F6AA-AF65-4802-BFAD-61FFBF98DF86" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@9242B611-4706-489C-984E-5CECBA52DB00" : {
          "number" : {
            "_0" : 0.55
          }
        },
        "@D7F74E00-4740-4A1C-81AC-77BED048615A" : {
          "number" : {
            "_0" : 0.6
          }
        },
        "@F47FFCAC-1DFB-46F1-85A9-0ED8A86520F5" : {
          "number" : {
            "_0" : 0.45
          }
        }
      }
    },
    {
      "id" : "06647F9A-2B4D-4835-9F02-1FB85D6F5C6A",
      "name" : "Drought",
      "values" : {
        "@03F19DD1-AF08-4DDE-84E0-88A7545712DC" : {
          "number" : {
            "_0" : 0.12
          }
        },
        "@12B050E1-39B4-4A31-BFD0-4A95B6353659" : {
          "number" : {
            "_0" : 1
          }
        },
        "@333BE61A-458B-4F99-99F9-75F2B4C2EADE" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@3D24F6AA-AF65-4802-BFAD-61FFBF98DF86" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@9242B611-4706-489C-984E-5CECBA52DB00" : {
          "number" : {
            "_0" : 0.55
          }
        },
        "@D7F74E00-4740-4A1C-81AC-77BED048615A" : {
          "number" : {
            "_0" : 0.6
          }
        },
        "@F47FFCAC-1DFB-46F1-85A9-0ED8A86520F5" : {
          "number" : {
            "_0" : 0.93
          }
        }
      }
    },
    {
      "id" : "ABCB7249-F644-4401-AB8B-BDFF7D21B83A",
      "name" : "Spring",
      "values" : {
        "@03F19DD1-AF08-4DDE-84E0-88A7545712DC" : {
          "number" : {
            "_0" : 1
          }
        },
        "@12B050E1-39B4-4A31-BFD0-4A95B6353659" : {
          "number" : {
            "_0" : 1.8
          }
        },
        "@333BE61A-458B-4F99-99F9-75F2B4C2EADE" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@3D24F6AA-AF65-4802-BFAD-61FFBF98DF86" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@9242B611-4706-489C-984E-5CECBA52DB00" : {
          "number" : {
            "_0" : 0.55
          }
        },
        "@D7F74E00-4740-4A1C-81AC-77BED048615A" : {
          "number" : {
            "_0" : 1
          }
        },
        "@F47FFCAC-1DFB-46F1-85A9-0ED8A86520F5" : {
          "number" : {
            "_0" : 0.45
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
      "b" : 0.56,
      "g" : 0.93,
      "r" : 0.53
    },
    "duration" : 16,
    "installation" : false,
    "instructions" : "Tap to plant a family. Move the sun with the XY pad and watch generations compete for light.",
    "loop" : true,
    "saveState" : true,
    "title" : "Terrarium",
    "typography" : "Rounded",
    "widgets" : [
      {
        "id" : "E535075E-0B35-443D-91BA-2C4A0C6D6FAB",
        "kind" : "Presets",
        "name" : "Scenes"
      },
      {
        "id" : "6F5BFA8A-AF0D-47A8-9AF1-82F81AE711A8",
        "kind" : "Knob",
        "name" : "Sun",
        "port" : "03F19DD1-AF08-4DDE-84E0-88A7545712DC"
      },
      {
        "id" : "66C46EBB-F9A6-4E04-BD33-AC5C5586AC4E",
        "kind" : "Knob",
        "name" : "Kinship",
        "port" : "9242B611-4706-489C-984E-5CECBA52DB00"
      },
      {
        "id" : "9D2C8D79-DBF6-4040-AD9C-20E00F5020E1",
        "kind" : "Slider",
        "name" : "Competition",
        "port" : "F47FFCAC-1DFB-46F1-85A9-0ED8A86520F5"
      },
      {
        "id" : "A0DB84F6-34AC-4875-8B85-6FA09DEA2262",
        "kind" : "Slider",
        "name" : "Tempo",
        "port" : "12B050E1-39B4-4A31-BFD0-4A95B6353659"
      },
      {
        "id" : "8454E384-B0B1-4C15-9F3C-08AEDA6C693B",
        "kind" : "XY pad",
        "name" : "Sun position",
        "port" : "3D24F6AA-AF65-4802-BFAD-61FFBF98DF86",
        "second" : "333BE61A-458B-4F99-99F9-75F2B4C2EADE"
      },
      {
        "id" : "E6E872D0-701E-4604-846E-5DAEE0314DCD",
        "kind" : "Button",
        "name" : "Plant seeds",
        "port" : "9037B4D0-19EF-4232-B187-7167C7C51081"
      },
      {
        "id" : "BE960324-A895-4847-B95C-3AEDF97ED133",
        "kind" : "Meter",
        "name" : "Colony",
        "port" : "8B64F0BB-F93D-40A8-B993-6E469422CF72"
      },
      {
        "id" : "B173ADC7-D402-4722-AA45-2E6B46BB50B0",
        "kind" : "Multitouch",
        "name" : "Touch surface"
      }
    ]
  },
  "version" : 10
}