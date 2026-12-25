{
  "fadeSeconds" : 0.6,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "2FED8554-15F1-4BE8-AA27-689DF9FC5F48",
        "name" : "Pinch"
      },
      "target" : {
        "id" : "A2179E53-CDAD-41F5-AA55-CE3117083FCB",
        "name" : "Burst"
      }
    },
    {
      "source" : {
        "id" : "B1F22EB1-C913-4761-9ED7-A7399A430919",
        "name" : "Particles"
      },
      "target" : {
        "id" : "A2179E53-CDAD-41F5-AA55-CE3117083FCB",
        "name" : "Particles"
      }
    },
    {
      "source" : {
        "id" : "A2179E53-CDAD-41F5-AA55-CE3117083FCB",
        "name" : "Particles"
      },
      "target" : {
        "id" : "339B63A8-5C12-4FEF-94E6-087BBB6FF371",
        "name" : "Particles"
      }
    },
    {
      "source" : {
        "id" : "A0DCB09E-906A-4CD8-9D8A-E8F8BF54D999",
        "name" : "Image"
      },
      "target" : {
        "id" : "339B63A8-5C12-4FEF-94E6-087BBB6FF371",
        "name" : "Sprite"
      }
    },
    {
      "source" : {
        "id" : "339B63A8-5C12-4FEF-94E6-087BBB6FF371",
        "name" : "Image"
      },
      "target" : {
        "id" : "F24F50B9-6497-4A39-A594-A6DAD9F0606A",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "F24F50B9-6497-4A39-A594-A6DAD9F0606A",
        "name" : "Image"
      },
      "target" : {
        "id" : "60D886CB-A1B7-4511-851D-1E073ADB62BA",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "60D886CB-A1B7-4511-851D-1E073ADB62BA",
        "name" : "Image"
      },
      "target" : {
        "id" : "84D4339D-24A2-432D-B878-A5FD5096FFD0",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "7B0F8BA1-0210-4E7A-8201-081EF0361E6C",
        "name" : "@5DEA60B8-B54B-4280-947E-88BA9364F648"
      },
      "target" : {
        "id" : "A2179E53-CDAD-41F5-AA55-CE3117083FCB",
        "name" : "Field"
      }
    }
  ],
  "mappings" : [

  ],
  "patches" : [
    {
      "colors" : {
        "Color" : {
          "a" : 1,
          "b" : 0.82,
          "g" : 0.97,
          "r" : 0.22
        }
      },
      "id" : "B1F22EB1-C913-4761-9ED7-A7399A430919",
      "kind" : "Text Emitter",
      "numbers" : {
        "Depth" : 0.18,
        "Life" : 6,
        "Size" : 0.4,
        "Speed" : 0.08
      },
      "position" : [
        0,
        0
      ],
      "text" : "FLUX"
    },
    {
      "colors" : {

      },
      "id" : "2FED8554-15F1-4BE8-AA27-689DF9FC5F48",
      "kind" : "Fingertip",
      "numbers" : {
        "Finger" : 1
      },
      "position" : [
        980,
        700
      ]
    },
    {
      "colors" : {

      },
      "id" : "A2179E53-CDAD-41F5-AA55-CE3117083FCB",
      "kind" : "Particle System",
      "numbers" : {
        "Count" : 36000,
        "Damping" : 1.9,
        "Home" : 10
      },
      "position" : [
        1250,
        45
      ]
    },
    {
      "colors" : {
        "Color" : {
          "a" : 1,
          "b" : 1,
          "g" : 1,
          "r" : 1
        }
      },
      "id" : "A0DCB09E-906A-4CD8-9D8A-E8F8BF54D999",
      "kind" : "Circle",
      "numbers" : {
        "Radius" : 0.28,
        "Softness" : 0.15
      },
      "position" : [
        1260,
        510
      ]
    },
    {
      "colors" : {

      },
      "id" : "339B63A8-5C12-4FEF-94E6-087BBB6FF371",
      "kind" : "Particle Renderer",
      "numbers" : {
        "Opacity" : 0.53,
        "Size" : 3.3,
        "Yaw" : 0
      },
      "position" : [
        1500,
        140
      ]
    },
    {
      "colors" : {

      },
      "id" : "F24F50B9-6497-4A39-A594-A6DAD9F0606A",
      "kind" : "Particle Trails",
      "numbers" : {
        "Half life" : 0.095
      },
      "position" : [
        1750,
        210
      ]
    },
    {
      "colors" : {

      },
      "id" : "60D886CB-A1B7-4511-851D-1E073ADB62BA",
      "kind" : "Bloom",
      "numbers" : {
        "Intensity" : 0.72,
        "Radius" : 14
      },
      "position" : [
        2000,
        200
      ]
    },
    {
      "colors" : {
        "Backdrop" : {
          "a" : 1,
          "b" : 0.046,
          "g" : 0.013,
          "r" : 0.009
        }
      },
      "id" : "84D4339D-24A2-432D-B878-A5FD5096FFD0",
      "kind" : "Render",
      "numbers" : {

      },
      "position" : [
        2250,
        215
      ]
    },
    {
      "colors" : {

      },
      "id" : "7B0F8BA1-0210-4E7A-8201-081EF0361E6C",
      "kind" : "Stage",
      "numbers" : {

      },
      "position" : [
        0,
        425
      ],
      "scene" : {
        "fadeSeconds" : 0,
        "library" : [

        ],
        "links" : [
          {
            "source" : {
              "id" : "9A8D1FA7-B024-4C55-AC4B-892E3594F466",
              "name" : "Value"
            },
            "target" : {
              "id" : "425D5C35-BE77-4E4A-A432-3045F7012331",
              "name" : "X"
            }
          },
          {
            "source" : {
              "id" : "5DC9377B-C8EB-48E6-8131-877DF7F56BB4",
              "name" : "Bass"
            },
            "target" : {
              "id" : "D4CA569A-341D-40BE-A7D1-8F50CD192CCA",
              "name" : "Value"
            }
          },
          {
            "source" : {
              "id" : "D4CA569A-341D-40BE-A7D1-8F50CD192CCA",
              "name" : "Value"
            },
            "target" : {
              "id" : "425D5C35-BE77-4E4A-A432-3045F7012331",
              "name" : "Strength"
            }
          },
          {
            "source" : {
              "id" : "425D5C35-BE77-4E4A-A432-3045F7012331",
              "name" : "Field"
            },
            "target" : {
              "id" : "08631EDD-831B-4FDD-96F7-B42379C40E47",
              "name" : "Field"
            }
          },
          {
            "source" : {
              "id" : "08631EDD-831B-4FDD-96F7-B42379C40E47",
              "name" : "Field"
            },
            "target" : {
              "id" : "1F3BE61B-6C48-4DBD-8F8F-29AABC897849",
              "name" : "Field"
            }
          }
        ],
        "mappings" : [

        ],
        "patches" : [
          {
            "colors" : {

            },
            "id" : "9A8D1FA7-B024-4C55-AC4B-892E3594F466",
            "kind" : "LFO",
            "numbers" : {
              "Amplitude" : 0.37,
              "Frequency" : 0.095
            },
            "position" : [
              0,
              425
            ]
          },
          {
            "colors" : {

            },
            "id" : "5DC9377B-C8EB-48E6-8131-877DF7F56BB4",
            "kind" : "Audio Bands",
            "numbers" : {

            },
            "position" : [
              0,
              765
            ]
          },
          {
            "colors" : {

            },
            "id" : "D4CA569A-341D-40BE-A7D1-8F50CD192CCA",
            "kind" : "Range",
            "numbers" : {
              "To max" : 3.4,
              "To min" : 0.76
            },
            "position" : [
              245,
              730
            ]
          },
          {
            "colors" : {

            },
            "id" : "425D5C35-BE77-4E4A-A432-3045F7012331",
            "kind" : "Attractor",
            "numbers" : {
              "Radius" : 0.42
            },
            "position" : [
              490,
              440
            ]
          },
          {
            "colors" : {

            },
            "id" : "08631EDD-831B-4FDD-96F7-B42379C40E47",
            "kind" : "Hand Field",
            "numbers" : {
              "Radius" : 0.22,
              "Strength" : -2.1
            },
            "position" : [
              740,
              445
            ]
          },
          {
            "colors" : {

            },
            "id" : "1F3BE61B-6C48-4DBD-8F8F-29AABC897849",
            "kind" : "Touch Field",
            "numbers" : {
              "Radius" : 0.39,
              "Strength" : -3.7
            },
            "position" : [
              990,
              445
            ]
          },
          {
            "colors" : {

            },
            "id" : "A22673BF-6360-4C27-A141-C508F2C98A6D",
            "kind" : "Render",
            "numbers" : {

            },
            "position" : [
              1255,
              425
            ]
          }
        ],
        "ports" : [
          {
            "direction" : "output",
            "id" : "5DEA60B8-B54B-4280-947E-88BA9364F648",
            "label" : "Field",
            "signal" : "field",
            "socket" : {
              "id" : "1F3BE61B-6C48-4DBD-8F8F-29AABC897849",
              "name" : "Field"
            }
          },
          {
            "direction" : "input",
            "id" : "D7FF2C1C-D86F-41A2-A89C-687E0DB0D082",
            "label" : "Strength",
            "signal" : "number",
            "socket" : {
              "id" : "1F3BE61B-6C48-4DBD-8F8F-29AABC897849",
              "name" : "Strength"
            }
          },
          {
            "direction" : "input",
            "id" : "3BBB7248-F2E3-496C-9B27-9D472BB9D135",
            "label" : "Hand Field Strength",
            "signal" : "number",
            "socket" : {
              "id" : "08631EDD-831B-4FDD-96F7-B42379C40E47",
              "name" : "Strength"
            }
          },
          {
            "direction" : "input",
            "id" : "3D845985-5E2F-4287-BF51-A26602BAABE0",
            "label" : "Radius",
            "signal" : "number",
            "socket" : {
              "id" : "425D5C35-BE77-4E4A-A432-3045F7012331",
              "name" : "Radius"
            }
          }
        ],
        "presets" : [

        ],
        "version" : 7
      },
      "title" : "Gesture field"
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "78C9ECBC-B5F9-48C4-A6E6-53B4C89FD044",
      "label" : "Pad",
      "signal" : "number",
      "socket" : {
        "id" : "7B0F8BA1-0210-4E7A-8201-081EF0361E6C",
        "name" : "@D7FF2C1C-D86F-41A2-A89C-687E0DB0D082"
      }
    },
    {
      "direction" : "input",
      "id" : "83562868-F5DD-43C5-809F-77D3DB5D7936",
      "label" : "Hands",
      "signal" : "number",
      "socket" : {
        "id" : "7B0F8BA1-0210-4E7A-8201-081EF0361E6C",
        "name" : "@3BBB7248-F2E3-496C-9B27-9D472BB9D135"
      }
    },
    {
      "direction" : "input",
      "id" : "3C24B373-20D6-401C-B084-67D5EA3A0443",
      "label" : "Reach",
      "signal" : "number",
      "socket" : {
        "id" : "7B0F8BA1-0210-4E7A-8201-081EF0361E6C",
        "name" : "@3D845985-5E2F-4287-BF51-A26602BAABE0"
      }
    },
    {
      "direction" : "input",
      "id" : "08805299-D818-4EA5-B8A3-4CF62BAAF019",
      "label" : "Elasticity",
      "signal" : "number",
      "socket" : {
        "id" : "A2179E53-CDAD-41F5-AA55-CE3117083FCB",
        "name" : "Home"
      }
    },
    {
      "direction" : "input",
      "id" : "A544E256-703A-466C-AE29-212800D3527C",
      "label" : "Orbit",
      "signal" : "number",
      "socket" : {
        "id" : "339B63A8-5C12-4FEF-94E6-087BBB6FF371",
        "name" : "Yaw"
      }
    },
    {
      "direction" : "input",
      "id" : "60860B8C-675B-4225-A07E-78F03040BCCD",
      "label" : "Echo",
      "signal" : "number",
      "socket" : {
        "id" : "F24F50B9-6497-4A39-A594-A6DAD9F0606A",
        "name" : "Half life"
      }
    },
    {
      "direction" : "input",
      "id" : "AE5387D5-E934-4433-BD64-F14D12F0F4A9",
      "label" : "Ink",
      "signal" : "color",
      "socket" : {
        "id" : "B1F22EB1-C913-4761-9ED7-A7399A430919",
        "name" : "Color"
      }
    },
    {
      "direction" : "input",
      "id" : "F3EB2C23-0EF5-47B9-900B-13A4C2FD8128",
      "label" : "Reform",
      "signal" : "event",
      "socket" : {
        "id" : "A2179E53-CDAD-41F5-AA55-CE3117083FCB",
        "name" : "Reset"
      }
    },
    {
      "direction" : "output",
      "id" : "1109C3BC-80B3-433A-9FF5-20491DDCAE18",
      "label" : "Pinch",
      "signal" : "event",
      "socket" : {
        "id" : "2FED8554-15F1-4BE8-AA27-689DF9FC5F48",
        "name" : "Pinch"
      }
    }
  ],
  "presets" : [
    {
      "id" : "1119FB3A-1DA8-4AB0-9DEF-D2DB4B503BEE",
      "name" : "Type",
      "values" : {
        "@08805299-D818-4EA5-B8A3-4CF62BAAF019" : {
          "number" : {
            "_0" : 10
          }
        },
        "@3C24B373-20D6-401C-B084-67D5EA3A0443" : {
          "number" : {
            "_0" : 0.42
          }
        },
        "@60860B8C-675B-4225-A07E-78F03040BCCD" : {
          "number" : {
            "_0" : 0.095
          }
        },
        "@78C9ECBC-B5F9-48C4-A6E6-53B4C89FD044" : {
          "number" : {
            "_0" : -3.7
          }
        },
        "@83562868-F5DD-43C5-809F-77D3DB5D7936" : {
          "number" : {
            "_0" : -2.1
          }
        },
        "@A544E256-703A-466C-AE29-212800D3527C" : {
          "number" : {
            "_0" : 0
          }
        },
        "@AE5387D5-E934-4433-BD64-F14D12F0F4A9" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.82,
              "g" : 0.97,
              "r" : 0.22
            }
          }
        }
      }
    },
    {
      "id" : "1900906A-FEA2-4CD3-96F8-84CE887773D6",
      "name" : "Magnet",
      "values" : {
        "@08805299-D818-4EA5-B8A3-4CF62BAAF019" : {
          "number" : {
            "_0" : 3
          }
        },
        "@3C24B373-20D6-401C-B084-67D5EA3A0443" : {
          "number" : {
            "_0" : 0.42
          }
        },
        "@60860B8C-675B-4225-A07E-78F03040BCCD" : {
          "number" : {
            "_0" : 0.28
          }
        },
        "@78C9ECBC-B5F9-48C4-A6E6-53B4C89FD044" : {
          "number" : {
            "_0" : 3.3
          }
        },
        "@83562868-F5DD-43C5-809F-77D3DB5D7936" : {
          "number" : {
            "_0" : 2.2
          }
        },
        "@A544E256-703A-466C-AE29-212800D3527C" : {
          "number" : {
            "_0" : 0
          }
        },
        "@AE5387D5-E934-4433-BD64-F14D12F0F4A9" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.42,
              "g" : 0.21,
              "r" : 1
            }
          }
        }
      }
    },
    {
      "id" : "A13D50B6-B92B-4E7E-872F-545AFE896823",
      "name" : "Scatter",
      "values" : {
        "@08805299-D818-4EA5-B8A3-4CF62BAAF019" : {
          "number" : {
            "_0" : 1.3
          }
        },
        "@3C24B373-20D6-401C-B084-67D5EA3A0443" : {
          "number" : {
            "_0" : 0.68
          }
        },
        "@60860B8C-675B-4225-A07E-78F03040BCCD" : {
          "number" : {
            "_0" : 0.28
          }
        },
        "@78C9ECBC-B5F9-48C4-A6E6-53B4C89FD044" : {
          "number" : {
            "_0" : -3.4
          }
        },
        "@83562868-F5DD-43C5-809F-77D3DB5D7936" : {
          "number" : {
            "_0" : -3.6
          }
        },
        "@A544E256-703A-466C-AE29-212800D3527C" : {
          "number" : {
            "_0" : 45
          }
        },
        "@AE5387D5-E934-4433-BD64-F14D12F0F4A9" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 1,
              "g" : 0.47,
              "r" : 0.32
            }
          }
        }
      }
    }
  ],
  "version" : 7
}