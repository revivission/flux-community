{
  "fadeSeconds" : 0,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "D3458340-CB60-4939-BC6C-4242EC77D1A0",
        "name" : "Phase"
      },
      "target" : {
        "id" : "08A702B2-8B31-4953-8B3A-56B7C7C81973",
        "name" : "Phase"
      }
    },
    {
      "source" : {
        "id" : "08A702B2-8B31-4953-8B3A-56B7C7C81973",
        "name" : "Audio"
      },
      "target" : {
        "id" : "A1893B0C-9093-4757-B0B0-3E1CA6C41D6B",
        "name" : "Audio"
      }
    },
    {
      "source" : {
        "id" : "08A702B2-8B31-4953-8B3A-56B7C7C81973",
        "name" : "Audio"
      },
      "target" : {
        "id" : "26C214E8-13A0-4E73-A6BD-4A47A8868844",
        "name" : "Audio"
      }
    },
    {
      "source" : {
        "id" : "26C214E8-13A0-4E73-A6BD-4A47A8868844",
        "name" : "Image"
      },
      "target" : {
        "id" : "FD854EE2-2A47-4D23-9588-89BBEF29AD7F",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "FD854EE2-2A47-4D23-9588-89BBEF29AD7F",
        "name" : "Image"
      },
      "target" : {
        "id" : "7A6DCA6E-A8B5-407A-AAAB-C66BB220B705",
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
      "id" : "D3458340-CB60-4939-BC6C-4242EC77D1A0",
      "kind" : "Phase Generator",
      "numbers" : {
        "Calibration" : 0,
        "Difference" : 0.8
      },
      "position" : [
        0,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "08A702B2-8B31-4953-8B3A-56B7C7C81973",
      "kind" : "Binaural Oscillator",
      "numbers" : {
        "Gate" : 1,
        "Level" : 0.12,
        "Reference" : 200
      },
      "position" : [
        318,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "A1893B0C-9093-4757-B0B0-3E1CA6C41D6B",
      "kind" : "Audio Output",
      "numbers" : {

      },
      "position" : [
        636,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "26C214E8-13A0-4E73-A6BD-4A47A8868844",
      "kind" : "Phase Scope",
      "numbers" : {
        "Copies" : 6,
        "Depth" : 0.65,
        "Gain" : 14,
        "Stroke" : 1.2
      },
      "position" : [
        636,
        380
      ]
    },
    {
      "colors" : {

      },
      "id" : "FD854EE2-2A47-4D23-9588-89BBEF29AD7F",
      "kind" : "Bloom",
      "numbers" : {
        "Intensity" : 0.62,
        "Radius" : 8
      },
      "position" : [
        954,
        380
      ]
    },
    {
      "colors" : {

      },
      "id" : "7A6DCA6E-A8B5-407A-AAAB-C66BB220B705",
      "kind" : "Render",
      "numbers" : {
        "Glow" : 0.06
      },
      "position" : [
        1272,
        380
      ]
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "A7E8998B-6418-4A06-A78A-E404F1FACAA1",
      "label" : "Reference",
      "signal" : "number",
      "socket" : {
        "id" : "08A702B2-8B31-4953-8B3A-56B7C7C81973",
        "name" : "Reference"
      }
    },
    {
      "direction" : "input",
      "id" : "8D1D0720-6E4C-4DCE-B80E-A191616B0508",
      "label" : "Level",
      "signal" : "number",
      "socket" : {
        "id" : "08A702B2-8B31-4953-8B3A-56B7C7C81973",
        "name" : "Level"
      }
    },
    {
      "direction" : "input",
      "id" : "6905AB66-FDBA-40D4-9FCA-17BE3B512786",
      "label" : "Gate",
      "signal" : "number",
      "socket" : {
        "id" : "08A702B2-8B31-4953-8B3A-56B7C7C81973",
        "name" : "Gate"
      }
    },
    {
      "direction" : "input",
      "id" : "B4D8AB8E-036E-420D-85C7-70618A4E024F",
      "label" : "Calibration",
      "signal" : "number",
      "socket" : {
        "id" : "D3458340-CB60-4939-BC6C-4242EC77D1A0",
        "name" : "Calibration"
      }
    },
    {
      "direction" : "input",
      "id" : "F9543DD3-E132-4E28-910C-63C48EE7A89C",
      "label" : "Difference",
      "signal" : "number",
      "socket" : {
        "id" : "D3458340-CB60-4939-BC6C-4242EC77D1A0",
        "name" : "Difference"
      }
    },
    {
      "direction" : "input",
      "id" : "87DDC588-3B1F-44DF-921A-6F726E779594",
      "label" : "Gain",
      "signal" : "number",
      "socket" : {
        "id" : "26C214E8-13A0-4E73-A6BD-4A47A8868844",
        "name" : "Gain"
      }
    },
    {
      "direction" : "input",
      "id" : "45C987DE-B89F-4DCD-B2DC-0677B2B48C00",
      "label" : "Depth",
      "signal" : "number",
      "socket" : {
        "id" : "26C214E8-13A0-4E73-A6BD-4A47A8868844",
        "name" : "Depth"
      }
    },
    {
      "direction" : "input",
      "id" : "405FD0D8-80CB-425C-946D-96752AEC10C2",
      "label" : "Copies",
      "signal" : "number",
      "socket" : {
        "id" : "26C214E8-13A0-4E73-A6BD-4A47A8868844",
        "name" : "Copies"
      }
    },
    {
      "direction" : "input",
      "id" : "D0CD05D7-7A77-4203-9A33-2237321B6A3E",
      "label" : "Stroke",
      "signal" : "number",
      "socket" : {
        "id" : "26C214E8-13A0-4E73-A6BD-4A47A8868844",
        "name" : "Stroke"
      }
    },
    {
      "direction" : "output",
      "id" : "03D4C2D1-3093-4561-A543-6CC9E93E1DC8",
      "label" : "Phase",
      "signal" : "phase",
      "socket" : {
        "id" : "D3458340-CB60-4939-BC6C-4242EC77D1A0",
        "name" : "Phase"
      }
    },
    {
      "direction" : "input",
      "id" : "C28DE84A-4866-4C6D-A480-B0A8D0DFF70E",
      "label" : "Bloom",
      "signal" : "number",
      "socket" : {
        "id" : "FD854EE2-2A47-4D23-9588-89BBEF29AD7F",
        "name" : "Intensity"
      }
    }
  ],
  "presets" : [
    {
      "id" : "1CE5538B-5EAC-4074-A977-59FA5AC72B54",
      "name" : "Prism",
      "values" : {
        "@405FD0D8-80CB-425C-946D-96752AEC10C2" : {
          "number" : {
            "_0" : 6
          }
        },
        "@45C987DE-B89F-4DCD-B2DC-0677B2B48C00" : {
          "number" : {
            "_0" : 0.65
          }
        },
        "@87DDC588-3B1F-44DF-921A-6F726E779594" : {
          "number" : {
            "_0" : 14
          }
        },
        "@A7E8998B-6418-4A06-A78A-E404F1FACAA1" : {
          "number" : {
            "_0" : 200
          }
        },
        "@C28DE84A-4866-4C6D-A480-B0A8D0DFF70E" : {
          "number" : {
            "_0" : 0.62
          }
        },
        "@D0CD05D7-7A77-4203-9A33-2237321B6A3E" : {
          "number" : {
            "_0" : 1.2
          }
        },
        "@F9543DD3-E132-4E28-910C-63C48EE7A89C" : {
          "number" : {
            "_0" : 0.8
          }
        }
      }
    },
    {
      "id" : "E87BC7AD-7BE7-4097-8A95-CB01EF306680",
      "name" : "Scope",
      "values" : {
        "@405FD0D8-80CB-425C-946D-96752AEC10C2" : {
          "number" : {
            "_0" : 1
          }
        },
        "@45C987DE-B89F-4DCD-B2DC-0677B2B48C00" : {
          "number" : {
            "_0" : 0
          }
        },
        "@87DDC588-3B1F-44DF-921A-6F726E779594" : {
          "number" : {
            "_0" : 14
          }
        },
        "@A7E8998B-6418-4A06-A78A-E404F1FACAA1" : {
          "number" : {
            "_0" : 200
          }
        },
        "@C28DE84A-4866-4C6D-A480-B0A8D0DFF70E" : {
          "number" : {
            "_0" : 0.62
          }
        },
        "@D0CD05D7-7A77-4203-9A33-2237321B6A3E" : {
          "number" : {
            "_0" : 1.2
          }
        },
        "@F9543DD3-E132-4E28-910C-63C48EE7A89C" : {
          "number" : {
            "_0" : 0.26
          }
        }
      }
    },
    {
      "id" : "B563AE1F-9D9A-4990-95E2-E9892D5327FC",
      "name" : "Helix",
      "values" : {
        "@405FD0D8-80CB-425C-946D-96752AEC10C2" : {
          "number" : {
            "_0" : 10
          }
        },
        "@45C987DE-B89F-4DCD-B2DC-0677B2B48C00" : {
          "number" : {
            "_0" : 1
          }
        },
        "@87DDC588-3B1F-44DF-921A-6F726E779594" : {
          "number" : {
            "_0" : 14
          }
        },
        "@A7E8998B-6418-4A06-A78A-E404F1FACAA1" : {
          "number" : {
            "_0" : 200
          }
        },
        "@C28DE84A-4866-4C6D-A480-B0A8D0DFF70E" : {
          "number" : {
            "_0" : 0.62
          }
        },
        "@D0CD05D7-7A77-4203-9A33-2237321B6A3E" : {
          "number" : {
            "_0" : 1.2
          }
        },
        "@F9543DD3-E132-4E28-910C-63C48EE7A89C" : {
          "number" : {
            "_0" : 0.43
          }
        }
      }
    },
    {
      "id" : "94BDC360-D850-4F01-A32D-7FDEDED4D00F",
      "name" : "Silk",
      "values" : {
        "@405FD0D8-80CB-425C-946D-96752AEC10C2" : {
          "number" : {
            "_0" : 12
          }
        },
        "@45C987DE-B89F-4DCD-B2DC-0677B2B48C00" : {
          "number" : {
            "_0" : 0.48
          }
        },
        "@87DDC588-3B1F-44DF-921A-6F726E779594" : {
          "number" : {
            "_0" : 14
          }
        },
        "@A7E8998B-6418-4A06-A78A-E404F1FACAA1" : {
          "number" : {
            "_0" : 200
          }
        },
        "@C28DE84A-4866-4C6D-A480-B0A8D0DFF70E" : {
          "number" : {
            "_0" : 0.62
          }
        },
        "@D0CD05D7-7A77-4203-9A33-2237321B6A3E" : {
          "number" : {
            "_0" : 0.53
          }
        },
        "@F9543DD3-E132-4E28-910C-63C48EE7A89C" : {
          "number" : {
            "_0" : 0.8
          }
        }
      }
    },
    {
      "id" : "F87B2ED5-455E-4F9A-B0AE-7C7ED9EA9268",
      "name" : "Orbit",
      "values" : {
        "@405FD0D8-80CB-425C-946D-96752AEC10C2" : {
          "number" : {
            "_0" : 6
          }
        },
        "@45C987DE-B89F-4DCD-B2DC-0677B2B48C00" : {
          "number" : {
            "_0" : 0.93
          }
        },
        "@87DDC588-3B1F-44DF-921A-6F726E779594" : {
          "number" : {
            "_0" : 10
          }
        },
        "@A7E8998B-6418-4A06-A78A-E404F1FACAA1" : {
          "number" : {
            "_0" : 200
          }
        },
        "@C28DE84A-4866-4C6D-A480-B0A8D0DFF70E" : {
          "number" : {
            "_0" : 0.62
          }
        },
        "@D0CD05D7-7A77-4203-9A33-2237321B6A3E" : {
          "number" : {
            "_0" : 1.2
          }
        },
        "@F9543DD3-E132-4E28-910C-63C48EE7A89C" : {
          "number" : {
            "_0" : 0.12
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
      "b" : 1,
      "g" : 0.58,
      "r" : 0.68
    },
    "duration" : 16,
    "installation" : false,
    "instructions" : "Choose Scope to plot the left channel across and the right channel up. Change Difference slowly. Try Helix to see copies of that same trace in depth.",
    "loop" : true,
    "saveState" : false,
    "title" : "Lissajous",
    "typography" : "Rounded",
    "widgets" : [
      {
        "id" : "4402DC7D-6D14-45D9-8B0F-3411FF52B40B",
        "kind" : "Presets",
        "name" : "Looks"
      },
      {
        "id" : "A76B7117-8EF5-4CFF-B11E-28A4F15FD2BA",
        "kind" : "Slider",
        "name" : "Reference",
        "port" : "A7E8998B-6418-4A06-A78A-E404F1FACAA1"
      },
      {
        "id" : "92726C1A-E23C-4C98-8AF1-A97DF40525D0",
        "kind" : "Slider",
        "name" : "Level",
        "port" : "8D1D0720-6E4C-4DCE-B80E-A191616B0508"
      },
      {
        "id" : "8F41E930-3CCA-45D7-A056-96D332CE98DB",
        "kind" : "Slider",
        "name" : "Gate",
        "port" : "6905AB66-FDBA-40D4-9FCA-17BE3B512786"
      },
      {
        "id" : "F35F973B-85DA-44D2-913F-7149E3DDE7D5",
        "kind" : "Slider",
        "name" : "Calibration",
        "port" : "B4D8AB8E-036E-420D-85C7-70618A4E024F"
      },
      {
        "id" : "6A231226-3775-4739-9ABF-552CDEAD02F3",
        "kind" : "Slider",
        "name" : "Difference",
        "port" : "F9543DD3-E132-4E28-910C-63C48EE7A89C"
      },
      {
        "id" : "F6F3C490-6A90-4FE5-A525-E39A80CCFC2E",
        "kind" : "Slider",
        "name" : "Gain",
        "port" : "87DDC588-3B1F-44DF-921A-6F726E779594"
      },
      {
        "id" : "96049809-DCA4-4B23-875D-C92AE8F604E5",
        "kind" : "Slider",
        "name" : "Depth",
        "port" : "45C987DE-B89F-4DCD-B2DC-0677B2B48C00"
      },
      {
        "id" : "7EB503F2-2931-425D-9C91-1F0C50553762",
        "kind" : "Slider",
        "name" : "Copies",
        "port" : "405FD0D8-80CB-425C-946D-96752AEC10C2"
      },
      {
        "id" : "F0D8F607-E5CC-48C4-9733-EED84192C52B",
        "kind" : "Slider",
        "name" : "Stroke",
        "port" : "D0CD05D7-7A77-4203-9A33-2237321B6A3E"
      },
      {
        "id" : "400930F8-BE44-41A0-AF9F-4C2BDAA06917",
        "kind" : "Slider",
        "name" : "Bloom",
        "port" : "C28DE84A-4866-4C6D-A480-B0A8D0DFF70E"
      },
      {
        "id" : "BE385285-5EB5-4F98-B021-4C7C00480023",
        "kind" : "Multitouch",
        "name" : "Pad"
      }
    ]
  },
  "version" : 10
}