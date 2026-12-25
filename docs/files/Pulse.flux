{
  "version": 2,
  "patches": [
    {
      "id": "101F788A-9E34-54D9-924A-14A1546F1FA4",
      "kind": "Time",
      "position": [
        0,
        10
      ],
      "numbers": {},
      "colors": {}
    },
    {
      "id": "34A2AF19-3B7D-5FD0-B57E-F5C46424D425",
      "kind": "Microphone",
      "position": [
        0,
        160
      ],
      "numbers": {
        "Gain": 7
      },
      "colors": {}
    },
    {
      "id": "D3F17C8B-4F74-55BA-8FEA-CF244E77CE08",
      "kind": "Smooth",
      "position": [
        245,
        165
      ],
      "numbers": {
        "Seconds": 0.085
      },
      "colors": {}
    },
    {
      "id": "42B48C19-F218-5269-8CFD-E04DFF72C288",
      "kind": "Add",
      "position": [
        500,
        150
      ],
      "numbers": {
        "B": 0.1
      },
      "colors": {}
    },
    {
      "id": "56CD23DC-B531-5CFA-884C-2790D19509E9",
      "kind": "Wave",
      "position": [
        745,
        35
      ],
      "numbers": {
        "Cycles": 3
      },
      "colors": {
        "Color": {
          "r": 0.5294117647058824,
          "g": 1.0,
          "b": 0.8705882352941177,
          "a": 1
        }
      }
    },
    {
      "id": "21A5D99E-9B55-5DFB-A1F3-A98E7145F5EB",
      "kind": "Grid",
      "position": [
        745,
        315
      ],
      "numbers": {
        "Rows": 12,
        "Width": 0.019
      },
      "colors": {
        "Color": {
          "r": 0.06274509803921569,
          "g": 0.11372549019607843,
          "b": 0.21176470588235294,
          "a": 1
        }
      }
    },
    {
      "id": "C5E758A0-EBCD-5F7A-8C4F-C0D9DD4CAE56",
      "kind": "Blend",
      "position": [
        1000,
        180
      ],
      "numbers": {
        "Mode": 2
      },
      "colors": {}
    },
    {
      "id": "A5AEADA2-5F44-534C-AD81-7EAF15BB3847",
      "kind": "Render",
      "position": [
        1250,
        235
      ],
      "numbers": {
        "Glow": 0.78
      },
      "colors": {}
    }
  ],
  "links": [
    {
      "source": {
        "id": "101F788A-9E34-54D9-924A-14A1546F1FA4",
        "name": "Seconds"
      },
      "target": {
        "id": "56CD23DC-B531-5CFA-884C-2790D19509E9",
        "name": "Phase"
      }
    },
    {
      "source": {
        "id": "34A2AF19-3B7D-5FD0-B57E-F5C46424D425",
        "name": "Level"
      },
      "target": {
        "id": "D3F17C8B-4F74-55BA-8FEA-CF244E77CE08",
        "name": "Value"
      }
    },
    {
      "source": {
        "id": "D3F17C8B-4F74-55BA-8FEA-CF244E77CE08",
        "name": "Value"
      },
      "target": {
        "id": "42B48C19-F218-5269-8CFD-E04DFF72C288",
        "name": "A"
      }
    },
    {
      "source": {
        "id": "42B48C19-F218-5269-8CFD-E04DFF72C288",
        "name": "Value"
      },
      "target": {
        "id": "56CD23DC-B531-5CFA-884C-2790D19509E9",
        "name": "Height"
      }
    },
    {
      "source": {
        "id": "56CD23DC-B531-5CFA-884C-2790D19509E9",
        "name": "Image"
      },
      "target": {
        "id": "C5E758A0-EBCD-5F7A-8C4F-C0D9DD4CAE56",
        "name": "Base"
      }
    },
    {
      "source": {
        "id": "21A5D99E-9B55-5DFB-A1F3-A98E7145F5EB",
        "name": "Image"
      },
      "target": {
        "id": "C5E758A0-EBCD-5F7A-8C4F-C0D9DD4CAE56",
        "name": "Layer"
      }
    },
    {
      "source": {
        "id": "C5E758A0-EBCD-5F7A-8C4F-C0D9DD4CAE56",
        "name": "Image"
      },
      "target": {
        "id": "A5AEADA2-5F44-534C-AD81-7EAF15BB3847",
        "name": "Image"
      }
    }
  ]
}
