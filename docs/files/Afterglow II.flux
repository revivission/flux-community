{
  "version": 2,
  "patches": [
    {
      "id": "DE039920-6D74-558E-8629-50FF278BDC60",
      "kind": "Time",
      "position": [
        0,
        0
      ],
      "numbers": {},
      "colors": {}
    },
    {
      "id": "A27406C4-44AF-5054-AE1A-1CA311385FC9",
      "kind": "LFO",
      "position": [
        0,
        170
      ],
      "numbers": {
        "Frequency": 0.15,
        "Offset": 0.24,
        "Amplitude": 0.055
      },
      "colors": {}
    },
    {
      "id": "0F796D31-5CF1-5585-9229-7C74D23FADD1",
      "kind": "Microphone",
      "position": [
        0,
        445
      ],
      "numbers": {
        "Gain": 3
      },
      "colors": {}
    },
    {
      "id": "79051A27-B2D6-50E1-9C3F-AEA477E9F678",
      "kind": "Smooth",
      "position": [
        245,
        405
      ],
      "numbers": {
        "Seconds": 0.07
      },
      "colors": {}
    },
    {
      "id": "E7F54D68-511C-504F-92D0-BB50414EFB2E",
      "kind": "Multiply",
      "position": [
        480,
        415
      ],
      "numbers": {
        "B": 0.19
      },
      "colors": {}
    },
    {
      "id": "8B06FFB4-62B3-5FA8-9DE1-9951FB65DB7F",
      "kind": "Add",
      "position": [
        735,
        315
      ],
      "numbers": {},
      "colors": {}
    },
    {
      "id": "2F948F0F-E633-5558-B0F4-2A1682F31179",
      "kind": "Gradient",
      "position": [
        720,
        0
      ],
      "numbers": {
        "Style": 2,
        "Angle": 45
      },
      "colors": {
        "Start": {
          "r": 0.32941176470588235,
          "g": 1.0,
          "b": 0.9333333333333333,
          "a": 1
        },
        "End": {
          "r": 0.9372549019607843,
          "g": 0.29411764705882354,
          "b": 1.0,
          "a": 1
        }
      }
    },
    {
      "id": "F225F09B-6C8F-5818-BC57-BF54542CF58E",
      "kind": "Circle",
      "position": [
        990,
        315
      ],
      "numbers": {
        "Softness": 0.009
      },
      "colors": {}
    },
    {
      "id": "48743782-ADFC-5D7E-8368-34AA0240DA71",
      "kind": "Blend",
      "position": [
        1240,
        150
      ],
      "numbers": {
        "Mode": 3
      },
      "colors": {}
    },
    {
      "id": "C5E1124A-009C-507D-BBB3-F8452368317A",
      "kind": "Render",
      "position": [
        1480,
        225
      ],
      "numbers": {
        "Glow": 0.6
      },
      "colors": {}
    }
  ],
  "links": [
    {
      "source": {
        "id": "DE039920-6D74-558E-8629-50FF278BDC60",
        "name": "Seconds"
      },
      "target": {
        "id": "2F948F0F-E633-5558-B0F4-2A1682F31179",
        "name": "Phase"
      }
    },
    {
      "source": {
        "id": "0F796D31-5CF1-5585-9229-7C74D23FADD1",
        "name": "Level"
      },
      "target": {
        "id": "79051A27-B2D6-50E1-9C3F-AEA477E9F678",
        "name": "Value"
      }
    },
    {
      "source": {
        "id": "79051A27-B2D6-50E1-9C3F-AEA477E9F678",
        "name": "Value"
      },
      "target": {
        "id": "E7F54D68-511C-504F-92D0-BB50414EFB2E",
        "name": "A"
      }
    },
    {
      "source": {
        "id": "A27406C4-44AF-5054-AE1A-1CA311385FC9",
        "name": "Value"
      },
      "target": {
        "id": "8B06FFB4-62B3-5FA8-9DE1-9951FB65DB7F",
        "name": "A"
      }
    },
    {
      "source": {
        "id": "E7F54D68-511C-504F-92D0-BB50414EFB2E",
        "name": "Value"
      },
      "target": {
        "id": "8B06FFB4-62B3-5FA8-9DE1-9951FB65DB7F",
        "name": "B"
      }
    },
    {
      "source": {
        "id": "8B06FFB4-62B3-5FA8-9DE1-9951FB65DB7F",
        "name": "Value"
      },
      "target": {
        "id": "F225F09B-6C8F-5818-BC57-BF54542CF58E",
        "name": "Radius"
      }
    },
    {
      "source": {
        "id": "2F948F0F-E633-5558-B0F4-2A1682F31179",
        "name": "Image"
      },
      "target": {
        "id": "48743782-ADFC-5D7E-8368-34AA0240DA71",
        "name": "Base"
      }
    },
    {
      "source": {
        "id": "F225F09B-6C8F-5818-BC57-BF54542CF58E",
        "name": "Image"
      },
      "target": {
        "id": "48743782-ADFC-5D7E-8368-34AA0240DA71",
        "name": "Layer"
      }
    },
    {
      "source": {
        "id": "48743782-ADFC-5D7E-8368-34AA0240DA71",
        "name": "Image"
      },
      "target": {
        "id": "C5E1124A-009C-507D-BBB3-F8452368317A",
        "name": "Image"
      }
    }
  ]
}
