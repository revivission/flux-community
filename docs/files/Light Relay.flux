{
  "version": 3,
  "patches": [
    {
      "id": "13D4E724-E45A-426E-974F-000000000046",
      "kind": "Stage",
      "position": [
        0,
        0
      ],
      "numbers": {},
      "colors": {},
      "title": "01  Emitter",
      "scene": {
        "version": 3,
        "patches": [
          {
            "id": "13D4E724-E45A-426E-974F-000000000001",
            "kind": "Time",
            "position": [
              0,
              0
            ],
            "numbers": {},
            "colors": {}
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000002",
            "kind": "Envelope",
            "position": [
              0,
              170
            ],
            "numbers": {
              "Attack": 0.52,
              "Decay": 1.6
            },
            "colors": {}
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000003",
            "kind": "Interpolation",
            "position": [
              246,
              173
            ],
            "numbers": {
              "A": 0.41,
              "B": 0.96,
              "Curve": 1
            },
            "colors": {}
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000004",
            "kind": "Threshold",
            "position": [
              246,
              430
            ],
            "numbers": {
              "Threshold": 0.64
            },
            "colors": {}
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000005",
            "kind": "Wave",
            "position": [
              496,
              215
            ],
            "numbers": {
              "Cycles": 2.6
            },
            "colors": {}
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000006",
            "kind": "Gradient",
            "position": [
              496,
              -35
            ],
            "numbers": {
              "Style": 1
            },
            "colors": {
              "Start": {
                "r": 0.5,
                "g": 0.035,
                "b": 0.96,
                "a": 1
              },
              "End": {
                "r": 0.025,
                "g": 0.91,
                "b": 0.97,
                "a": 1
              }
            }
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000007",
            "kind": "Blend",
            "position": [
              742,
              215
            ],
            "numbers": {
              "Mode": 3
            },
            "colors": {}
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000008",
            "kind": "Blend",
            "position": [
              984,
              215
            ],
            "numbers": {
              "Mode": 3
            },
            "colors": {}
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000009",
            "kind": "Blend",
            "position": [
              1230,
              92
            ],
            "numbers": {
              "Mode": 3
            },
            "colors": {}
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000010",
            "kind": "Render",
            "position": [
              1476,
              113
            ],
            "numbers": {
              "Glow": 0
            },
            "colors": {}
          }
        ],
        "links": [
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000005",
              "name": "Image"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000007",
              "name": "Base"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000005",
              "name": "Image"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000007",
              "name": "Layer"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000007",
              "name": "Image"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000008",
              "name": "Base"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000007",
              "name": "Image"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000008",
              "name": "Layer"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000001",
              "name": "Seconds"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000005",
              "name": "Phase"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000002",
              "name": "Value"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000003",
              "name": "Mix"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000002",
              "name": "Value"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000004",
              "name": "Value"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000003",
              "name": "Value"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000005",
              "name": "Height"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000006",
              "name": "Image"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000009",
              "name": "Base"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000008",
              "name": "Image"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000009",
              "name": "Layer"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000009",
              "name": "Image"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000010",
              "name": "Image"
            }
          }
        ],
        "ports": [
          {
            "id": "13D4E724-E45A-426E-974F-000000000011",
            "label": "Spark",
            "direction": "input",
            "signal": "event",
            "socket": {
              "id": "13D4E724-E45A-426E-974F-000000000002",
              "name": "Trigger"
            }
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000012",
            "label": "Threads",
            "direction": "input",
            "signal": "number",
            "socket": {
              "id": "13D4E724-E45A-426E-974F-000000000005",
              "name": "Cycles"
            }
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000013",
            "label": "Ink",
            "direction": "input",
            "signal": "color",
            "socket": {
              "id": "13D4E724-E45A-426E-974F-000000000006",
              "name": "End"
            }
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000014",
            "label": "Ribbon",
            "direction": "output",
            "signal": "image",
            "socket": {
              "id": "13D4E724-E45A-426E-974F-000000000009",
              "name": "Image"
            }
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000015",
            "label": "Crest",
            "direction": "output",
            "signal": "event",
            "socket": {
              "id": "13D4E724-E45A-426E-974F-000000000004",
              "name": "Pulse"
            }
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000016",
            "label": "Energy",
            "direction": "output",
            "signal": "number",
            "socket": {
              "id": "13D4E724-E45A-426E-974F-000000000002",
              "name": "Value"
            }
          }
        ],
        "presets": []
      }
    },
    {
      "id": "13D4E724-E45A-426E-974F-000000000047",
      "kind": "Stage",
      "position": [
        275,
        0
      ],
      "numbers": {},
      "colors": {},
      "title": "02  Prism",
      "scene": {
        "version": 3,
        "patches": [
          {
            "id": "13D4E724-E45A-426E-974F-000000000026",
            "kind": "Envelope",
            "position": [
              0,
              166
            ],
            "numbers": {
              "Attack": 0.63,
              "Decay": 1.9
            },
            "colors": {}
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000027",
            "kind": "Multiply",
            "position": [
              238,
              100
            ],
            "numbers": {
              "B": 68
            },
            "colors": {}
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000028",
            "kind": "Threshold",
            "position": [
              238,
              326
            ],
            "numbers": {
              "Threshold": 0.79
            },
            "colors": {}
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000029",
            "kind": "Stage",
            "position": [
              492,
              0
            ],
            "numbers": {},
            "colors": {},
            "title": "Lens",
            "scene": {
              "version": 3,
              "patches": [
                {
                  "id": "13D4E724-E45A-426E-974F-000000000017",
                  "kind": "LFO",
                  "position": [
                    0,
                    0
                  ],
                  "numbers": {
                    "Frequency": 0.028,
                    "Offset": 0,
                    "Amplitude": 1
                  },
                  "colors": {}
                },
                {
                  "id": "13D4E724-E45A-426E-974F-000000000018",
                  "kind": "Range",
                  "position": [
                    246,
                    0
                  ],
                  "numbers": {
                    "From min": -1,
                    "To min": -51,
                    "To max": 51
                  },
                  "colors": {}
                },
                {
                  "id": "13D4E724-E45A-426E-974F-000000000019",
                  "kind": "Add",
                  "position": [
                    490,
                    88
                  ],
                  "numbers": {},
                  "colors": {}
                },
                {
                  "id": "13D4E724-E45A-426E-974F-000000000020",
                  "kind": "Kaleidoscope",
                  "position": [
                    741,
                    68
                  ],
                  "numbers": {
                    "Slices": 7
                  },
                  "colors": {}
                },
                {
                  "id": "13D4E724-E45A-426E-974F-000000000021",
                  "kind": "Render",
                  "position": [
                    991,
                    68
                  ],
                  "numbers": {
                    "Glow": 0
                  },
                  "colors": {}
                }
              ],
              "links": [
                {
                  "source": {
                    "id": "13D4E724-E45A-426E-974F-000000000017",
                    "name": "Value"
                  },
                  "target": {
                    "id": "13D4E724-E45A-426E-974F-000000000018",
                    "name": "Value"
                  }
                },
                {
                  "source": {
                    "id": "13D4E724-E45A-426E-974F-000000000018",
                    "name": "Value"
                  },
                  "target": {
                    "id": "13D4E724-E45A-426E-974F-000000000019",
                    "name": "A"
                  }
                },
                {
                  "source": {
                    "id": "13D4E724-E45A-426E-974F-000000000019",
                    "name": "Value"
                  },
                  "target": {
                    "id": "13D4E724-E45A-426E-974F-000000000020",
                    "name": "Angle"
                  }
                },
                {
                  "source": {
                    "id": "13D4E724-E45A-426E-974F-000000000020",
                    "name": "Image"
                  },
                  "target": {
                    "id": "13D4E724-E45A-426E-974F-000000000021",
                    "name": "Image"
                  }
                }
              ],
              "ports": [
                {
                  "id": "13D4E724-E45A-426E-974F-000000000022",
                  "label": "Source",
                  "direction": "input",
                  "signal": "image",
                  "socket": {
                    "id": "13D4E724-E45A-426E-974F-000000000020",
                    "name": "Image"
                  }
                },
                {
                  "id": "13D4E724-E45A-426E-974F-000000000023",
                  "label": "Facets",
                  "direction": "input",
                  "signal": "number",
                  "socket": {
                    "id": "13D4E724-E45A-426E-974F-000000000020",
                    "name": "Slices"
                  }
                },
                {
                  "id": "13D4E724-E45A-426E-974F-000000000024",
                  "label": "Twist",
                  "direction": "input",
                  "signal": "number",
                  "socket": {
                    "id": "13D4E724-E45A-426E-974F-000000000019",
                    "name": "B"
                  }
                },
                {
                  "id": "13D4E724-E45A-426E-974F-000000000025",
                  "label": "Petals",
                  "direction": "output",
                  "signal": "image",
                  "socket": {
                    "id": "13D4E724-E45A-426E-974F-000000000020",
                    "name": "Image"
                  }
                }
              ],
              "presets": []
            }
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000030",
            "kind": "Render",
            "position": [
              764,
              274
            ],
            "numbers": {
              "Glow": 0
            },
            "colors": {}
          }
        ],
        "links": [
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000026",
              "name": "Value"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000027",
              "name": "A"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000026",
              "name": "Value"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000028",
              "name": "Value"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000027",
              "name": "Value"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000029",
              "name": "@13D4E724-E45A-426E-974F-000000000024"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000029",
              "name": "@13D4E724-E45A-426E-974F-000000000025"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000030",
              "name": "Image"
            }
          }
        ],
        "ports": [
          {
            "id": "13D4E724-E45A-426E-974F-000000000031",
            "label": "Ribbon",
            "direction": "input",
            "signal": "image",
            "socket": {
              "id": "13D4E724-E45A-426E-974F-000000000029",
              "name": "@13D4E724-E45A-426E-974F-000000000022"
            }
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000032",
            "label": "Spin",
            "direction": "input",
            "signal": "event",
            "socket": {
              "id": "13D4E724-E45A-426E-974F-000000000026",
              "name": "Trigger"
            }
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000033",
            "label": "Facets",
            "direction": "input",
            "signal": "number",
            "socket": {
              "id": "13D4E724-E45A-426E-974F-000000000029",
              "name": "@13D4E724-E45A-426E-974F-000000000023"
            }
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000034",
            "label": "Petals",
            "direction": "output",
            "signal": "image",
            "socket": {
              "id": "13D4E724-E45A-426E-974F-000000000029",
              "name": "@13D4E724-E45A-426E-974F-000000000025"
            }
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000035",
            "label": "Relay",
            "direction": "output",
            "signal": "event",
            "socket": {
              "id": "13D4E724-E45A-426E-974F-000000000028",
              "name": "Pulse"
            }
          }
        ],
        "presets": []
      }
    },
    {
      "id": "13D4E724-E45A-426E-974F-000000000048",
      "kind": "Stage",
      "position": [
        550,
        0
      ],
      "numbers": {},
      "colors": {},
      "title": "03  Afterimage",
      "scene": {
        "version": 3,
        "patches": [
          {
            "id": "13D4E724-E45A-426E-974F-000000000036",
            "kind": "Envelope",
            "position": [
              0,
              248
            ],
            "numbers": {
              "Attack": 0.93,
              "Decay": 0.65
            },
            "colors": {}
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000037",
            "kind": "Burst",
            "position": [
              250,
              240
            ],
            "numbers": {
              "Radius": 0.64
            },
            "colors": {
              "Color": {
                "r": 1,
                "g": 0.73,
                "b": 0.42,
                "a": 1
              }
            }
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000038",
            "kind": "Feedback",
            "position": [
              250,
              0
            ],
            "numbers": {
              "Scale": 1.006,
              "Turn": 1.3,
              "Keep": 0.73
            },
            "colors": {}
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000039",
            "kind": "Blend",
            "position": [
              504,
              143
            ],
            "numbers": {
              "Mode": 1
            },
            "colors": {}
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000040",
            "kind": "Bloom",
            "position": [
              748,
              146
            ],
            "numbers": {
              "Radius": 24,
              "Intensity": 0.29
            },
            "colors": {}
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000041",
            "kind": "Render",
            "position": [
              1001,
              144
            ],
            "numbers": {
              "Glow": 0
            },
            "colors": {}
          }
        ],
        "links": [
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000036",
              "name": "Value"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000037",
              "name": "Progress"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000038",
              "name": "Image"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000039",
              "name": "Base"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000037",
              "name": "Image"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000039",
              "name": "Layer"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000039",
              "name": "Image"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000040",
              "name": "Image"
            }
          },
          {
            "source": {
              "id": "13D4E724-E45A-426E-974F-000000000040",
              "name": "Image"
            },
            "target": {
              "id": "13D4E724-E45A-426E-974F-000000000041",
              "name": "Image"
            }
          }
        ],
        "ports": [
          {
            "id": "13D4E724-E45A-426E-974F-000000000042",
            "label": "Petals",
            "direction": "input",
            "signal": "image",
            "socket": {
              "id": "13D4E724-E45A-426E-974F-000000000038",
              "name": "Image"
            }
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000043",
            "label": "Flare",
            "direction": "input",
            "signal": "event",
            "socket": {
              "id": "13D4E724-E45A-426E-974F-000000000036",
              "name": "Trigger"
            }
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000044",
            "label": "Trail",
            "direction": "input",
            "signal": "number",
            "socket": {
              "id": "13D4E724-E45A-426E-974F-000000000038",
              "name": "Keep"
            }
          },
          {
            "id": "13D4E724-E45A-426E-974F-000000000045",
            "label": "Radiance",
            "direction": "output",
            "signal": "image",
            "socket": {
              "id": "13D4E724-E45A-426E-974F-000000000040",
              "name": "Image"
            }
          }
        ],
        "presets": []
      }
    },
    {
      "id": "13D4E724-E45A-426E-974F-000000000049",
      "kind": "Render",
      "position": [
        825,
        334
      ],
      "numbers": {
        "Glow": 0.12
      },
      "colors": {}
    }
  ],
  "links": [
    {
      "source": {
        "id": "13D4E724-E45A-426E-974F-000000000046",
        "name": "@13D4E724-E45A-426E-974F-000000000014"
      },
      "target": {
        "id": "13D4E724-E45A-426E-974F-000000000047",
        "name": "@13D4E724-E45A-426E-974F-000000000031"
      }
    },
    {
      "source": {
        "id": "13D4E724-E45A-426E-974F-000000000046",
        "name": "@13D4E724-E45A-426E-974F-000000000015"
      },
      "target": {
        "id": "13D4E724-E45A-426E-974F-000000000047",
        "name": "@13D4E724-E45A-426E-974F-000000000032"
      }
    },
    {
      "source": {
        "id": "13D4E724-E45A-426E-974F-000000000047",
        "name": "@13D4E724-E45A-426E-974F-000000000034"
      },
      "target": {
        "id": "13D4E724-E45A-426E-974F-000000000048",
        "name": "@13D4E724-E45A-426E-974F-000000000042"
      }
    },
    {
      "source": {
        "id": "13D4E724-E45A-426E-974F-000000000047",
        "name": "@13D4E724-E45A-426E-974F-000000000035"
      },
      "target": {
        "id": "13D4E724-E45A-426E-974F-000000000048",
        "name": "@13D4E724-E45A-426E-974F-000000000043"
      }
    },
    {
      "source": {
        "id": "13D4E724-E45A-426E-974F-000000000048",
        "name": "@13D4E724-E45A-426E-974F-000000000045"
      },
      "target": {
        "id": "13D4E724-E45A-426E-974F-000000000049",
        "name": "Image"
      }
    }
  ],
  "ports": [
    {
      "id": "13D4E724-E45A-426E-974F-000000000050",
      "label": "Spark",
      "direction": "input",
      "signal": "event",
      "socket": {
        "id": "13D4E724-E45A-426E-974F-000000000046",
        "name": "@13D4E724-E45A-426E-974F-000000000011"
      }
    },
    {
      "id": "13D4E724-E45A-426E-974F-000000000051",
      "label": "Threads",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "13D4E724-E45A-426E-974F-000000000046",
        "name": "@13D4E724-E45A-426E-974F-000000000012"
      }
    },
    {
      "id": "13D4E724-E45A-426E-974F-000000000052",
      "label": "Ink",
      "direction": "input",
      "signal": "color",
      "socket": {
        "id": "13D4E724-E45A-426E-974F-000000000046",
        "name": "@13D4E724-E45A-426E-974F-000000000013"
      }
    },
    {
      "id": "13D4E724-E45A-426E-974F-000000000053",
      "label": "Facets",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "13D4E724-E45A-426E-974F-000000000047",
        "name": "@13D4E724-E45A-426E-974F-000000000033"
      }
    },
    {
      "id": "13D4E724-E45A-426E-974F-000000000054",
      "label": "Trail",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "13D4E724-E45A-426E-974F-000000000048",
        "name": "@13D4E724-E45A-426E-974F-000000000044"
      }
    },
    {
      "id": "13D4E724-E45A-426E-974F-000000000055",
      "label": "Energy",
      "direction": "output",
      "signal": "number",
      "socket": {
        "id": "13D4E724-E45A-426E-974F-000000000046",
        "name": "@13D4E724-E45A-426E-974F-000000000016"
      }
    },
    {
      "id": "13D4E724-E45A-426E-974F-000000000056",
      "label": "Relay",
      "direction": "output",
      "signal": "event",
      "socket": {
        "id": "13D4E724-E45A-426E-974F-000000000047",
        "name": "@13D4E724-E45A-426E-974F-000000000035"
      }
    },
    {
      "id": "13D4E724-E45A-426E-974F-000000000057",
      "label": "Radiance",
      "direction": "output",
      "signal": "image",
      "socket": {
        "id": "13D4E724-E45A-426E-974F-000000000048",
        "name": "@13D4E724-E45A-426E-974F-000000000045"
      }
    }
  ],
  "presets": [
    {
      "id": "13D4E724-E45A-426E-974F-000000000058",
      "name": "Lagoon",
      "values": {
        "@13D4E724-E45A-426E-974F-000000000051": {
          "number": {
            "_0": 2.6
          }
        },
        "@13D4E724-E45A-426E-974F-000000000052": {
          "color": {
            "_0": {
              "r": 0.025,
              "g": 0.91,
              "b": 0.97,
              "a": 1
            }
          }
        },
        "@13D4E724-E45A-426E-974F-000000000053": {
          "number": {
            "_0": 7
          }
        },
        "@13D4E724-E45A-426E-974F-000000000054": {
          "number": {
            "_0": 0.73
          }
        }
      }
    },
    {
      "id": "13D4E724-E45A-426E-974F-000000000059",
      "name": "Solar",
      "values": {
        "@13D4E724-E45A-426E-974F-000000000051": {
          "number": {
            "_0": 2.1
          }
        },
        "@13D4E724-E45A-426E-974F-000000000052": {
          "color": {
            "_0": {
              "r": 1,
              "g": 0.32,
              "b": 0.03,
              "a": 1
            }
          }
        },
        "@13D4E724-E45A-426E-974F-000000000053": {
          "number": {
            "_0": 11
          }
        },
        "@13D4E724-E45A-426E-974F-000000000054": {
          "number": {
            "_0": 0.76
          }
        }
      }
    },
    {
      "id": "13D4E724-E45A-426E-974F-000000000060",
      "name": "Orchid",
      "values": {
        "@13D4E724-E45A-426E-974F-000000000051": {
          "number": {
            "_0": 5.2
          }
        },
        "@13D4E724-E45A-426E-974F-000000000052": {
          "color": {
            "_0": {
              "r": 0.88,
              "g": 0.07,
              "b": 0.58,
              "a": 1
            }
          }
        },
        "@13D4E724-E45A-426E-974F-000000000053": {
          "number": {
            "_0": 4
          }
        },
        "@13D4E724-E45A-426E-974F-000000000054": {
          "number": {
            "_0": 0.79
          }
        }
      }
    }
  ]
}
