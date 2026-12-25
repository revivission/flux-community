{
  "version": 1,
  "patches": [
    {
      "id": "8F1154C1-1C2A-4C94-A5A6-C0BDF06D88D6",
      "kind": "Time",
      "position": [
        0,
        0
      ],
      "numbers": {},
      "colors": {}
    },
    {
      "id": "941A5267-7EE5-4F24-89DD-4E2FAEC7A52A",
      "kind": "Number",
      "position": [
        0,
        135
      ],
      "numbers": {
        "Value": 0.55
      },
      "colors": {}
    },
    {
      "id": "863B2CDE-83B8-4106-878B-B5534883184F",
      "kind": "Multiply",
      "position": [
        250,
        45
      ],
      "numbers": {},
      "colors": {}
    },
    {
      "id": "556249EA-81D7-4F39-998F-1E9EAA47AD46",
      "kind": "Color",
      "position": [
        250,
        230
      ],
      "numbers": {},
      "colors": {
        "Color": {
          "r": 1,
          "g": 0.68,
          "b": 0.14,
          "a": 1
        }
      }
    },
    {
      "id": "99AC566A-8EB6-4E9C-83FE-0ED75A7FAAAC",
      "kind": "Gradient",
      "position": [
        500,
        60
      ],
      "numbers": {
        "Style": 2,
        "Angle": 35
      },
      "colors": {
        "End": {
          "r": 0.85,
          "g": 0.14,
          "b": 0.65,
          "a": 1
        }
      }
    },
    {
      "id": "BA2D4D53-770B-4F43-87B3-55ACAB6A4E15",
      "kind": "LFO",
      "position": [
        0,
        315
      ],
      "numbers": {
        "Frequency": 0.26,
        "Amplitude": 0.04,
        "Offset": 0
      },
      "colors": {}
    },
    {
      "id": "EA4E6D44-9358-4BE6-8B2C-271E3D112EFF",
      "kind": "Add",
      "position": [
        250,
        405
      ],
      "numbers": {
        "B": 0.31
      },
      "colors": {}
    },
    {
      "id": "70EB355E-03A1-475B-99AE-CB3DA9FB65BC",
      "kind": "Circle",
      "position": [
        500,
        330
      ],
      "numbers": {
        "Softness": 0.006
      },
      "colors": {}
    },
    {
      "id": "5296FF45-6BD2-4380-9CD0-1EDDD77CBC77",
      "kind": "Blend",
      "position": [
        750,
        200
      ],
      "numbers": {
        "Mode": 3
      },
      "colors": {}
    },
    {
      "id": "D700AE17-D982-43F9-B274-F14FF8720FC5",
      "kind": "Mouse Position",
      "position": [
        0,
        710
      ],
      "numbers": {},
      "colors": {}
    },
    {
      "id": "4CB59E0B-F094-48AF-899E-4431350590BF",
      "kind": "Range",
      "position": [
        250,
        640
      ],
      "numbers": {
        "To min": -75,
        "To max": 75
      },
      "colors": {}
    },
    {
      "id": "DF024B51-5CBE-4550-A1CF-F63F92094FFA",
      "kind": "Rectangle",
      "position": [
        250,
        960
      ],
      "numbers": {
        "Height": 0.018,
        "Width": 0.82,
        "Softness": 0.003
      },
      "colors": {
        "Color": {
          "r": 0.33,
          "g": 0.84,
          "b": 1,
          "a": 1
        }
      }
    },
    {
      "id": "3EFBB63E-B660-43D8-BA86-50AC99509CB6",
      "kind": "Transform",
      "position": [
        500,
        740
      ],
      "numbers": {},
      "colors": {}
    },
    {
      "id": "D74C5644-C55C-4CB7-A61D-A97649F55953",
      "kind": "Blur",
      "position": [
        750,
        675
      ],
      "numbers": {
        "Radius": 6
      },
      "colors": {}
    },
    {
      "id": "B2F2EAE9-7333-487E-AAB7-6A511B534157",
      "kind": "Blend",
      "position": [
        1000,
        375
      ],
      "numbers": {
        "Mode": 2
      },
      "colors": {}
    },
    {
      "id": "FDC8F97C-70C0-42B0-A4DA-9F3196BB1DC5",
      "kind": "Render",
      "position": [
        1250,
        425
      ],
      "numbers": {
        "Glow": 0.65
      },
      "colors": {}
    }
  ],
  "links": [
    {
      "source": {
        "id": "8F1154C1-1C2A-4C94-A5A6-C0BDF06D88D6",
        "name": "Seconds"
      },
      "target": {
        "id": "863B2CDE-83B8-4106-878B-B5534883184F",
        "name": "A"
      }
    },
    {
      "source": {
        "id": "941A5267-7EE5-4F24-89DD-4E2FAEC7A52A",
        "name": "Value"
      },
      "target": {
        "id": "863B2CDE-83B8-4106-878B-B5534883184F",
        "name": "B"
      }
    },
    {
      "source": {
        "id": "863B2CDE-83B8-4106-878B-B5534883184F",
        "name": "Value"
      },
      "target": {
        "id": "99AC566A-8EB6-4E9C-83FE-0ED75A7FAAAC",
        "name": "Phase"
      }
    },
    {
      "source": {
        "id": "556249EA-81D7-4F39-998F-1E9EAA47AD46",
        "name": "Color"
      },
      "target": {
        "id": "99AC566A-8EB6-4E9C-83FE-0ED75A7FAAAC",
        "name": "Start"
      }
    },
    {
      "source": {
        "id": "BA2D4D53-770B-4F43-87B3-55ACAB6A4E15",
        "name": "Value"
      },
      "target": {
        "id": "EA4E6D44-9358-4BE6-8B2C-271E3D112EFF",
        "name": "A"
      }
    },
    {
      "source": {
        "id": "EA4E6D44-9358-4BE6-8B2C-271E3D112EFF",
        "name": "Value"
      },
      "target": {
        "id": "70EB355E-03A1-475B-99AE-CB3DA9FB65BC",
        "name": "Radius"
      }
    },
    {
      "source": {
        "id": "99AC566A-8EB6-4E9C-83FE-0ED75A7FAAAC",
        "name": "Image"
      },
      "target": {
        "id": "5296FF45-6BD2-4380-9CD0-1EDDD77CBC77",
        "name": "Base"
      }
    },
    {
      "source": {
        "id": "70EB355E-03A1-475B-99AE-CB3DA9FB65BC",
        "name": "Image"
      },
      "target": {
        "id": "5296FF45-6BD2-4380-9CD0-1EDDD77CBC77",
        "name": "Layer"
      }
    },
    {
      "source": {
        "id": "D700AE17-D982-43F9-B274-F14FF8720FC5",
        "name": "X"
      },
      "target": {
        "id": "4CB59E0B-F094-48AF-899E-4431350590BF",
        "name": "Value"
      }
    },
    {
      "source": {
        "id": "D700AE17-D982-43F9-B274-F14FF8720FC5",
        "name": "Y"
      },
      "target": {
        "id": "DF024B51-5CBE-4550-A1CF-F63F92094FFA",
        "name": "Y"
      }
    },
    {
      "source": {
        "id": "4CB59E0B-F094-48AF-899E-4431350590BF",
        "name": "Value"
      },
      "target": {
        "id": "3EFBB63E-B660-43D8-BA86-50AC99509CB6",
        "name": "Angle"
      }
    },
    {
      "source": {
        "id": "DF024B51-5CBE-4550-A1CF-F63F92094FFA",
        "name": "Image"
      },
      "target": {
        "id": "3EFBB63E-B660-43D8-BA86-50AC99509CB6",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "3EFBB63E-B660-43D8-BA86-50AC99509CB6",
        "name": "Image"
      },
      "target": {
        "id": "D74C5644-C55C-4CB7-A61D-A97649F55953",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "5296FF45-6BD2-4380-9CD0-1EDDD77CBC77",
        "name": "Image"
      },
      "target": {
        "id": "B2F2EAE9-7333-487E-AAB7-6A511B534157",
        "name": "Base"
      }
    },
    {
      "source": {
        "id": "D74C5644-C55C-4CB7-A61D-A97649F55953",
        "name": "Image"
      },
      "target": {
        "id": "B2F2EAE9-7333-487E-AAB7-6A511B534157",
        "name": "Layer"
      }
    },
    {
      "source": {
        "id": "B2F2EAE9-7333-487E-AAB7-6A511B534157",
        "name": "Image"
      },
      "target": {
        "id": "FDC8F97C-70C0-42B0-A4DA-9F3196BB1DC5",
        "name": "Image"
      }
    }
  ]
}
