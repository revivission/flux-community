{
  "patches": [
    {
      "id": "39CF7E50-7D00-57B3-815A-ED2992883AD8",
      "kind": "Noise",
      "position": [
        12,
        40
      ],
      "numbers": {
        "Scale": 19
      },
      "colors": {
        "Start": {
          "r": 0.09019607843137255,
          "g": 0.0196078431372549,
          "b": 0.21176470588235294,
          "a": 1.0
        },
        "End": {
          "r": 0.996078431372549,
          "g": 0.6901960784313725,
          "b": 0.16470588235294117,
          "a": 1.0
        }
      }
    },
    {
      "id": "BE36C2A1-1473-5033-A017-8CDE9DC0C9D0",
      "kind": "Mesh Studio",
      "position": [
        312,
        12
      ],
      "numbers": {
        "Mesh": 0,
        "Spin": 0,
        "Pitch": 32,
        "Distance": 3.8,
        "Lens": 42,
        "Warp": 0.2,
        "Roughness": 0.39,
        "Metal": 0.6
      },
      "colors": {
        "Tint": {
          "r": 0.9568627450980393,
          "g": 0.4117647058823529,
          "b": 0.1450980392156863,
          "a": 1.0
        }
      }
    },
    {
      "id": "2B43C3B1-2627-5303-B4FF-4D577EF57CA9",
      "kind": "Mesh Focus",
      "position": [
        620,
        63
      ],
      "numbers": {
        "Focus": 3.1,
        "Range": 0.19,
        "Radius": 14
      },
      "colors": {}
    },
    {
      "id": "005D3337-5246-59E9-8D6E-C913B099DBEA",
      "kind": "Render",
      "position": [
        913,
        140
      ],
      "numbers": {
        "Glow": 0
      },
      "colors": {
        "Backdrop": {
          "r": 0.043137254901960784,
          "g": 0.0392156862745098,
          "b": 0.12156862745098039,
          "a": 1.0
        }
      }
    }
  ],
  "links": [
    {
      "source": {
        "id": "39CF7E50-7D00-57B3-815A-ED2992883AD8",
        "name": "Image"
      },
      "target": {
        "id": "BE36C2A1-1473-5033-A017-8CDE9DC0C9D0",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "BE36C2A1-1473-5033-A017-8CDE9DC0C9D0",
        "name": "Image"
      },
      "target": {
        "id": "2B43C3B1-2627-5303-B4FF-4D577EF57CA9",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "BE36C2A1-1473-5033-A017-8CDE9DC0C9D0",
        "name": "Depth"
      },
      "target": {
        "id": "2B43C3B1-2627-5303-B4FF-4D577EF57CA9",
        "name": "Depth"
      }
    },
    {
      "source": {
        "id": "2B43C3B1-2627-5303-B4FF-4D577EF57CA9",
        "name": "Image"
      },
      "target": {
        "id": "005D3337-5246-59E9-8D6E-C913B099DBEA",
        "name": "Image"
      }
    }
  ],
  "ports": [
    {
      "id": "DB98A93A-56E5-5FA3-800F-5F565D71B54E",
      "signal": "number",
      "direction": "input",
      "label": "Focus",
      "socket": {
        "id": "2B43C3B1-2627-5303-B4FF-4D577EF57CA9",
        "name": "Focus"
      }
    },
    {
      "id": "58D9A3DC-0858-5114-A6B8-3DC894CC13A7",
      "signal": "number",
      "direction": "input",
      "label": "Range",
      "socket": {
        "id": "2B43C3B1-2627-5303-B4FF-4D577EF57CA9",
        "name": "Range"
      }
    },
    {
      "id": "A312C681-FECC-57C9-A9DC-39E9570DD3E0",
      "signal": "number",
      "direction": "input",
      "label": "Radius",
      "socket": {
        "id": "2B43C3B1-2627-5303-B4FF-4D577EF57CA9",
        "name": "Radius"
      }
    },
    {
      "id": "1731ED41-A59E-5452-B95F-3EA5F8A2DB56",
      "signal": "number",
      "direction": "input",
      "label": "Lens",
      "socket": {
        "id": "BE36C2A1-1473-5033-A017-8CDE9DC0C9D0",
        "name": "Lens"
      }
    },
    {
      "id": "5FF2BC10-6FE8-5490-9246-D691C8120FEC",
      "signal": "number",
      "direction": "input",
      "label": "Warp",
      "socket": {
        "id": "BE36C2A1-1473-5033-A017-8CDE9DC0C9D0",
        "name": "Warp"
      }
    }
  ],
  "version": 11,
  "minimumReaderBuild": 34,
  "presets": [
    {
      "id": "34B49846-B19C-5201-A1F5-17680D76EA7E",
      "name": "Landscape",
      "values": {
        "@DB98A93A-56E5-5FA3-800F-5F565D71B54E": {
          "number": {
            "_0": 3.1
          }
        },
        "@58D9A3DC-0858-5114-A6B8-3DC894CC13A7": {
          "number": {
            "_0": 0.19
          }
        },
        "@A312C681-FECC-57C9-A9DC-39E9570DD3E0": {
          "number": {
            "_0": 14
          }
        },
        "@1731ED41-A59E-5452-B95F-3EA5F8A2DB56": {
          "number": {
            "_0": 42
          }
        },
        "@5FF2BC10-6FE8-5490-9246-D691C8120FEC": {
          "number": {
            "_0": 0.2
          }
        }
      }
    },
    {
      "id": "546D9C3B-B25C-5AA9-8EB8-6C33E5573877",
      "name": "Portrait",
      "values": {
        "@DB98A93A-56E5-5FA3-800F-5F565D71B54E": {
          "number": {
            "_0": 3.1
          }
        },
        "@58D9A3DC-0858-5114-A6B8-3DC894CC13A7": {
          "number": {
            "_0": 0.19
          }
        },
        "@A312C681-FECC-57C9-A9DC-39E9570DD3E0": {
          "number": {
            "_0": 14
          }
        },
        "@1731ED41-A59E-5452-B95F-3EA5F8A2DB56": {
          "number": {
            "_0": 72
          }
        },
        "@5FF2BC10-6FE8-5490-9246-D691C8120FEC": {
          "number": {
            "_0": 0.2
          }
        }
      }
    }
  ]
}
