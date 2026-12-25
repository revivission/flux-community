{
  "version": 4,
  "patches": [
    {
      "id": "7B4E111F-E45A-426E-974F-000000000020",
      "kind": "Stage",
      "position": [
        0,
        0
      ],
      "numbers": {},
      "colors": {},
      "title": "01  Sunset",
      "scene": {
        "version": 4,
        "patches": [
          {
            "id": "7B4E111F-E45A-426E-974F-000000000001",
            "kind": "Time",
            "position": [
              0,
              0
            ],
            "numbers": {},
            "colors": {}
          },
          {
            "id": "7B4E111F-E45A-426E-974F-000000000002",
            "kind": "Envelope",
            "position": [
              0,
              179
            ],
            "numbers": {
              "Attack": 0.12,
              "Decay": 1.23
            },
            "colors": {}
          },
          {
            "id": "7B4E111F-E45A-426E-974F-000000000003",
            "kind": "Horizon",
            "position": [
              264,
              0
            ],
            "numbers": {
              "Radius": 0.18,
              "Bend": -0.14
            },
            "colors": {
              "Sun": {
                "r": 1,
                "g": 0.13,
                "b": 0.31,
                "a": 1
              },
              "Neon": {
                "r": 0.07,
                "g": 0.69,
                "b": 1,
                "a": 1
              }
            }
          },
          {
            "id": "7B4E111F-E45A-426E-974F-000000000004",
            "kind": "Threshold",
            "position": [
              264,
              335
            ],
            "numbers": {
              "Threshold": 0.74
            },
            "colors": {}
          },
          {
            "id": "7B4E111F-E45A-426E-974F-000000000005",
            "kind": "Render",
            "position": [
              515,
              42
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
              "id": "7B4E111F-E45A-426E-974F-000000000001",
              "name": "Seconds"
            },
            "target": {
              "id": "7B4E111F-E45A-426E-974F-000000000003",
              "name": "Phase"
            }
          },
          {
            "source": {
              "id": "7B4E111F-E45A-426E-974F-000000000002",
              "name": "Value"
            },
            "target": {
              "id": "7B4E111F-E45A-426E-974F-000000000003",
              "name": "Surge"
            }
          },
          {
            "source": {
              "id": "7B4E111F-E45A-426E-974F-000000000002",
              "name": "Value"
            },
            "target": {
              "id": "7B4E111F-E45A-426E-974F-000000000004",
              "name": "Value"
            }
          },
          {
            "source": {
              "id": "7B4E111F-E45A-426E-974F-000000000003",
              "name": "Image"
            },
            "target": {
              "id": "7B4E111F-E45A-426E-974F-000000000005",
              "name": "Image"
            }
          }
        ],
        "ports": [
          {
            "id": "7B4E111F-E45A-426E-974F-000000000006",
            "label": "Boost",
            "direction": "input",
            "signal": "event",
            "socket": {
              "id": "7B4E111F-E45A-426E-974F-000000000002",
              "name": "Trigger"
            }
          },
          {
            "id": "7B4E111F-E45A-426E-974F-000000000007",
            "label": "Sun size",
            "direction": "input",
            "signal": "number",
            "socket": {
              "id": "7B4E111F-E45A-426E-974F-000000000003",
              "name": "Radius"
            }
          },
          {
            "id": "7B4E111F-E45A-426E-974F-000000000008",
            "label": "Steer",
            "direction": "input",
            "signal": "number",
            "socket": {
              "id": "7B4E111F-E45A-426E-974F-000000000003",
              "name": "Bend"
            }
          },
          {
            "id": "7B4E111F-E45A-426E-974F-000000000009",
            "label": "Sunset",
            "direction": "input",
            "signal": "color",
            "socket": {
              "id": "7B4E111F-E45A-426E-974F-000000000003",
              "name": "Sun"
            }
          },
          {
            "id": "7B4E111F-E45A-426E-974F-000000000010",
            "label": "Neon",
            "direction": "input",
            "signal": "color",
            "socket": {
              "id": "7B4E111F-E45A-426E-974F-000000000003",
              "name": "Neon"
            }
          },
          {
            "id": "7B4E111F-E45A-426E-974F-000000000011",
            "label": "Highway",
            "direction": "output",
            "signal": "image",
            "socket": {
              "id": "7B4E111F-E45A-426E-974F-000000000003",
              "name": "Image"
            }
          },
          {
            "id": "7B4E111F-E45A-426E-974F-000000000012",
            "label": "Ignition",
            "direction": "output",
            "signal": "event",
            "socket": {
              "id": "7B4E111F-E45A-426E-974F-000000000004",
              "name": "Pulse"
            }
          }
        ],
        "presets": []
      }
    },
    {
      "id": "7B4E111F-E45A-426E-974F-000000000021",
      "kind": "Stage",
      "position": [
        302,
        60
      ],
      "numbers": {},
      "colors": {},
      "title": "02  Overdrive",
      "scene": {
        "version": 4,
        "patches": [
          {
            "id": "7B4E111F-E45A-426E-974F-000000000013",
            "kind": "Envelope",
            "position": [
              0,
              169
            ],
            "numbers": {
              "Attack": 0.22,
              "Decay": 0.8
            },
            "colors": {}
          },
          {
            "id": "7B4E111F-E45A-426E-974F-000000000014",
            "kind": "Interpolation",
            "position": [
              250,
              102
            ],
            "numbers": {
              "A": 0.13,
              "B": 1.04,
              "Curve": 1
            },
            "colors": {}
          },
          {
            "id": "7B4E111F-E45A-426E-974F-000000000015",
            "kind": "Bloom",
            "position": [
              510,
              52
            ],
            "numbers": {
              "Radius": 18
            },
            "colors": {}
          },
          {
            "id": "7B4E111F-E45A-426E-974F-000000000016",
            "kind": "Render",
            "position": [
              755,
              44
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
              "id": "7B4E111F-E45A-426E-974F-000000000013",
              "name": "Value"
            },
            "target": {
              "id": "7B4E111F-E45A-426E-974F-000000000014",
              "name": "Mix"
            }
          },
          {
            "source": {
              "id": "7B4E111F-E45A-426E-974F-000000000014",
              "name": "Value"
            },
            "target": {
              "id": "7B4E111F-E45A-426E-974F-000000000015",
              "name": "Intensity"
            }
          },
          {
            "source": {
              "id": "7B4E111F-E45A-426E-974F-000000000015",
              "name": "Image"
            },
            "target": {
              "id": "7B4E111F-E45A-426E-974F-000000000016",
              "name": "Image"
            }
          }
        ],
        "ports": [
          {
            "id": "7B4E111F-E45A-426E-974F-000000000017",
            "label": "Highway",
            "direction": "input",
            "signal": "image",
            "socket": {
              "id": "7B4E111F-E45A-426E-974F-000000000015",
              "name": "Image"
            }
          },
          {
            "id": "7B4E111F-E45A-426E-974F-000000000018",
            "label": "Flash",
            "direction": "input",
            "signal": "event",
            "socket": {
              "id": "7B4E111F-E45A-426E-974F-000000000013",
              "name": "Trigger"
            }
          },
          {
            "id": "7B4E111F-E45A-426E-974F-000000000019",
            "label": "Afterlight",
            "direction": "output",
            "signal": "image",
            "socket": {
              "id": "7B4E111F-E45A-426E-974F-000000000015",
              "name": "Image"
            }
          }
        ],
        "presets": []
      }
    },
    {
      "id": "7B4E111F-E45A-426E-974F-000000000022",
      "kind": "Counter",
      "position": [
        620,
        496
      ],
      "numbers": {},
      "colors": {}
    },
    {
      "id": "7B4E111F-E45A-426E-974F-000000000023",
      "kind": "Render",
      "position": [
        620,
        248
      ],
      "numbers": {
        "Glow": 0.21
      },
      "colors": {}
    }
  ],
  "links": [
    {
      "source": {
        "id": "7B4E111F-E45A-426E-974F-000000000020",
        "name": "@7B4E111F-E45A-426E-974F-000000000011"
      },
      "target": {
        "id": "7B4E111F-E45A-426E-974F-000000000021",
        "name": "@7B4E111F-E45A-426E-974F-000000000017"
      }
    },
    {
      "source": {
        "id": "7B4E111F-E45A-426E-974F-000000000020",
        "name": "@7B4E111F-E45A-426E-974F-000000000012"
      },
      "target": {
        "id": "7B4E111F-E45A-426E-974F-000000000021",
        "name": "@7B4E111F-E45A-426E-974F-000000000018"
      }
    },
    {
      "source": {
        "id": "7B4E111F-E45A-426E-974F-000000000020",
        "name": "@7B4E111F-E45A-426E-974F-000000000012"
      },
      "target": {
        "id": "7B4E111F-E45A-426E-974F-000000000022",
        "name": "Trigger"
      }
    },
    {
      "source": {
        "id": "7B4E111F-E45A-426E-974F-000000000021",
        "name": "@7B4E111F-E45A-426E-974F-000000000019"
      },
      "target": {
        "id": "7B4E111F-E45A-426E-974F-000000000023",
        "name": "Image"
      }
    }
  ],
  "ports": [
    {
      "id": "7B4E111F-E45A-426E-974F-000000000024",
      "label": "Boost",
      "direction": "input",
      "signal": "event",
      "socket": {
        "id": "7B4E111F-E45A-426E-974F-000000000020",
        "name": "@7B4E111F-E45A-426E-974F-000000000006"
      }
    },
    {
      "id": "7B4E111F-E45A-426E-974F-000000000025",
      "label": "Sun size",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "7B4E111F-E45A-426E-974F-000000000020",
        "name": "@7B4E111F-E45A-426E-974F-000000000007"
      }
    },
    {
      "id": "7B4E111F-E45A-426E-974F-000000000026",
      "label": "Steer",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "7B4E111F-E45A-426E-974F-000000000020",
        "name": "@7B4E111F-E45A-426E-974F-000000000008"
      }
    },
    {
      "id": "7B4E111F-E45A-426E-974F-000000000027",
      "label": "Glow",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "7B4E111F-E45A-426E-974F-000000000023",
        "name": "Glow"
      }
    },
    {
      "id": "7B4E111F-E45A-426E-974F-000000000028",
      "label": "Sunset",
      "direction": "input",
      "signal": "color",
      "socket": {
        "id": "7B4E111F-E45A-426E-974F-000000000020",
        "name": "@7B4E111F-E45A-426E-974F-000000000009"
      }
    },
    {
      "id": "7B4E111F-E45A-426E-974F-000000000029",
      "label": "Neon",
      "direction": "input",
      "signal": "color",
      "socket": {
        "id": "7B4E111F-E45A-426E-974F-000000000020",
        "name": "@7B4E111F-E45A-426E-974F-000000000010"
      }
    },
    {
      "id": "7B4E111F-E45A-426E-974F-000000000030",
      "label": "Boosts",
      "direction": "output",
      "signal": "number",
      "socket": {
        "id": "7B4E111F-E45A-426E-974F-000000000022",
        "name": "Value"
      }
    },
    {
      "id": "7B4E111F-E45A-426E-974F-000000000031",
      "label": "Afterlight",
      "direction": "output",
      "signal": "image",
      "socket": {
        "id": "7B4E111F-E45A-426E-974F-000000000021",
        "name": "@7B4E111F-E45A-426E-974F-000000000019"
      }
    }
  ],
  "presets": [
    {
      "id": "7B4E111F-E45A-426E-974F-000000000032",
      "name": "Dusk",
      "values": {
        "@7B4E111F-E45A-426E-974F-000000000025": {
          "number": {
            "_0": 0.18
          }
        },
        "@7B4E111F-E45A-426E-974F-000000000026": {
          "number": {
            "_0": -0.14
          }
        },
        "@7B4E111F-E45A-426E-974F-000000000027": {
          "number": {
            "_0": 0.21
          }
        },
        "@7B4E111F-E45A-426E-974F-000000000028": {
          "color": {
            "_0": {
              "r": 1,
              "g": 0.13,
              "b": 0.31,
              "a": 1
            }
          }
        },
        "@7B4E111F-E45A-426E-974F-000000000029": {
          "color": {
            "_0": {
              "r": 0.07,
              "g": 0.69,
              "b": 1,
              "a": 1
            }
          }
        }
      }
    },
    {
      "id": "7B4E111F-E45A-426E-974F-000000000033",
      "name": "Orbit",
      "values": {
        "@7B4E111F-E45A-426E-974F-000000000025": {
          "number": {
            "_0": 0.29
          }
        },
        "@7B4E111F-E45A-426E-974F-000000000026": {
          "number": {
            "_0": 0.66
          }
        },
        "@7B4E111F-E45A-426E-974F-000000000027": {
          "number": {
            "_0": 0.37
          }
        },
        "@7B4E111F-E45A-426E-974F-000000000028": {
          "color": {
            "_0": {
              "r": 0.29,
              "g": 0.085,
              "b": 0.92,
              "a": 1
            }
          }
        },
        "@7B4E111F-E45A-426E-974F-000000000029": {
          "color": {
            "_0": {
              "r": 0.02,
              "g": 0.98,
              "b": 0.64,
              "a": 1
            }
          }
        }
      }
    },
    {
      "id": "7B4E111F-E45A-426E-974F-000000000034",
      "name": "Ember",
      "values": {
        "@7B4E111F-E45A-426E-974F-000000000025": {
          "number": {
            "_0": 0.106
          }
        },
        "@7B4E111F-E45A-426E-974F-000000000026": {
          "number": {
            "_0": -0.78
          }
        },
        "@7B4E111F-E45A-426E-974F-000000000027": {
          "number": {
            "_0": 0.28
          }
        },
        "@7B4E111F-E45A-426E-974F-000000000028": {
          "color": {
            "_0": {
              "r": 1,
              "g": 0.38,
              "b": 0.018,
              "a": 1
            }
          }
        },
        "@7B4E111F-E45A-426E-974F-000000000029": {
          "color": {
            "_0": {
              "r": 1,
              "g": 0.066,
              "b": 0.3,
              "a": 1
            }
          }
        }
      }
    }
  ],
  "fadeSeconds": 2,
  "mappings": [
    {
      "source": {
        "note": {
          "channel": 1,
          "number": 36
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000024"
    },
    {
      "source": {
        "osc": {
          "path": "/flux/boost"
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000024"
    },
    {
      "source": {
        "note": {
          "channel": 1,
          "number": 37
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000032"
    },
    {
      "source": {
        "osc": {
          "path": "/flux/dusk"
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000032"
    },
    {
      "source": {
        "note": {
          "channel": 1,
          "number": 38
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000033"
    },
    {
      "source": {
        "osc": {
          "path": "/flux/orbit"
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000033"
    },
    {
      "source": {
        "note": {
          "channel": 1,
          "number": 39
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000034"
    },
    {
      "source": {
        "osc": {
          "path": "/flux/ember"
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000034"
    },
    {
      "source": {
        "cc": {
          "channel": 1,
          "number": 1
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000025"
    },
    {
      "source": {
        "osc": {
          "path": "/flux/sun"
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000025"
    },
    {
      "source": {
        "band": {
          "_0": "Bass"
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000025",
      "low": 0.11,
      "high": 0.32
    },
    {
      "source": {
        "cc": {
          "channel": 1,
          "number": 2
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000026"
    },
    {
      "source": {
        "osc": {
          "path": "/flux/steer"
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000026"
    },
    {
      "source": {
        "band": {
          "_0": "Mid"
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000026",
      "low": -0.47,
      "high": 0.65
    },
    {
      "source": {
        "cc": {
          "channel": 1,
          "number": 3
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000027"
    },
    {
      "source": {
        "osc": {
          "path": "/flux/glow"
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000027"
    },
    {
      "source": {
        "band": {
          "_0": "High"
        }
      },
      "target": "7B4E111F-E45A-426E-974F-000000000027",
      "low": 0.13,
      "high": 0.84
    }
  ]
}
