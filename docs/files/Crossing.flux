{
  "patches": [
    {
      "id": "19E0D05E-315A-52EC-B89A-FCA4252B25C2",
      "kind": "Mesh Studio",
      "position": [
        15,
        15
      ],
      "numbers": {
        "Mesh": 1,
        "Spin": 0.15,
        "Pitch": 0,
        "Warp": 0,
        "Metal": 0.25
      },
      "colors": {
        "Tint": {
          "r": 0.12156862745098039,
          "g": 0.6392156862745098,
          "b": 0.6901960784313725,
          "a": 1.0
        }
      }
    },
    {
      "id": "003F567E-2934-5FEF-BC96-EDB2BBD67585",
      "kind": "Mesh Studio",
      "position": [
        15,
        735
      ],
      "numbers": {
        "Mesh": 2,
        "Spin": 0,
        "Pitch": 24,
        "Warp": 0,
        "Metal": 0.23,
        "X": 0.3
      },
      "colors": {
        "Tint": {
          "r": 1.0,
          "g": 0.2784313725490196,
          "b": 0.07058823529411765,
          "a": 1.0
        }
      }
    },
    {
      "id": "2898AD7E-E708-50BE-A14F-DD08C7A19852",
      "kind": "Mesh Scene",
      "position": [
        351,
        420
      ],
      "numbers": {
        "Distance": 3.65,
        "Lens": 45,
        "Light X": 0.345,
        "Light Y": 0.31
      },
      "colors": {}
    },
    {
      "id": "BD3F86A5-8C08-5ADF-A383-D84A1EE6F7CE",
      "kind": "Render",
      "position": [
        655,
        470
      ],
      "numbers": {
        "Glow": 0
      },
      "colors": {
        "Backdrop": {
          "r": 0.03137254901960784,
          "g": 0.058823529411764705,
          "b": 0.12549019607843137,
          "a": 1.0
        }
      }
    }
  ],
  "links": [
    {
      "source": {
        "id": "19E0D05E-315A-52EC-B89A-FCA4252B25C2",
        "name": "Object"
      },
      "target": {
        "id": "2898AD7E-E708-50BE-A14F-DD08C7A19852",
        "name": "A"
      }
    },
    {
      "source": {
        "id": "003F567E-2934-5FEF-BC96-EDB2BBD67585",
        "name": "Object"
      },
      "target": {
        "id": "2898AD7E-E708-50BE-A14F-DD08C7A19852",
        "name": "B"
      }
    },
    {
      "source": {
        "id": "2898AD7E-E708-50BE-A14F-DD08C7A19852",
        "name": "Image"
      },
      "target": {
        "id": "BD3F86A5-8C08-5ADF-A383-D84A1EE6F7CE",
        "name": "Image"
      }
    }
  ],
  "ports": [
    {
      "id": "59B835CE-DFA3-5158-8C83-B14B46019D23",
      "signal": "number",
      "direction": "input",
      "label": "Orbit",
      "socket": {
        "id": "2898AD7E-E708-50BE-A14F-DD08C7A19852",
        "name": "Orbit"
      }
    },
    {
      "id": "B4CC1225-60A8-54E9-904E-38999D571D46",
      "signal": "number",
      "direction": "input",
      "label": "Pitch",
      "socket": {
        "id": "2898AD7E-E708-50BE-A14F-DD08C7A19852",
        "name": "Pitch"
      }
    },
    {
      "id": "C8AA87DC-3E61-5191-8404-F57A8FC602C6",
      "signal": "number",
      "direction": "input",
      "label": "Ring X",
      "socket": {
        "id": "003F567E-2934-5FEF-BC96-EDB2BBD67585",
        "name": "X"
      }
    },
    {
      "id": "CA3B1DBC-D6A1-552D-B4E3-699D63C49A6D",
      "signal": "number",
      "direction": "input",
      "label": "Ring Z",
      "socket": {
        "id": "003F567E-2934-5FEF-BC96-EDB2BBD67585",
        "name": "Z"
      }
    },
    {
      "id": "975F708D-A18D-5548-9C01-E5D7794A6AE6",
      "signal": "number",
      "direction": "input",
      "label": "Ring tilt",
      "socket": {
        "id": "003F567E-2934-5FEF-BC96-EDB2BBD67585",
        "name": "Pitch"
      }
    },
    {
      "id": "FFC20654-FCCE-5CD6-88A9-8458209E8D08",
      "signal": "number",
      "direction": "input",
      "label": "Lens",
      "socket": {
        "id": "2898AD7E-E708-50BE-A14F-DD08C7A19852",
        "name": "Lens"
      }
    }
  ],
  "version": 11,
  "minimumReaderBuild": 34,
  "presets": [
    {
      "id": "8AD4319F-25D8-5EAB-A47B-9C63936AA7C5",
      "name": "Landscape",
      "values": {
        "@59B835CE-DFA3-5158-8C83-B14B46019D23": {
          "number": {
            "_0": 0
          }
        },
        "@B4CC1225-60A8-54E9-904E-38999D571D46": {
          "number": {
            "_0": 0
          }
        },
        "@C8AA87DC-3E61-5191-8404-F57A8FC602C6": {
          "number": {
            "_0": 0.3
          }
        },
        "@CA3B1DBC-D6A1-552D-B4E3-699D63C49A6D": {
          "number": {
            "_0": 0
          }
        },
        "@975F708D-A18D-5548-9C01-E5D7794A6AE6": {
          "number": {
            "_0": 24
          }
        },
        "@FFC20654-FCCE-5CD6-88A9-8458209E8D08": {
          "number": {
            "_0": 45
          }
        }
      }
    },
    {
      "id": "53407D0E-2DE2-584A-962F-A41931ABC5ED",
      "name": "Portrait",
      "values": {
        "@59B835CE-DFA3-5158-8C83-B14B46019D23": {
          "number": {
            "_0": 0
          }
        },
        "@B4CC1225-60A8-54E9-904E-38999D571D46": {
          "number": {
            "_0": 0
          }
        },
        "@C8AA87DC-3E61-5191-8404-F57A8FC602C6": {
          "number": {
            "_0": 0.3
          }
        },
        "@CA3B1DBC-D6A1-552D-B4E3-699D63C49A6D": {
          "number": {
            "_0": 0
          }
        },
        "@975F708D-A18D-5548-9C01-E5D7794A6AE6": {
          "number": {
            "_0": 24
          }
        },
        "@FFC20654-FCCE-5CD6-88A9-8458209E8D08": {
          "number": {
            "_0": 82
          }
        }
      }
    }
  ]
}
