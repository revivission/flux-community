{
  "version": 2,
  "patches": [
    {
      "id": "FE3D7463-7F1C-5381-B0B7-AD477571D5DC",
      "kind": "Button",
      "position": [
        0,
        242
      ],
      "numbers": {},
      "colors": {}
    },
    {
      "id": "BADBB1E9-31A7-5B1D-B316-B43BF432BF76",
      "kind": "Stage",
      "position": [
        236,
        0
      ],
      "numbers": {
        "Drive": 0.26,
        "Threshold": 0.069
      },
      "colors": {},
      "scene": {
        "version": 2,
        "patches": [
          {
            "id": "A5347167-0E4F-5B61-B6B6-2300E8A9A672",
            "kind": "Scene Input",
            "position": [
              0,
              170
            ],
            "numbers": {},
            "colors": {}
          },
          {
            "id": "22792310-3357-51A5-9D78-F4FF4394F42D",
            "kind": "LFO",
            "position": [
              245,
              10
            ],
            "numbers": {
              "Offset": 0.111,
              "Amplitude": 0.068,
              "Phase": 0.72
            },
            "colors": {}
          },
          {
            "id": "8B306586-0E24-55A5-A11B-3EF6E2751036",
            "kind": "Envelope",
            "position": [
              245,
              300
            ],
            "numbers": {
              "Attack": 0.15,
              "Decay": 2.25
            },
            "colors": {}
          },
          {
            "id": "87F11879-92B4-59FB-86D1-7E06C2DAF753",
            "kind": "Multiply",
            "position": [
              480,
              320
            ],
            "numbers": {
              "B": 0.24
            },
            "colors": {}
          },
          {
            "id": "108DB3C9-2DF2-5217-9597-137E9F3D0F07",
            "kind": "Add",
            "position": [
              730,
              70
            ],
            "numbers": {},
            "colors": {}
          },
          {
            "id": "B109ED94-4613-5600-91F2-F84271B764F7",
            "kind": "Clamp",
            "position": [
              980,
              70
            ],
            "numbers": {
              "Max": 0.185
            },
            "colors": {}
          },
          {
            "id": "26006F9C-B9D7-556D-AA99-9D72B6E74CA5",
            "kind": "Circle",
            "position": [
              1230,
              40
            ],
            "numbers": {
              "X": 0.18,
              "Softness": 0.04
            },
            "colors": {
              "Color": {
                "r": 0.0392156862745098,
                "g": 0.8117647058823529,
                "b": 0.7686274509803922,
                "a": 1
              }
            }
          },
          {
            "id": "F93EA35C-690B-5E47-88AE-F33275E4DC94",
            "kind": "Ring",
            "position": [
              1230,
              340
            ],
            "numbers": {
              "X": 0.18,
              "Width": 0.007,
              "Softness": 0.01
            },
            "colors": {
              "Color": {
                "r": 0.5647058823529412,
                "g": 1.0,
                "b": 0.9568627450980393,
                "a": 1
              }
            }
          },
          {
            "id": "45DB74EB-3A5D-577F-91BB-E6AEFA7ED2AB",
            "kind": "Blend",
            "position": [
              1480,
              110
            ],
            "numbers": {
              "Mode": 2
            },
            "colors": {}
          },
          {
            "id": "ECB0907B-0E6A-5795-B025-91C6CA5A7017",
            "kind": "Render",
            "position": [
              1730,
              190
            ],
            "numbers": {
              "Glow": 0.78
            },
            "colors": {
              "Backdrop": {
                "r": 0.01568627450980392,
                "g": 0.023529411764705882,
                "b": 0.08627450980392157,
                "a": 1
              }
            }
          }
        ],
        "links": [
          {
            "source": {
              "id": "A5347167-0E4F-5B61-B6B6-2300E8A9A672",
              "name": "Drive"
            },
            "target": {
              "id": "22792310-3357-51A5-9D78-F4FF4394F42D",
              "name": "Frequency"
            }
          },
          {
            "source": {
              "id": "A5347167-0E4F-5B61-B6B6-2300E8A9A672",
              "name": "Trigger"
            },
            "target": {
              "id": "8B306586-0E24-55A5-A11B-3EF6E2751036",
              "name": "Trigger"
            }
          },
          {
            "source": {
              "id": "8B306586-0E24-55A5-A11B-3EF6E2751036",
              "name": "Value"
            },
            "target": {
              "id": "87F11879-92B4-59FB-86D1-7E06C2DAF753",
              "name": "A"
            }
          },
          {
            "source": {
              "id": "22792310-3357-51A5-9D78-F4FF4394F42D",
              "name": "Value"
            },
            "target": {
              "id": "108DB3C9-2DF2-5217-9597-137E9F3D0F07",
              "name": "A"
            }
          },
          {
            "source": {
              "id": "87F11879-92B4-59FB-86D1-7E06C2DAF753",
              "name": "Value"
            },
            "target": {
              "id": "108DB3C9-2DF2-5217-9597-137E9F3D0F07",
              "name": "B"
            }
          },
          {
            "source": {
              "id": "108DB3C9-2DF2-5217-9597-137E9F3D0F07",
              "name": "Value"
            },
            "target": {
              "id": "B109ED94-4613-5600-91F2-F84271B764F7",
              "name": "Value"
            }
          },
          {
            "source": {
              "id": "B109ED94-4613-5600-91F2-F84271B764F7",
              "name": "Value"
            },
            "target": {
              "id": "26006F9C-B9D7-556D-AA99-9D72B6E74CA5",
              "name": "Radius"
            }
          },
          {
            "source": {
              "id": "B109ED94-4613-5600-91F2-F84271B764F7",
              "name": "Value"
            },
            "target": {
              "id": "F93EA35C-690B-5E47-88AE-F33275E4DC94",
              "name": "Radius"
            }
          },
          {
            "source": {
              "id": "26006F9C-B9D7-556D-AA99-9D72B6E74CA5",
              "name": "Image"
            },
            "target": {
              "id": "45DB74EB-3A5D-577F-91BB-E6AEFA7ED2AB",
              "name": "Base"
            }
          },
          {
            "source": {
              "id": "F93EA35C-690B-5E47-88AE-F33275E4DC94",
              "name": "Image"
            },
            "target": {
              "id": "45DB74EB-3A5D-577F-91BB-E6AEFA7ED2AB",
              "name": "Layer"
            }
          },
          {
            "source": {
              "id": "45DB74EB-3A5D-577F-91BB-E6AEFA7ED2AB",
              "name": "Image"
            },
            "target": {
              "id": "ECB0907B-0E6A-5795-B025-91C6CA5A7017",
              "name": "Image"
            }
          }
        ]
      },
      "title": "01  Ignition"
    },
    {
      "id": "88813872-E6BA-5833-8C56-9F04E39913BE",
      "kind": "Stage",
      "position": [
        490,
        104
      ],
      "numbers": {
        "Threshold": 0.136
      },
      "colors": {},
      "scene": {
        "version": 2,
        "patches": [
          {
            "id": "D8CD8782-FF21-5BD6-BC87-FE954856A7CC",
            "kind": "Scene Input",
            "position": [
              0,
              40
            ],
            "numbers": {},
            "colors": {}
          },
          {
            "id": "28898892-717C-53A0-9025-79E929B4FF62",
            "kind": "Event Delay",
            "position": [
              240,
              200
            ],
            "numbers": {
              "Seconds": 0.32
            },
            "colors": {}
          },
          {
            "id": "1923F256-1A70-5D89-B139-5DD42CE20C17",
            "kind": "Envelope",
            "position": [
              495,
              210
            ],
            "numbers": {
              "Attack": 0.45,
              "Decay": 1.25
            },
            "colors": {}
          },
          {
            "id": "1BD8CEE9-0198-598B-9F1D-C28DF8FF1CAA",
            "kind": "Interpolation",
            "position": [
              750,
              230
            ],
            "numbers": {
              "A": 0.047,
              "B": 0.183,
              "Curve": 1
            },
            "colors": {}
          },
          {
            "id": "1FEC5C3E-428F-5A24-AE50-84F2B52B43D6",
            "kind": "Ring",
            "position": [
              1000,
              210
            ],
            "numbers": {
              "Width": 0.056,
              "Softness": 0.026
            },
            "colors": {
              "Color": {
                "r": 0.8588235294117647,
                "g": 0.5098039215686274,
                "b": 1.0,
                "a": 1
              }
            }
          },
          {
            "id": "BEF31548-145F-5647-B11C-B03757893460",
            "kind": "Circle",
            "position": [
              1000,
              530
            ],
            "numbers": {
              "Softness": 0.018
            },
            "colors": {
              "Color": {
                "r": 0.592156862745098,
                "g": 0.3764705882352941,
                "b": 1.0,
                "a": 1
              }
            }
          },
          {
            "id": "D256EE1D-DAB4-51B1-949F-F0A76E68524B",
            "kind": "Blend",
            "position": [
              1250,
              255
            ],
            "numbers": {
              "Mode": 2
            },
            "colors": {}
          },
          {
            "id": "5174DFE5-6AF0-5FF3-A036-4E05C48010EA",
            "kind": "Bloom",
            "position": [
              1490,
              230
            ],
            "numbers": {
              "Radius": 36,
              "Intensity": 0.87
            },
            "colors": {}
          },
          {
            "id": "AA31996B-DB3D-57AC-BCAD-7134EE39F612",
            "kind": "Blend",
            "position": [
              1740,
              55
            ],
            "numbers": {
              "Mode": 2
            },
            "colors": {}
          },
          {
            "id": "3386BABF-F7B1-5770-90EE-2FB80462981D",
            "kind": "Render",
            "position": [
              1980,
              140
            ],
            "numbers": {},
            "colors": {}
          },
          {
            "id": "B0557022-9631-52F9-B8D0-B9B7625FE4C9",
            "kind": "Multiply",
            "position": [
              660,
              570
            ],
            "numbers": {
              "B": 0.32
            },
            "colors": {}
          }
        ],
        "links": [
          {
            "source": {
              "id": "D8CD8782-FF21-5BD6-BC87-FE954856A7CC",
              "name": "Trigger"
            },
            "target": {
              "id": "28898892-717C-53A0-9025-79E929B4FF62",
              "name": "Trigger"
            }
          },
          {
            "source": {
              "id": "28898892-717C-53A0-9025-79E929B4FF62",
              "name": "Pulse"
            },
            "target": {
              "id": "1923F256-1A70-5D89-B139-5DD42CE20C17",
              "name": "Trigger"
            }
          },
          {
            "source": {
              "id": "1923F256-1A70-5D89-B139-5DD42CE20C17",
              "name": "Value"
            },
            "target": {
              "id": "1BD8CEE9-0198-598B-9F1D-C28DF8FF1CAA",
              "name": "Mix"
            }
          },
          {
            "source": {
              "id": "1BD8CEE9-0198-598B-9F1D-C28DF8FF1CAA",
              "name": "Value"
            },
            "target": {
              "id": "1FEC5C3E-428F-5A24-AE50-84F2B52B43D6",
              "name": "Radius"
            }
          },
          {
            "source": {
              "id": "D8CD8782-FF21-5BD6-BC87-FE954856A7CC",
              "name": "Drive"
            },
            "target": {
              "id": "B0557022-9631-52F9-B8D0-B9B7625FE4C9",
              "name": "A"
            }
          },
          {
            "source": {
              "id": "B0557022-9631-52F9-B8D0-B9B7625FE4C9",
              "name": "Value"
            },
            "target": {
              "id": "BEF31548-145F-5647-B11C-B03757893460",
              "name": "Radius"
            }
          },
          {
            "source": {
              "id": "1FEC5C3E-428F-5A24-AE50-84F2B52B43D6",
              "name": "Image"
            },
            "target": {
              "id": "D256EE1D-DAB4-51B1-949F-F0A76E68524B",
              "name": "Base"
            }
          },
          {
            "source": {
              "id": "BEF31548-145F-5647-B11C-B03757893460",
              "name": "Image"
            },
            "target": {
              "id": "D256EE1D-DAB4-51B1-949F-F0A76E68524B",
              "name": "Layer"
            }
          },
          {
            "source": {
              "id": "D256EE1D-DAB4-51B1-949F-F0A76E68524B",
              "name": "Image"
            },
            "target": {
              "id": "5174DFE5-6AF0-5FF3-A036-4E05C48010EA",
              "name": "Image"
            }
          },
          {
            "source": {
              "id": "D8CD8782-FF21-5BD6-BC87-FE954856A7CC",
              "name": "Image"
            },
            "target": {
              "id": "AA31996B-DB3D-57AC-BCAD-7134EE39F612",
              "name": "Base"
            }
          },
          {
            "source": {
              "id": "5174DFE5-6AF0-5FF3-A036-4E05C48010EA",
              "name": "Image"
            },
            "target": {
              "id": "AA31996B-DB3D-57AC-BCAD-7134EE39F612",
              "name": "Layer"
            }
          },
          {
            "source": {
              "id": "AA31996B-DB3D-57AC-BCAD-7134EE39F612",
              "name": "Image"
            },
            "target": {
              "id": "3386BABF-F7B1-5770-90EE-2FB80462981D",
              "name": "Image"
            }
          }
        ]
      },
      "title": "02  Ripple"
    },
    {
      "id": "A63ED821-2124-597C-96CE-B6AFDABEBDEF",
      "kind": "Stage",
      "position": [
        744,
        208
      ],
      "numbers": {
        "Threshold": 0.193
      },
      "colors": {},
      "scene": {
        "version": 2,
        "patches": [
          {
            "id": "F05B6D50-38ED-5DB0-B58F-E259C4EA9BD3",
            "kind": "Scene Input",
            "position": [
              0,
              40
            ],
            "numbers": {},
            "colors": {}
          },
          {
            "id": "ED21C9BD-5269-5150-A039-97CC6BEEBD88",
            "kind": "Event Delay",
            "position": [
              250,
              200
            ],
            "numbers": {
              "Seconds": 0.28
            },
            "colors": {}
          },
          {
            "id": "B017956E-BFEE-5654-9501-B5D5F6A30AB6",
            "kind": "Envelope",
            "position": [
              500,
              230
            ],
            "numbers": {
              "Attack": 0.08,
              "Decay": 1.2
            },
            "colors": {}
          },
          {
            "id": "CE427298-0DD1-5A79-BDDF-A7DCA3F11F90",
            "kind": "Subtract",
            "position": [
              750,
              250
            ],
            "numbers": {
              "A": 1
            },
            "colors": {}
          },
          {
            "id": "BA2B0830-E66C-5622-BC6E-78FC36B7A82F",
            "kind": "Burst",
            "position": [
              1000,
              230
            ],
            "numbers": {
              "X": 0.82,
              "Radius": 0.21
            },
            "colors": {
              "Color": {
                "r": 1.0,
                "g": 0.7215686274509804,
                "b": 0.3215686274509804,
                "a": 1
              }
            }
          },
          {
            "id": "2467BF29-637C-58CE-B417-AFC9625EDF25",
            "kind": "Ring",
            "position": [
              1000,
              550
            ],
            "numbers": {
              "X": 0.82,
              "Width": 0.012,
              "Softness": 0.015
            },
            "colors": {
              "Color": {
                "r": 1.0,
                "g": 0.5176470588235295,
                "b": 0.4117647058823529,
                "a": 1
              }
            }
          },
          {
            "id": "9CED3951-E426-59D5-88A7-CAC62D62A631",
            "kind": "Blend",
            "position": [
              1250,
              340
            ],
            "numbers": {
              "Mode": 2
            },
            "colors": {}
          },
          {
            "id": "5E5365A1-6AD0-596C-AD38-FB90381B9E7F",
            "kind": "Bloom",
            "position": [
              1500,
              230
            ],
            "numbers": {
              "Intensity": 1.7,
              "Radius": 18
            },
            "colors": {}
          },
          {
            "id": "24D3F4DE-4E8C-5EF1-BD68-8F87725E9090",
            "kind": "Blend",
            "position": [
              2230,
              65
            ],
            "numbers": {
              "Mode": 2
            },
            "colors": {}
          },
          {
            "id": "8EBEAF4F-DAB6-515F-A2C0-5A032A8F0880",
            "kind": "Circle",
            "position": [
              1240,
              760
            ],
            "numbers": {
              "X": 0.82,
              "Radius": 0.18,
              "Softness": 0.075
            },
            "colors": {
              "Color": {
                "r": 1.0,
                "g": 0.7215686274509804,
                "b": 0.32941176470588235,
                "a": 1
              }
            }
          },
          {
            "id": "DE2FB75F-33AC-59C3-93A3-07C676259588",
            "kind": "Blend",
            "position": [
              1750,
              435
            ],
            "numbers": {
              "Mode": 2
            },
            "colors": {}
          },
          {
            "id": "BF19C4B4-63B7-5631-AB4A-792BCA4EA90C",
            "kind": "Render",
            "position": [
              2490,
              150
            ],
            "numbers": {},
            "colors": {}
          },
          {
            "id": "6020A0A1-B306-5A28-9856-CDE14081CEBD",
            "kind": "Multiply",
            "position": [
              660,
              570
            ],
            "numbers": {
              "B": 0.32
            },
            "colors": {}
          }
        ],
        "links": [
          {
            "source": {
              "id": "5E5365A1-6AD0-596C-AD38-FB90381B9E7F",
              "name": "Image"
            },
            "target": {
              "id": "DE2FB75F-33AC-59C3-93A3-07C676259588",
              "name": "Base"
            }
          },
          {
            "source": {
              "id": "8EBEAF4F-DAB6-515F-A2C0-5A032A8F0880",
              "name": "Image"
            },
            "target": {
              "id": "DE2FB75F-33AC-59C3-93A3-07C676259588",
              "name": "Layer"
            }
          },
          {
            "source": {
              "id": "B017956E-BFEE-5654-9501-B5D5F6A30AB6",
              "name": "Value"
            },
            "target": {
              "id": "DE2FB75F-33AC-59C3-93A3-07C676259588",
              "name": "Opacity"
            }
          },
          {
            "source": {
              "id": "F05B6D50-38ED-5DB0-B58F-E259C4EA9BD3",
              "name": "Trigger"
            },
            "target": {
              "id": "ED21C9BD-5269-5150-A039-97CC6BEEBD88",
              "name": "Trigger"
            }
          },
          {
            "source": {
              "id": "ED21C9BD-5269-5150-A039-97CC6BEEBD88",
              "name": "Pulse"
            },
            "target": {
              "id": "B017956E-BFEE-5654-9501-B5D5F6A30AB6",
              "name": "Trigger"
            }
          },
          {
            "source": {
              "id": "B017956E-BFEE-5654-9501-B5D5F6A30AB6",
              "name": "Value"
            },
            "target": {
              "id": "CE427298-0DD1-5A79-BDDF-A7DCA3F11F90",
              "name": "B"
            }
          },
          {
            "source": {
              "id": "CE427298-0DD1-5A79-BDDF-A7DCA3F11F90",
              "name": "Value"
            },
            "target": {
              "id": "BA2B0830-E66C-5622-BC6E-78FC36B7A82F",
              "name": "Progress"
            }
          },
          {
            "source": {
              "id": "F05B6D50-38ED-5DB0-B58F-E259C4EA9BD3",
              "name": "Drive"
            },
            "target": {
              "id": "6020A0A1-B306-5A28-9856-CDE14081CEBD",
              "name": "A"
            }
          },
          {
            "source": {
              "id": "6020A0A1-B306-5A28-9856-CDE14081CEBD",
              "name": "Value"
            },
            "target": {
              "id": "2467BF29-637C-58CE-B417-AFC9625EDF25",
              "name": "Radius"
            }
          },
          {
            "source": {
              "id": "BA2B0830-E66C-5622-BC6E-78FC36B7A82F",
              "name": "Image"
            },
            "target": {
              "id": "9CED3951-E426-59D5-88A7-CAC62D62A631",
              "name": "Base"
            }
          },
          {
            "source": {
              "id": "2467BF29-637C-58CE-B417-AFC9625EDF25",
              "name": "Image"
            },
            "target": {
              "id": "9CED3951-E426-59D5-88A7-CAC62D62A631",
              "name": "Layer"
            }
          },
          {
            "source": {
              "id": "9CED3951-E426-59D5-88A7-CAC62D62A631",
              "name": "Image"
            },
            "target": {
              "id": "5E5365A1-6AD0-596C-AD38-FB90381B9E7F",
              "name": "Image"
            }
          },
          {
            "source": {
              "id": "F05B6D50-38ED-5DB0-B58F-E259C4EA9BD3",
              "name": "Image"
            },
            "target": {
              "id": "24D3F4DE-4E8C-5EF1-BD68-8F87725E9090",
              "name": "Base"
            }
          },
          {
            "source": {
              "id": "DE2FB75F-33AC-59C3-93A3-07C676259588",
              "name": "Image"
            },
            "target": {
              "id": "24D3F4DE-4E8C-5EF1-BD68-8F87725E9090",
              "name": "Layer"
            }
          },
          {
            "source": {
              "id": "24D3F4DE-4E8C-5EF1-BD68-8F87725E9090",
              "name": "Image"
            },
            "target": {
              "id": "BF19C4B4-63B7-5631-AB4A-792BCA4EA90C",
              "name": "Image"
            }
          }
        ]
      },
      "title": "03  Flare"
    },
    {
      "id": "4250CAFC-A61D-58FD-BDA4-A3955C428EE0",
      "kind": "Render",
      "position": [
        998,
        395
      ],
      "numbers": {
        "Glow": 0.28
      },
      "colors": {}
    },
    {
      "id": "6F09D9F6-3545-52C2-A496-C90B43415500",
      "kind": "Counter",
      "position": [
        998,
        596
      ],
      "numbers": {},
      "colors": {}
    }
  ],
  "links": [
    {
      "source": {
        "id": "FE3D7463-7F1C-5381-B0B7-AD477571D5DC",
        "name": "Pulse"
      },
      "target": {
        "id": "BADBB1E9-31A7-5B1D-B316-B43BF432BF76",
        "name": "Trigger"
      }
    },
    {
      "source": {
        "id": "BADBB1E9-31A7-5B1D-B316-B43BF432BF76",
        "name": "Image"
      },
      "target": {
        "id": "88813872-E6BA-5833-8C56-9F04E39913BE",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "BADBB1E9-31A7-5B1D-B316-B43BF432BF76",
        "name": "Light"
      },
      "target": {
        "id": "88813872-E6BA-5833-8C56-9F04E39913BE",
        "name": "Drive"
      }
    },
    {
      "source": {
        "id": "BADBB1E9-31A7-5B1D-B316-B43BF432BF76",
        "name": "Pulse"
      },
      "target": {
        "id": "88813872-E6BA-5833-8C56-9F04E39913BE",
        "name": "Trigger"
      }
    },
    {
      "source": {
        "id": "88813872-E6BA-5833-8C56-9F04E39913BE",
        "name": "Image"
      },
      "target": {
        "id": "A63ED821-2124-597C-96CE-B6AFDABEBDEF",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "88813872-E6BA-5833-8C56-9F04E39913BE",
        "name": "Light"
      },
      "target": {
        "id": "A63ED821-2124-597C-96CE-B6AFDABEBDEF",
        "name": "Drive"
      }
    },
    {
      "source": {
        "id": "88813872-E6BA-5833-8C56-9F04E39913BE",
        "name": "Pulse"
      },
      "target": {
        "id": "A63ED821-2124-597C-96CE-B6AFDABEBDEF",
        "name": "Trigger"
      }
    },
    {
      "source": {
        "id": "A63ED821-2124-597C-96CE-B6AFDABEBDEF",
        "name": "Image"
      },
      "target": {
        "id": "4250CAFC-A61D-58FD-BDA4-A3955C428EE0",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "A63ED821-2124-597C-96CE-B6AFDABEBDEF",
        "name": "Pulse"
      },
      "target": {
        "id": "6F09D9F6-3545-52C2-A496-C90B43415500",
        "name": "Trigger"
      }
    }
  ]
}
