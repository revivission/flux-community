{
  "version": 5,
  "patches": [
    {
      "id": "A24EA17A-518B-448C-A35D-000000000001",
      "kind": "Scene Input",
      "position": [
        0,
        0
      ],
      "numbers": {},
      "colors": {}
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000002",
      "kind": "Beat Phase",
      "position": [
        0,
        240
      ],
      "numbers": {
        "Beats": 8
      },
      "colors": {}
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000003",
      "kind": "Beat Divider",
      "position": [
        0,
        410
      ],
      "numbers": {
        "Beats": 16
      },
      "colors": {}
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000004",
      "kind": "Multiply",
      "position": [
        240,
        240
      ],
      "numbers": {
        "B": 360
      },
      "colors": {}
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000005",
      "kind": "Transform",
      "position": [
        240,
        0
      ],
      "numbers": {
        "X": 0.136,
        "Y": -0.069,
        "Angle": -33,
        "Scale": 1.56
      },
      "colors": {}
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000006",
      "kind": "Envelope",
      "position": [
        240,
        450
      ],
      "numbers": {
        "Attack": 0.05,
        "Decay": 1.2
      },
      "colors": {}
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000007",
      "kind": "Add",
      "position": [
        475,
        470
      ],
      "numbers": {},
      "colors": {}
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000008",
      "kind": "Wave",
      "position": [
        475,
        225
      ],
      "numbers": {
        "Height": 0.28,
        "Cycles": 3
      },
      "colors": {
        "Color": {
          "r": 0.25,
          "g": 0.94,
          "b": 1,
          "a": 1
        }
      }
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000009",
      "kind": "Blend",
      "position": [
        705,
        0
      ],
      "numbers": {
        "Mode": 2,
        "Opacity": 0.33
      },
      "colors": {}
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000010",
      "kind": "Kaleidoscope",
      "position": [
        945,
        0
      ],
      "numbers": {
        "Slices": 8
      },
      "colors": {}
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000011",
      "kind": "Render",
      "position": [
        1185,
        0
      ],
      "numbers": {},
      "colors": {}
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000012",
      "kind": "Sequencer",
      "position": [
        0,
        580
      ],
      "numbers": {
        "Beats": 2
      },
      "colors": {}
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000013",
      "kind": "Multiply",
      "position": [
        240,
        660
      ],
      "numbers": {
        "B": 0.11
      },
      "colors": {}
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000014",
      "kind": "Add",
      "position": [
        475,
        640
      ],
      "numbers": {},
      "colors": {}
    }
  ],
  "links": [
    {
      "source": {
        "id": "A24EA17A-518B-448C-A35D-000000000001",
        "name": "Image"
      },
      "target": {
        "id": "A24EA17A-518B-448C-A35D-000000000005",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "A24EA17A-518B-448C-A35D-000000000002",
        "name": "Value"
      },
      "target": {
        "id": "A24EA17A-518B-448C-A35D-000000000004",
        "name": "A"
      }
    },
    {
      "source": {
        "id": "A24EA17A-518B-448C-A35D-000000000004",
        "name": "Value"
      },
      "target": {
        "id": "A24EA17A-518B-448C-A35D-000000000010",
        "name": "Angle"
      }
    },
    {
      "source": {
        "id": "A24EA17A-518B-448C-A35D-000000000001",
        "name": "Trigger"
      },
      "target": {
        "id": "A24EA17A-518B-448C-A35D-000000000006",
        "name": "Trigger"
      }
    },
    {
      "source": {
        "id": "A24EA17A-518B-448C-A35D-000000000001",
        "name": "Drive"
      },
      "target": {
        "id": "A24EA17A-518B-448C-A35D-000000000007",
        "name": "A"
      }
    },
    {
      "source": {
        "id": "A24EA17A-518B-448C-A35D-000000000006",
        "name": "Value"
      },
      "target": {
        "id": "A24EA17A-518B-448C-A35D-000000000007",
        "name": "B"
      }
    },
    {
      "source": {
        "id": "A24EA17A-518B-448C-A35D-000000000002",
        "name": "Value"
      },
      "target": {
        "id": "A24EA17A-518B-448C-A35D-000000000008",
        "name": "Phase"
      }
    },
    {
      "source": {
        "id": "A24EA17A-518B-448C-A35D-000000000005",
        "name": "Image"
      },
      "target": {
        "id": "A24EA17A-518B-448C-A35D-000000000009",
        "name": "Base"
      }
    },
    {
      "source": {
        "id": "A24EA17A-518B-448C-A35D-000000000008",
        "name": "Image"
      },
      "target": {
        "id": "A24EA17A-518B-448C-A35D-000000000009",
        "name": "Layer"
      }
    },
    {
      "source": {
        "id": "A24EA17A-518B-448C-A35D-000000000009",
        "name": "Image"
      },
      "target": {
        "id": "A24EA17A-518B-448C-A35D-000000000010",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "A24EA17A-518B-448C-A35D-000000000010",
        "name": "Image"
      },
      "target": {
        "id": "A24EA17A-518B-448C-A35D-000000000011",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "A24EA17A-518B-448C-A35D-000000000012",
        "name": "Value"
      },
      "target": {
        "id": "A24EA17A-518B-448C-A35D-000000000013",
        "name": "A"
      }
    },
    {
      "source": {
        "id": "A24EA17A-518B-448C-A35D-000000000007",
        "name": "Value"
      },
      "target": {
        "id": "A24EA17A-518B-448C-A35D-000000000014",
        "name": "A"
      }
    },
    {
      "source": {
        "id": "A24EA17A-518B-448C-A35D-000000000013",
        "name": "Value"
      },
      "target": {
        "id": "A24EA17A-518B-448C-A35D-000000000014",
        "name": "B"
      }
    },
    {
      "source": {
        "id": "A24EA17A-518B-448C-A35D-000000000014",
        "name": "Value"
      },
      "target": {
        "id": "A24EA17A-518B-448C-A35D-000000000011",
        "name": "Glow"
      }
    }
  ],
  "ports": [
    {
      "id": "A24EA17A-518B-448C-A35D-000000000021",
      "label": "Facets",
      "signal": "number",
      "direction": "input",
      "socket": {
        "id": "A24EA17A-518B-448C-A35D-000000000010",
        "name": "Slices"
      }
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000022",
      "label": "Ribbons",
      "signal": "number",
      "direction": "input",
      "socket": {
        "id": "A24EA17A-518B-448C-A35D-000000000009",
        "name": "Opacity"
      }
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000023",
      "label": "Spread",
      "signal": "number",
      "direction": "input",
      "socket": {
        "id": "A24EA17A-518B-448C-A35D-000000000005",
        "name": "X"
      }
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000024",
      "label": "Ink",
      "signal": "color",
      "direction": "input",
      "socket": {
        "id": "A24EA17A-518B-448C-A35D-000000000008",
        "name": "Color"
      }
    },
    {
      "id": "A24EA17A-518B-448C-A35D-000000000025",
      "label": "Cycle",
      "signal": "event",
      "direction": "output",
      "socket": {
        "id": "A24EA17A-518B-448C-A35D-000000000003",
        "name": "Pulse"
      }
    }
  ],
  "presets": [
    {
      "name": "Ice",
      "id": "A24EA17A-518B-448C-A35D-000000000031",
      "values": {
        "@A24EA17A-518B-448C-A35D-000000000021": {
          "number": {
            "_0": 8
          }
        },
        "@A24EA17A-518B-448C-A35D-000000000022": {
          "number": {
            "_0": 0.33
          }
        },
        "@A24EA17A-518B-448C-A35D-000000000023": {
          "number": {
            "_0": 0.136
          }
        },
        "@A24EA17A-518B-448C-A35D-000000000024": {
          "color": {
            "_0": {
              "r": 0.25,
              "g": 0.94,
              "b": 1,
              "a": 1
            }
          }
        }
      }
    },
    {
      "name": "Opal",
      "id": "A24EA17A-518B-448C-A35D-000000000032",
      "values": {
        "@A24EA17A-518B-448C-A35D-000000000021": {
          "number": {
            "_0": 5
          }
        },
        "@A24EA17A-518B-448C-A35D-000000000022": {
          "number": {
            "_0": 0.88
          }
        },
        "@A24EA17A-518B-448C-A35D-000000000023": {
          "number": {
            "_0": 0.31
          }
        },
        "@A24EA17A-518B-448C-A35D-000000000024": {
          "color": {
            "_0": {
              "r": 1,
              "g": 0.44,
              "b": 0.65,
              "a": 1
            }
          }
        }
      }
    },
    {
      "name": "Gold",
      "id": "A24EA17A-518B-448C-A35D-000000000033",
      "values": {
        "@A24EA17A-518B-448C-A35D-000000000021": {
          "number": {
            "_0": 12
          }
        },
        "@A24EA17A-518B-448C-A35D-000000000022": {
          "number": {
            "_0": 0.42
          }
        },
        "@A24EA17A-518B-448C-A35D-000000000023": {
          "number": {
            "_0": 0.14
          }
        },
        "@A24EA17A-518B-448C-A35D-000000000024": {
          "color": {
            "_0": {
              "r": 1,
              "g": 0.72,
              "b": 0.22,
              "a": 1
            }
          }
        }
      }
    }
  ],
  "fadeSeconds": 1.5,
  "mappings": []
}
