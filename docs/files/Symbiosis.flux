{
  "fadeSeconds" : 0,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "FFB0BBE3-D62D-4325-A561-6986F002E108",
        "name" : "@C2F64015-69C8-49D2-B2C3-5E8C9AA75048"
      },
      "target" : {
        "id" : "D8856B80-8EE9-46D1-959A-933651028F77",
        "name" : "Audio"
      }
    },
    {
      "source" : {
        "id" : "F4F4C49C-09A9-4A04-A01A-ED8F9DBA8994",
        "name" : "Image"
      },
      "target" : {
        "id" : "D63C0480-EC4D-4036-8363-4809AF825E53",
        "name" : "@E88E0D23-CE6B-4C10-A072-3BDAA2DFC9A6"
      }
    },
    {
      "source" : {
        "id" : "D63C0480-EC4D-4036-8363-4809AF825E53",
        "name" : "@F831BCF4-E486-4AEB-8AB1-0DB12FD9768C"
      },
      "target" : {
        "id" : "CF3BB8EA-C52C-4C98-925D-208C5253381D",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "FFB0BBE3-D62D-4325-A561-6986F002E108",
        "name" : "@C2F64015-69C8-49D2-B2C3-5E8C9AA75048"
      },
      "target" : {
        "id" : "D63C0480-EC4D-4036-8363-4809AF825E53",
        "name" : "@0FC2B6AE-5A0A-48F3-A141-1AD952981A30"
      }
    },
    {
      "source" : {
        "id" : "FFB0BBE3-D62D-4325-A561-6986F002E108",
        "name" : "@71EEB402-845E-4AD7-B4B0-422406818480"
      },
      "target" : {
        "id" : "D63C0480-EC4D-4036-8363-4809AF825E53",
        "name" : "@B29ACB5D-2F1F-45FE-9189-6B350E02C29F"
      }
    },
    {
      "source" : {
        "id" : "FFB0BBE3-D62D-4325-A561-6986F002E108",
        "name" : "@2B6569AC-B8C0-4585-8AFD-3D97817D28CE"
      },
      "target" : {
        "id" : "D63C0480-EC4D-4036-8363-4809AF825E53",
        "name" : "@5F993B4D-2C0B-4EF7-AD0F-E00F2CBD14B4"
      }
    }
  ],
  "mappings" : [

  ],
  "patches" : [
    {
      "colors" : {

      },
      "id" : "F4F4C49C-09A9-4A04-A01A-ED8F9DBA8994",
      "kind" : "Scene Input",
      "numbers" : {

      },
      "position" : [
        0,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "D8856B80-8EE9-46D1-959A-933651028F77",
      "kind" : "Audio Output",
      "numbers" : {

      },
      "position" : [
        800,
        645
      ]
    },
    {
      "colors" : {

      },
      "id" : "CF3BB8EA-C52C-4C98-925D-208C5253381D",
      "kind" : "Render",
      "numbers" : {
        "Glow" : 0.14
      },
      "position" : [
        1860,
        140
      ]
    },
    {
      "colors" : {

      },
      "id" : "FFB0BBE3-D62D-4325-A561-6986F002E108",
      "kind" : "Stage",
      "numbers" : {

      },
      "position" : [
        0,
        320
      ],
      "scene" : {
        "fadeSeconds" : 0,
        "library" : [

        ],
        "links" : [
          {
            "source" : {
              "id" : "7C50256F-7C22-4FB5-9965-9B786BB0DDDB",
              "name" : "Audio"
            },
            "target" : {
              "id" : "5EDBB393-1F3E-48A0-B492-8F031E7C445B",
              "name" : "Audio"
            }
          },
          {
            "source" : {
              "id" : "5EDBB393-1F3E-48A0-B492-8F031E7C445B",
              "name" : "Audio"
            },
            "target" : {
              "id" : "B37B0B61-461F-4198-AAEF-B34F868AC3F9",
              "name" : "Audio"
            }
          },
          {
            "source" : {
              "id" : "7C50256F-7C22-4FB5-9965-9B786BB0DDDB",
              "name" : "Image"
            },
            "target" : {
              "id" : "C69C1452-D084-4BD7-AF6A-6FE2BC7A6465",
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
            "id" : "7C50256F-7C22-4FB5-9965-9B786BB0DDDB",
            "kind" : "Aether",
            "numbers" : {
              "Mode" : 1
            },
            "position" : [
              0,
              320
            ]
          },
          {
            "colors" : {

            },
            "id" : "5EDBB393-1F3E-48A0-B492-8F031E7C445B",
            "kind" : "Audio Delay",
            "numbers" : {
              "Feedback" : 0.34
            },
            "position" : [
              270,
              320
            ]
          },
          {
            "colors" : {

            },
            "id" : "B37B0B61-461F-4198-AAEF-B34F868AC3F9",
            "kind" : "Audio Follower",
            "numbers" : {
              "Gain" : 3.4
            },
            "position" : [
              530,
              320
            ]
          },
          {
            "colors" : {

            },
            "id" : "C69C1452-D084-4BD7-AF6A-6FE2BC7A6465",
            "kind" : "Render",
            "numbers" : {

            },
            "position" : [
              795,
              320
            ]
          }
        ],
        "ports" : [
          {
            "direction" : "output",
            "id" : "C2F64015-69C8-49D2-B2C3-5E8C9AA75048",
            "label" : "Audio",
            "signal" : "audio",
            "socket" : {
              "id" : "B37B0B61-461F-4198-AAEF-B34F868AC3F9",
              "name" : "Audio"
            }
          },
          {
            "direction" : "output",
            "id" : "71EEB402-845E-4AD7-B4B0-422406818480",
            "label" : "Value",
            "signal" : "number",
            "socket" : {
              "id" : "B37B0B61-461F-4198-AAEF-B34F868AC3F9",
              "name" : "Value"
            }
          },
          {
            "direction" : "output",
            "id" : "2B6569AC-B8C0-4585-8AFD-3D97817D28CE",
            "label" : "Aether Image",
            "signal" : "image",
            "socket" : {
              "id" : "7C50256F-7C22-4FB5-9965-9B786BB0DDDB",
              "name" : "Image"
            }
          },
          {
            "direction" : "input",
            "id" : "72ABAF4A-7084-4409-95D1-3B68C4A5D245",
            "label" : "Gain",
            "signal" : "number",
            "socket" : {
              "id" : "B37B0B61-461F-4198-AAEF-B34F868AC3F9",
              "name" : "Gain"
            }
          },
          {
            "direction" : "input",
            "id" : "2DC715E5-CF40-417F-831E-EE07A4A42106",
            "label" : "Feedback",
            "signal" : "number",
            "socket" : {
              "id" : "5EDBB393-1F3E-48A0-B492-8F031E7C445B",
              "name" : "Feedback"
            }
          }
        ],
        "presets" : [

        ],
        "version" : 8
      },
      "title" : "Resonator"
    },
    {
      "colors" : {

      },
      "id" : "D63C0480-EC4D-4036-8363-4809AF825E53",
      "kind" : "Stage",
      "numbers" : {

      },
      "position" : [
        780,
        0
      ],
      "scene" : {
        "fadeSeconds" : 0,
        "library" : [

        ],
        "links" : [
          {
            "source" : {
              "id" : "2A07A553-F73D-4611-947F-4055E7382C23",
              "name" : "Image"
            },
            "target" : {
              "id" : "E5DFE320-68F8-4179-BE08-D9BBA9B802C6",
              "name" : "Base"
            }
          },
          {
            "source" : {
              "id" : "B1061BC2-532F-4C95-9AC7-DCC5AAEDD1E9",
              "name" : "Image"
            },
            "target" : {
              "id" : "E5DFE320-68F8-4179-BE08-D9BBA9B802C6",
              "name" : "Layer"
            }
          },
          {
            "source" : {
              "id" : "E5DFE320-68F8-4179-BE08-D9BBA9B802C6",
              "name" : "Image"
            },
            "target" : {
              "id" : "5A653528-C064-4B23-AEF8-D3E40290A8A5",
              "name" : "Image"
            }
          },
          {
            "source" : {
              "id" : "E9FF7A26-8231-4008-9BCA-C0B4C7619284",
              "name" : "Value"
            },
            "target" : {
              "id" : "5A653528-C064-4B23-AEF8-D3E40290A8A5",
              "name" : "Amount"
            }
          },
          {
            "source" : {
              "id" : "5A653528-C064-4B23-AEF8-D3E40290A8A5",
              "name" : "Image"
            },
            "target" : {
              "id" : "7022E557-BA74-42A7-9894-40C46104C80A",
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
            "id" : "B1061BC2-532F-4C95-9AC7-DCC5AAEDD1E9",
            "kind" : "Spectrogram",
            "numbers" : {
              "Gain" : 8
            },
            "position" : [
              785,
              365
            ]
          },
          {
            "colors" : {

            },
            "id" : "E9FF7A26-8231-4008-9BCA-C0B4C7619284",
            "kind" : "Range",
            "numbers" : {
              "To max" : 0.23,
              "To min" : 0.015
            },
            "position" : [
              780,
              0
            ]
          },
          {
            "colors" : {

            },
            "id" : "2A07A553-F73D-4611-947F-4055E7382C23",
            "kind" : "Blend",
            "numbers" : {
              "Mode" : 2,
              "Opacity" : 0.37
            },
            "position" : [
              1080,
              200
            ]
          },
          {
            "colors" : {

            },
            "id" : "E5DFE320-68F8-4179-BE08-D9BBA9B802C6",
            "kind" : "Blend",
            "numbers" : {
              "Mode" : 1,
              "Opacity" : 0.45
            },
            "position" : [
              1340,
              175
            ]
          },
          {
            "colors" : {

            },
            "id" : "5A653528-C064-4B23-AEF8-D3E40290A8A5",
            "kind" : "Ripple",
            "numbers" : {
              "Rings" : 8
            },
            "position" : [
              1600,
              130
            ]
          },
          {
            "colors" : {

            },
            "id" : "7022E557-BA74-42A7-9894-40C46104C80A",
            "kind" : "Render",
            "numbers" : {

            },
            "position" : [
              1865,
              0
            ]
          }
        ],
        "ports" : [
          {
            "direction" : "input",
            "id" : "E88E0D23-CE6B-4C10-A072-3BDAA2DFC9A6",
            "label" : "Layer",
            "signal" : "image",
            "socket" : {
              "id" : "2A07A553-F73D-4611-947F-4055E7382C23",
              "name" : "Layer"
            }
          },
          {
            "direction" : "output",
            "id" : "F831BCF4-E486-4AEB-8AB1-0DB12FD9768C",
            "label" : "Ripple Image",
            "signal" : "image",
            "socket" : {
              "id" : "5A653528-C064-4B23-AEF8-D3E40290A8A5",
              "name" : "Image"
            }
          },
          {
            "direction" : "input",
            "id" : "0FC2B6AE-5A0A-48F3-A141-1AD952981A30",
            "label" : "Audio",
            "signal" : "audio",
            "socket" : {
              "id" : "B1061BC2-532F-4C95-9AC7-DCC5AAEDD1E9",
              "name" : "Audio"
            }
          },
          {
            "direction" : "input",
            "id" : "B29ACB5D-2F1F-45FE-9189-6B350E02C29F",
            "label" : "Value",
            "signal" : "number",
            "socket" : {
              "id" : "E9FF7A26-8231-4008-9BCA-C0B4C7619284",
              "name" : "Value"
            }
          },
          {
            "direction" : "input",
            "id" : "5F993B4D-2C0B-4EF7-AD0F-E00F2CBD14B4",
            "label" : "Base",
            "signal" : "image",
            "socket" : {
              "id" : "2A07A553-F73D-4611-947F-4055E7382C23",
              "name" : "Base"
            }
          },
          {
            "direction" : "input",
            "id" : "D6B9A954-5896-4C79-85B9-3B72F6B17955",
            "label" : "Opacity",
            "signal" : "number",
            "socket" : {
              "id" : "2A07A553-F73D-4611-947F-4055E7382C23",
              "name" : "Opacity"
            }
          },
          {
            "direction" : "input",
            "id" : "9B67FAE3-F756-4147-91C5-DFC32035E887",
            "label" : "Blend Opacity",
            "signal" : "number",
            "socket" : {
              "id" : "E5DFE320-68F8-4179-BE08-D9BBA9B802C6",
              "name" : "Opacity"
            }
          }
        ],
        "presets" : [

        ],
        "version" : 8
      },
      "title" : "Transmission"
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "900F46BB-E75C-4665-B04E-C1A492A7A391",
      "label" : "Sensitivity",
      "signal" : "number",
      "socket" : {
        "id" : "FFB0BBE3-D62D-4325-A561-6986F002E108",
        "name" : "@72ABAF4A-7084-4409-95D1-3B68C4A5D245"
      }
    },
    {
      "direction" : "input",
      "id" : "43C0AC88-E64D-48A2-B88C-F80079C461CC",
      "label" : "Echo",
      "signal" : "number",
      "socket" : {
        "id" : "FFB0BBE3-D62D-4325-A561-6986F002E108",
        "name" : "@2DC715E5-CF40-417F-831E-EE07A4A42106"
      }
    },
    {
      "direction" : "input",
      "id" : "B9DD1981-35E8-450C-A5F2-C2027F2FE85C",
      "label" : "Cascade",
      "signal" : "number",
      "socket" : {
        "id" : "D63C0480-EC4D-4036-8363-4809AF825E53",
        "name" : "@D6B9A954-5896-4C79-85B9-3B72F6B17955"
      }
    },
    {
      "direction" : "input",
      "id" : "3B58775E-9E62-46C2-B04D-16CF78DD657E",
      "label" : "Spectrum",
      "signal" : "number",
      "socket" : {
        "id" : "D63C0480-EC4D-4036-8363-4809AF825E53",
        "name" : "@9B67FAE3-F756-4147-91C5-DFC32035E887"
      }
    }
  ],
  "presets" : [
    {
      "id" : "C2FCFDE7-42E7-4B30-84D8-2A4D2F0283ED",
      "name" : "Veil",
      "values" : {
        "@3B58775E-9E62-46C2-B04D-16CF78DD657E" : {
          "number" : {
            "_0" : 0.45
          }
        },
        "@43C0AC88-E64D-48A2-B88C-F80079C461CC" : {
          "number" : {
            "_0" : 0.34
          }
        },
        "@900F46BB-E75C-4665-B04E-C1A492A7A391" : {
          "number" : {
            "_0" : 3.4
          }
        },
        "@B9DD1981-35E8-450C-A5F2-C2027F2FE85C" : {
          "number" : {
            "_0" : 0.37
          }
        }
      }
    },
    {
      "id" : "F7ACFA0F-1621-43D6-B4B5-B090A4F13E07",
      "name" : "Mirror",
      "values" : {
        "@3B58775E-9E62-46C2-B04D-16CF78DD657E" : {
          "number" : {
            "_0" : 0.45
          }
        },
        "@43C0AC88-E64D-48A2-B88C-F80079C461CC" : {
          "number" : {
            "_0" : 0.63
          }
        },
        "@900F46BB-E75C-4665-B04E-C1A492A7A391" : {
          "number" : {
            "_0" : 3.4
          }
        },
        "@B9DD1981-35E8-450C-A5F2-C2027F2FE85C" : {
          "number" : {
            "_0" : 1
          }
        }
      }
    },
    {
      "id" : "2047ADA3-A0F6-4ABF-BF2F-7BBAE3DA5F9C",
      "name" : "Glass",
      "values" : {
        "@3B58775E-9E62-46C2-B04D-16CF78DD657E" : {
          "number" : {
            "_0" : 0.93
          }
        },
        "@43C0AC88-E64D-48A2-B88C-F80079C461CC" : {
          "number" : {
            "_0" : 0.34
          }
        },
        "@900F46BB-E75C-4665-B04E-C1A492A7A391" : {
          "number" : {
            "_0" : 7
          }
        },
        "@B9DD1981-35E8-450C-A5F2-C2027F2FE85C" : {
          "number" : {
            "_0" : 0.37
          }
        }
      }
    }
  ],
  "version" : 8
}