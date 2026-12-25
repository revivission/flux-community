{
  "fadeSeconds" : 0,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "6F0D4C12-9339-424C-A5CC-E332E7AA4E18",
        "name" : "Audio"
      },
      "target" : {
        "id" : "8E26A60F-4C7A-470A-935B-2B55FEA6E2C0",
        "name" : "Audio"
      }
    },
    {
      "source" : {
        "id" : "8E26A60F-4C7A-470A-935B-2B55FEA6E2C0",
        "name" : "Audio"
      },
      "target" : {
        "id" : "21EF5F2F-C718-4F87-B333-45D4FD61073C",
        "name" : "Audio"
      }
    },
    {
      "source" : {
        "id" : "21EF5F2F-C718-4F87-B333-45D4FD61073C",
        "name" : "Audio"
      },
      "target" : {
        "id" : "D116DAA8-20EC-4933-91FE-081397410132",
        "name" : "Audio"
      }
    },
    {
      "source" : {
        "id" : "0628C22B-A89A-4BB7-A2E4-D45DE1C83FDF",
        "name" : "Image"
      },
      "target" : {
        "id" : "F3E92C1D-4BFA-4F0B-ABD8-8CBD66E4C7A1",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "F3E92C1D-4BFA-4F0B-ABD8-8CBD66E4C7A1",
        "name" : "Image"
      },
      "target" : {
        "id" : "54C8DC2C-84F1-43DB-B5FB-041238961FB7",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "6691F010-C5C0-4C53-AC54-6614C610041F",
        "name" : "@A26429B9-8555-4B34-A89A-264F19D52BF8"
      },
      "target" : {
        "id" : "6F0D4C12-9339-424C-A5CC-E332E7AA4E18",
        "name" : "Audio"
      }
    },
    {
      "source" : {
        "id" : "6691F010-C5C0-4C53-AC54-6614C610041F",
        "name" : "@C3B6B9DE-2E81-4ACA-A01C-853216FAD05E"
      },
      "target" : {
        "id" : "0628C22B-A89A-4BB7-A2E4-D45DE1C83FDF",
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
      "id" : "6F0D4C12-9339-424C-A5CC-E332E7AA4E18",
      "kind" : "Audio Delay",
      "numbers" : {
        "Mix" : 0.21,
        "Seconds" : 0.29
      },
      "position" : [
        560,
        30
      ]
    },
    {
      "colors" : {

      },
      "id" : "8E26A60F-4C7A-470A-935B-2B55FEA6E2C0",
      "kind" : "Reverb",
      "numbers" : {
        "Mix" : 0.35
      },
      "position" : [
        820,
        30
      ]
    },
    {
      "colors" : {

      },
      "id" : "21EF5F2F-C718-4F87-B333-45D4FD61073C",
      "kind" : "Live Looper",
      "numbers" : {
        "Overdub" : 0
      },
      "position" : [
        1080,
        20
      ]
    },
    {
      "colors" : {

      },
      "id" : "D116DAA8-20EC-4933-91FE-081397410132",
      "kind" : "Audio Output",
      "numbers" : {

      },
      "position" : [
        1340,
        35
      ]
    },
    {
      "colors" : {

      },
      "id" : "0628C22B-A89A-4BB7-A2E4-D45DE1C83FDF",
      "kind" : "Particle Trails",
      "numbers" : {
        "Half life" : 0.105
      },
      "position" : [
        570,
        405
      ]
    },
    {
      "colors" : {

      },
      "id" : "F3E92C1D-4BFA-4F0B-ABD8-8CBD66E4C7A1",
      "kind" : "Bloom",
      "numbers" : {
        "Intensity" : 0.43,
        "Radius" : 10
      },
      "position" : [
        825,
        388
      ]
    },
    {
      "colors" : {

      },
      "id" : "54C8DC2C-84F1-43DB-B5FB-041238961FB7",
      "kind" : "Render",
      "numbers" : {

      },
      "position" : [
        1080,
        400
      ]
    },
    {
      "colors" : {

      },
      "id" : "6691F010-C5C0-4C53-AC54-6614C610041F",
      "kind" : "Stage",
      "numbers" : {

      },
      "position" : [
        0,
        15
      ],
      "scene" : {
        "fadeSeconds" : 0,
        "library" : [

        ],
        "links" : [
          {
            "source" : {
              "id" : "B6BFD3FC-0B2E-4888-BF53-EBDD62C00DDF",
              "name" : "Audio"
            },
            "target" : {
              "id" : "F5C23A17-0AC3-4C7C-8023-F66C7FE20D2F",
              "name" : "Audio"
            }
          },
          {
            "source" : {
              "id" : "B6BFD3FC-0B2E-4888-BF53-EBDD62C00DDF",
              "name" : "Image"
            },
            "target" : {
              "id" : "47FFAF42-50E3-431E-A73D-81BC0B5801D3",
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
            "id" : "B6BFD3FC-0B2E-4888-BF53-EBDD62C00DDF",
            "kind" : "Aether",
            "numbers" : {
              "Low" : 90,
              "Mode" : 0,
              "Octaves" : 3,
              "Release" : 0.14,
              "Tone" : 0.24,
              "Vibrato" : 0.3
            },
            "position" : [
              0,
              80
            ]
          },
          {
            "colors" : {

            },
            "id" : "F5C23A17-0AC3-4C7C-8023-F66C7FE20D2F",
            "kind" : "Spatial Audio",
            "numbers" : {
              "Distance" : 0.5,
              "Z" : 0
            },
            "position" : [
              300,
              15
            ]
          },
          {
            "colors" : {

            },
            "id" : "47FFAF42-50E3-431E-A73D-81BC0B5801D3",
            "kind" : "Render",
            "numbers" : {

            },
            "position" : [
              565,
              15
            ]
          }
        ],
        "ports" : [
          {
            "direction" : "output",
            "id" : "A26429B9-8555-4B34-A89A-264F19D52BF8",
            "label" : "Audio",
            "signal" : "audio",
            "socket" : {
              "id" : "F5C23A17-0AC3-4C7C-8023-F66C7FE20D2F",
              "name" : "Audio"
            }
          },
          {
            "direction" : "output",
            "id" : "C3B6B9DE-2E81-4ACA-A01C-853216FAD05E",
            "label" : "Aether Image",
            "signal" : "image",
            "socket" : {
              "id" : "B6BFD3FC-0B2E-4888-BF53-EBDD62C00DDF",
              "name" : "Image"
            }
          },
          {
            "direction" : "input",
            "id" : "65E4A8D7-8D16-4C24-8E30-7C650C04352A",
            "label" : "Mode",
            "signal" : "number",
            "socket" : {
              "id" : "B6BFD3FC-0B2E-4888-BF53-EBDD62C00DDF",
              "name" : "Mode"
            }
          },
          {
            "direction" : "input",
            "id" : "81154A48-D38A-4A60-87F1-15D3B004C1A3",
            "label" : "Low",
            "signal" : "number",
            "socket" : {
              "id" : "B6BFD3FC-0B2E-4888-BF53-EBDD62C00DDF",
              "name" : "Low"
            }
          },
          {
            "direction" : "input",
            "id" : "CADC934B-9062-4488-BAD6-2F520077A20B",
            "label" : "Octaves",
            "signal" : "number",
            "socket" : {
              "id" : "B6BFD3FC-0B2E-4888-BF53-EBDD62C00DDF",
              "name" : "Octaves"
            }
          },
          {
            "direction" : "input",
            "id" : "60C94BB8-101F-4519-AFB5-8A426123F634",
            "label" : "Tone",
            "signal" : "number",
            "socket" : {
              "id" : "B6BFD3FC-0B2E-4888-BF53-EBDD62C00DDF",
              "name" : "Tone"
            }
          },
          {
            "direction" : "input",
            "id" : "4E9AA66C-3271-4894-8971-5527FE653172",
            "label" : "Vibrato",
            "signal" : "number",
            "socket" : {
              "id" : "B6BFD3FC-0B2E-4888-BF53-EBDD62C00DDF",
              "name" : "Vibrato"
            }
          },
          {
            "direction" : "input",
            "id" : "66617422-068E-46EA-8286-C1DF7EE20EEE",
            "label" : "Release",
            "signal" : "number",
            "socket" : {
              "id" : "B6BFD3FC-0B2E-4888-BF53-EBDD62C00DDF",
              "name" : "Release"
            }
          },
          {
            "direction" : "input",
            "id" : "86C78FDD-B474-4EAE-85F0-8C8BA921AF17",
            "label" : "Z",
            "signal" : "number",
            "socket" : {
              "id" : "F5C23A17-0AC3-4C7C-8023-F66C7FE20D2F",
              "name" : "Z"
            }
          }
        ],
        "presets" : [

        ],
        "version" : 8
      },
      "title" : "Ribbon voices"
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "16CCB1AC-8153-4613-AF53-EC9A10AF86CE",
      "label" : "Mode",
      "signal" : "number",
      "socket" : {
        "id" : "6691F010-C5C0-4C53-AC54-6614C610041F",
        "name" : "@65E4A8D7-8D16-4C24-8E30-7C650C04352A"
      }
    },
    {
      "direction" : "input",
      "id" : "DD7BC34A-4BCB-49B3-A909-88133D2F8152",
      "label" : "Low Hz",
      "signal" : "number",
      "socket" : {
        "id" : "6691F010-C5C0-4C53-AC54-6614C610041F",
        "name" : "@81154A48-D38A-4A60-87F1-15D3B004C1A3"
      }
    },
    {
      "direction" : "input",
      "id" : "A2826C53-F939-478C-8FDD-59B30ABC77A1",
      "label" : "Range",
      "signal" : "number",
      "socket" : {
        "id" : "6691F010-C5C0-4C53-AC54-6614C610041F",
        "name" : "@CADC934B-9062-4488-BAD6-2F520077A20B"
      }
    },
    {
      "direction" : "input",
      "id" : "9834CDDA-BC5A-4ED6-A3B4-01170E4E347C",
      "label" : "Timbre",
      "signal" : "number",
      "socket" : {
        "id" : "6691F010-C5C0-4C53-AC54-6614C610041F",
        "name" : "@60C94BB8-101F-4519-AFB5-8A426123F634"
      }
    },
    {
      "direction" : "input",
      "id" : "7B099D8D-274F-45A6-8230-15B32481E8D2",
      "label" : "Vibrato",
      "signal" : "number",
      "socket" : {
        "id" : "6691F010-C5C0-4C53-AC54-6614C610041F",
        "name" : "@4E9AA66C-3271-4894-8971-5527FE653172"
      }
    },
    {
      "direction" : "input",
      "id" : "1661DBE0-2706-4D02-8669-B6C1DCFAB1BF",
      "label" : "Release",
      "signal" : "number",
      "socket" : {
        "id" : "6691F010-C5C0-4C53-AC54-6614C610041F",
        "name" : "@66617422-068E-46EA-8286-C1DF7EE20EEE"
      }
    },
    {
      "direction" : "input",
      "id" : "E738AD1A-A537-4F24-9814-081F09400A19",
      "label" : "Depth",
      "signal" : "number",
      "socket" : {
        "id" : "6691F010-C5C0-4C53-AC54-6614C610041F",
        "name" : "@86C78FDD-B474-4EAE-85F0-8C8BA921AF17"
      }
    },
    {
      "direction" : "input",
      "id" : "D65EE420-BB32-472F-A3E1-77C6E4E4F0FA",
      "label" : "Loop",
      "signal" : "event",
      "socket" : {
        "id" : "21EF5F2F-C718-4F87-B333-45D4FD61073C",
        "name" : "Record"
      }
    },
    {
      "direction" : "input",
      "id" : "4E9267CC-4043-4C01-A1BA-2896F8130723",
      "label" : "Clear",
      "signal" : "event",
      "socket" : {
        "id" : "21EF5F2F-C718-4F87-B333-45D4FD61073C",
        "name" : "Clear"
      }
    },
    {
      "direction" : "input",
      "id" : "5D5D9A61-797A-4D48-B70A-99FCE7712D89",
      "label" : "Overdub",
      "signal" : "number",
      "socket" : {
        "id" : "21EF5F2F-C718-4F87-B333-45D4FD61073C",
        "name" : "Overdub"
      }
    }
  ],
  "presets" : [
    {
      "id" : "D7939773-CCA7-477F-A062-F4C3BD1266B4",
      "name" : "Classic",
      "values" : {
        "@1661DBE0-2706-4D02-8669-B6C1DCFAB1BF" : {
          "number" : {
            "_0" : 0.14
          }
        },
        "@16CCB1AC-8153-4613-AF53-EC9A10AF86CE" : {
          "number" : {
            "_0" : 0
          }
        },
        "@5D5D9A61-797A-4D48-B70A-99FCE7712D89" : {
          "number" : {
            "_0" : 0
          }
        },
        "@7B099D8D-274F-45A6-8230-15B32481E8D2" : {
          "number" : {
            "_0" : 0.3
          }
        },
        "@9834CDDA-BC5A-4ED6-A3B4-01170E4E347C" : {
          "number" : {
            "_0" : 0.24
          }
        },
        "@A2826C53-F939-478C-8FDD-59B30ABC77A1" : {
          "number" : {
            "_0" : 3
          }
        },
        "@DD7BC34A-4BCB-49B3-A909-88133D2F8152" : {
          "number" : {
            "_0" : 90
          }
        },
        "@E738AD1A-A537-4F24-9814-081F09400A19" : {
          "number" : {
            "_0" : 0
          }
        }
      }
    },
    {
      "id" : "60DDF0A1-6703-4806-939F-9D00073516DB",
      "name" : "Polyphonic",
      "values" : {
        "@1661DBE0-2706-4D02-8669-B6C1DCFAB1BF" : {
          "number" : {
            "_0" : 0.14
          }
        },
        "@16CCB1AC-8153-4613-AF53-EC9A10AF86CE" : {
          "number" : {
            "_0" : 1
          }
        },
        "@5D5D9A61-797A-4D48-B70A-99FCE7712D89" : {
          "number" : {
            "_0" : 0
          }
        },
        "@7B099D8D-274F-45A6-8230-15B32481E8D2" : {
          "number" : {
            "_0" : 0.3
          }
        },
        "@9834CDDA-BC5A-4ED6-A3B4-01170E4E347C" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@A2826C53-F939-478C-8FDD-59B30ABC77A1" : {
          "number" : {
            "_0" : 3
          }
        },
        "@DD7BC34A-4BCB-49B3-A909-88133D2F8152" : {
          "number" : {
            "_0" : 90
          }
        },
        "@E738AD1A-A537-4F24-9814-081F09400A19" : {
          "number" : {
            "_0" : 0
          }
        }
      }
    },
    {
      "id" : "301F0FED-0572-4127-B60F-F1D2B62BC87A",
      "name" : "Magnetic",
      "values" : {
        "@1661DBE0-2706-4D02-8669-B6C1DCFAB1BF" : {
          "number" : {
            "_0" : 0.35
          }
        },
        "@16CCB1AC-8153-4613-AF53-EC9A10AF86CE" : {
          "number" : {
            "_0" : 2
          }
        },
        "@5D5D9A61-797A-4D48-B70A-99FCE7712D89" : {
          "number" : {
            "_0" : 0
          }
        },
        "@7B099D8D-274F-45A6-8230-15B32481E8D2" : {
          "number" : {
            "_0" : 0.3
          }
        },
        "@9834CDDA-BC5A-4ED6-A3B4-01170E4E347C" : {
          "number" : {
            "_0" : 0.24
          }
        },
        "@A2826C53-F939-478C-8FDD-59B30ABC77A1" : {
          "number" : {
            "_0" : 3
          }
        },
        "@DD7BC34A-4BCB-49B3-A909-88133D2F8152" : {
          "number" : {
            "_0" : 90
          }
        },
        "@E738AD1A-A537-4F24-9814-081F09400A19" : {
          "number" : {
            "_0" : 0
          }
        }
      }
    },
    {
      "id" : "3316E91F-C495-4720-9400-F0B8A6026BCC",
      "name" : "Duet",
      "values" : {
        "@1661DBE0-2706-4D02-8669-B6C1DCFAB1BF" : {
          "number" : {
            "_0" : 0.14
          }
        },
        "@16CCB1AC-8153-4613-AF53-EC9A10AF86CE" : {
          "number" : {
            "_0" : 3
          }
        },
        "@5D5D9A61-797A-4D48-B70A-99FCE7712D89" : {
          "number" : {
            "_0" : 0
          }
        },
        "@7B099D8D-274F-45A6-8230-15B32481E8D2" : {
          "number" : {
            "_0" : 0.3
          }
        },
        "@9834CDDA-BC5A-4ED6-A3B4-01170E4E347C" : {
          "number" : {
            "_0" : 0.34
          }
        },
        "@A2826C53-F939-478C-8FDD-59B30ABC77A1" : {
          "number" : {
            "_0" : 3
          }
        },
        "@DD7BC34A-4BCB-49B3-A909-88133D2F8152" : {
          "number" : {
            "_0" : 90
          }
        },
        "@E738AD1A-A537-4F24-9814-081F09400A19" : {
          "number" : {
            "_0" : 0
          }
        }
      }
    },
    {
      "id" : "841BBB06-0BE3-435A-86F4-027E92E9874E",
      "name" : "Air",
      "values" : {
        "@1661DBE0-2706-4D02-8669-B6C1DCFAB1BF" : {
          "number" : {
            "_0" : 0.2
          }
        },
        "@16CCB1AC-8153-4613-AF53-EC9A10AF86CE" : {
          "number" : {
            "_0" : 4
          }
        },
        "@5D5D9A61-797A-4D48-B70A-99FCE7712D89" : {
          "number" : {
            "_0" : 0
          }
        },
        "@7B099D8D-274F-45A6-8230-15B32481E8D2" : {
          "number" : {
            "_0" : 0.3
          }
        },
        "@9834CDDA-BC5A-4ED6-A3B4-01170E4E347C" : {
          "number" : {
            "_0" : 0.24
          }
        },
        "@A2826C53-F939-478C-8FDD-59B30ABC77A1" : {
          "number" : {
            "_0" : 3
          }
        },
        "@DD7BC34A-4BCB-49B3-A909-88133D2F8152" : {
          "number" : {
            "_0" : 90
          }
        },
        "@E738AD1A-A537-4F24-9814-081F09400A19" : {
          "number" : {
            "_0" : 0
          }
        }
      }
    }
  ],
  "version" : 8
}