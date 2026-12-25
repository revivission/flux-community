{
  "fadeSeconds" : 0,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "477C5D85-C55F-40BF-A412-9F6985796040",
        "name" : "Image"
      },
      "target" : {
        "id" : "1CA20D7A-3A85-4980-A9AE-44E1F269CB0A",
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
      "id" : "477C5D85-C55F-40BF-A412-9F6985796040",
      "kind" : "Memory Ink",
      "numbers" : {
        "Curl" : 0.58,
        "Focus X" : 0.5,
        "Focus Y" : 0.5,
        "Lifetime" : 8,
        "Speed" : 1,
        "Width" : 0.52
      },
      "position" : [
        920,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "1CA20D7A-3A85-4980-A9AE-44E1F269CB0A",
      "kind" : "Render",
      "numbers" : {
        "Glow" : 0.18
      },
      "position" : [
        1250,
        0
      ]
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "3D063FDC-DD8E-4420-B960-765DA6FBBAB3",
      "label" : "Speed",
      "signal" : "number",
      "socket" : {
        "id" : "477C5D85-C55F-40BF-A412-9F6985796040",
        "name" : "Speed"
      }
    },
    {
      "direction" : "input",
      "id" : "B1986003-3B2A-4ABC-9CB0-2CB7DE523DF5",
      "label" : "Lifetime",
      "signal" : "number",
      "socket" : {
        "id" : "477C5D85-C55F-40BF-A412-9F6985796040",
        "name" : "Lifetime"
      }
    },
    {
      "direction" : "input",
      "id" : "2961167D-F68A-484F-87C9-14D038D985C6",
      "label" : "Curl",
      "signal" : "number",
      "socket" : {
        "id" : "477C5D85-C55F-40BF-A412-9F6985796040",
        "name" : "Curl"
      }
    },
    {
      "direction" : "input",
      "id" : "B7F3654A-5179-4A37-B217-BFC975F0E037",
      "label" : "Width",
      "signal" : "number",
      "socket" : {
        "id" : "477C5D85-C55F-40BF-A412-9F6985796040",
        "name" : "Width"
      }
    },
    {
      "direction" : "input",
      "id" : "CB396AB7-0609-4B11-91EF-8D1CB1764192",
      "label" : "Reset",
      "signal" : "event",
      "socket" : {
        "id" : "477C5D85-C55F-40BF-A412-9F6985796040",
        "name" : "Reset"
      }
    },
    {
      "direction" : "input",
      "id" : "62F4C90D-9ABD-4194-AACC-E6A2212FE284",
      "label" : "Focus X",
      "signal" : "number",
      "socket" : {
        "id" : "477C5D85-C55F-40BF-A412-9F6985796040",
        "name" : "Focus X"
      }
    },
    {
      "direction" : "input",
      "id" : "AAEC045B-7947-411D-8F59-8B0DB442F292",
      "label" : "Focus Y",
      "signal" : "number",
      "socket" : {
        "id" : "477C5D85-C55F-40BF-A412-9F6985796040",
        "name" : "Focus Y"
      }
    }
  ],
  "presets" : [
    {
      "id" : "4DF72514-718D-44B6-868B-84F9369A187B",
      "name" : "Overture",
      "values" : {
        "@2961167D-F68A-484F-87C9-14D038D985C6" : {
          "number" : {
            "_0" : 0.58
          }
        },
        "@3D063FDC-DD8E-4420-B960-765DA6FBBAB3" : {
          "number" : {
            "_0" : 1
          }
        },
        "@62F4C90D-9ABD-4194-AACC-E6A2212FE284" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@AAEC045B-7947-411D-8F59-8B0DB442F292" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@B1986003-3B2A-4ABC-9CB0-2CB7DE523DF5" : {
          "number" : {
            "_0" : 8
          }
        },
        "@B7F3654A-5179-4A37-B217-BFC975F0E037" : {
          "number" : {
            "_0" : 0.52
          }
        }
      }
    },
    {
      "id" : "6358A140-2491-4BF2-82C7-DE442FD7BE96",
      "name" : "Embers",
      "values" : {
        "@2961167D-F68A-484F-87C9-14D038D985C6" : {
          "number" : {
            "_0" : 0.18
          }
        },
        "@3D063FDC-DD8E-4420-B960-765DA6FBBAB3" : {
          "number" : {
            "_0" : 1
          }
        },
        "@62F4C90D-9ABD-4194-AACC-E6A2212FE284" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@AAEC045B-7947-411D-8F59-8B0DB442F292" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@B1986003-3B2A-4ABC-9CB0-2CB7DE523DF5" : {
          "number" : {
            "_0" : 8
          }
        },
        "@B7F3654A-5179-4A37-B217-BFC975F0E037" : {
          "number" : {
            "_0" : 0.32
          }
        }
      }
    },
    {
      "id" : "C2C08CFC-7A45-43CB-94D2-AF6EE4987DD3",
      "name" : "Rush",
      "values" : {
        "@2961167D-F68A-484F-87C9-14D038D985C6" : {
          "number" : {
            "_0" : 1
          }
        },
        "@3D063FDC-DD8E-4420-B960-765DA6FBBAB3" : {
          "number" : {
            "_0" : 1
          }
        },
        "@62F4C90D-9ABD-4194-AACC-E6A2212FE284" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@AAEC045B-7947-411D-8F59-8B0DB442F292" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@B1986003-3B2A-4ABC-9CB0-2CB7DE523DF5" : {
          "number" : {
            "_0" : 8
          }
        },
        "@B7F3654A-5179-4A37-B217-BFC975F0E037" : {
          "number" : {
            "_0" : 1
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
      "b" : 0.34,
      "g" : 0.63,
      "r" : 1
    },
    "duration" : 16,
    "installation" : false,
    "instructions" : "Draw a stroke and lift. Your last three gestures drift back through the ink. Drag again to bend their paths.",
    "loop" : true,
    "saveState" : false,
    "title" : "Palimpsest",
    "typography" : "Rounded",
    "widgets" : [
      {
        "id" : "109AD8E8-0725-483C-8F8F-850B181F8653",
        "kind" : "Presets",
        "name" : "Looks"
      },
      {
        "id" : "3FF124CA-B709-46DF-AAA0-F10BB8535E52",
        "kind" : "Knob",
        "name" : "Speed",
        "port" : "3D063FDC-DD8E-4420-B960-765DA6FBBAB3"
      },
      {
        "id" : "0857E6F9-21EE-492E-B019-9649662F1C75",
        "kind" : "Knob",
        "name" : "Lifetime",
        "port" : "B1986003-3B2A-4ABC-9CB0-2CB7DE523DF5"
      },
      {
        "id" : "DF29AE4F-0585-497A-B68E-9CDAA861C943",
        "kind" : "Slider",
        "name" : "Curl",
        "port" : "2961167D-F68A-484F-87C9-14D038D985C6"
      },
      {
        "id" : "A5C7CC8B-21A5-46F8-A63A-0D74A3D5A999",
        "kind" : "Slider",
        "name" : "Width",
        "port" : "B7F3654A-5179-4A37-B217-BFC975F0E037"
      },
      {
        "id" : "FC79F6C0-3E4B-423E-ADA1-6F2A5CA90FA5",
        "kind" : "XY pad",
        "name" : "Focus X \/ Focus Y",
        "port" : "62F4C90D-9ABD-4194-AACC-E6A2212FE284",
        "second" : "AAEC045B-7947-411D-8F59-8B0DB442F292"
      },
      {
        "id" : "5B2A694B-385D-4000-80D0-B89F9A022986",
        "kind" : "Button",
        "name" : "Reset",
        "port" : "CB396AB7-0609-4B11-91EF-8D1CB1764192"
      },
      {
        "id" : "770EF664-4CE2-4C30-97B2-F6B9A812BE9B",
        "kind" : "Multitouch",
        "name" : "Play"
      }
    ]
  },
  "version" : 10
}