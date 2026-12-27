{
  "patches": [
    {
      "id": "9661DF73-BAFD-5893-834C-2414849C38C1",
      "kind": "Horizon",
      "position": [
        10.0,
        15.0
      ],
      "numbers": {
        "Bend": 0.0,
        "Phase": 1.2000000476837158,
        "Radius": 0.20499999821186066
      },
      "colors": {
        "Neon": {
          "r": 0.0470588244497776,
          "g": 0.9490196108818054,
          "b": 1.0,
          "a": 1.0
        },
        "Sun": {
          "r": 1.0,
          "g": 0.13333334028720856,
          "b": 0.3333333432674408,
          "a": 1.0
        }
      }
    },
    {
      "id": "21D9809A-79FA-5B73-B2E5-69983E06E078",
      "kind": "LFO",
      "position": [
        10.0,
        385.0
      ],
      "numbers": {
        "Amplitude": 0.28999999165534973,
        "Frequency": 0.25,
        "Offset": 0.5,
        "Phase": 0.0
      },
      "colors": {}
    },
    {
      "id": "7C524EF9-69AF-5BAA-9465-9C59BCAD2A13",
      "kind": "Tint",
      "position": [
        295.0,
        5.0
      ],
      "numbers": {
        "Amount": 1.0
      },
      "colors": {
        "Color": {
          "r": 1.0,
          "g": 1.0,
          "b": 1.0,
          "a": 1.0
        }
      }
    },
    {
      "id": "A9259303-B4C3-599E-97E0-ECE921695B17",
      "kind": "Rectangle",
      "position": [
        295.0,
        344.0
      ],
      "numbers": {
        "Height": 0.6399999856948853,
        "Softness": 0.0020000000949949026,
        "Width": 0.36000001430511475,
        "Y": 0.5099999904632568
      },
      "colors": {}
    },
    {
      "id": "8B2240FC-39BC-5986-AFAA-F3342479B792",
      "kind": "Blend",
      "position": [
        585.0,
        225.0
      ],
      "numbers": {
        "Mode": 3.0,
        "Opacity": 1.0
      },
      "title": "Keep inside the square",
      "colors": {}
    },
    {
      "id": "3F7FF438-2D8C-5E33-A9FB-E101551AB2EA",
      "kind": "Blend",
      "position": [
        855.0,
        65.0
      ],
      "numbers": {
        "Mode": 0.0,
        "Opacity": 1.0
      },
      "title": "Place over gray",
      "colors": {}
    },
    {
      "id": "26B58A65-8D2E-55D2-A9D8-1660A452056E",
      "kind": "Render",
      "position": [
        1125.0,
        65.0
      ],
      "numbers": {
        "Glow": 0.0
      },
      "colors": {
        "Backdrop": {
          "r": 0.019607843831181526,
          "g": 0.019607843831181526,
          "b": 0.09019608050584793,
          "a": 1.0
        }
      }
    }
  ],
  "links": [
    {
      "source": {
        "id": "9661DF73-BAFD-5893-834C-2414849C38C1",
        "name": "Image"
      },
      "target": {
        "id": "7C524EF9-69AF-5BAA-9465-9C59BCAD2A13",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "21D9809A-79FA-5B73-B2E5-69983E06E078",
        "name": "Value"
      },
      "target": {
        "id": "A9259303-B4C3-599E-97E0-ECE921695B17",
        "name": "X"
      }
    },
    {
      "source": {
        "id": "9661DF73-BAFD-5893-834C-2414849C38C1",
        "name": "Image"
      },
      "target": {
        "id": "8B2240FC-39BC-5986-AFAA-F3342479B792",
        "name": "Base"
      }
    },
    {
      "source": {
        "id": "A9259303-B4C3-599E-97E0-ECE921695B17",
        "name": "Image"
      },
      "target": {
        "id": "8B2240FC-39BC-5986-AFAA-F3342479B792",
        "name": "Layer"
      }
    },
    {
      "source": {
        "id": "7C524EF9-69AF-5BAA-9465-9C59BCAD2A13",
        "name": "Image"
      },
      "target": {
        "id": "3F7FF438-2D8C-5E33-A9FB-E101551AB2EA",
        "name": "Base"
      }
    },
    {
      "source": {
        "id": "8B2240FC-39BC-5986-AFAA-F3342479B792",
        "name": "Image"
      },
      "target": {
        "id": "3F7FF438-2D8C-5E33-A9FB-E101551AB2EA",
        "name": "Layer"
      }
    },
    {
      "source": {
        "id": "3F7FF438-2D8C-5E33-A9FB-E101551AB2EA",
        "name": "Image"
      },
      "target": {
        "id": "26B58A65-8D2E-55D2-A9D8-1660A452056E",
        "name": "Image"
      }
    }
  ],
  "ports": [
    {
      "id": "34E701A4-F182-5517-84C8-794A34026BA9",
      "label": "Speed",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "21D9809A-79FA-5B73-B2E5-69983E06E078",
        "name": "Frequency"
      }
    },
    {
      "id": "3BBC1CC1-4AD6-5310-AE9B-1CCD43CD3693",
      "label": "Height on screen",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "A9259303-B4C3-599E-97E0-ECE921695B17",
        "name": "Y"
      }
    },
    {
      "id": "6E4BA9CA-ED85-571A-8772-F990EB7C53E7",
      "label": "Soft edge",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "A9259303-B4C3-599E-97E0-ECE921695B17",
        "name": "Softness"
      }
    },
    {
      "id": "75224F7A-3D36-5342-ADE6-7FF9C1EBADBF",
      "label": "Sun size",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "9661DF73-BAFD-5893-834C-2414849C38C1",
        "name": "Radius"
      }
    },
    {
      "id": "965DECD2-4760-583A-82FE-7489CEF1AFB7",
      "label": "Mask strength",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "8B2240FC-39BC-5986-AFAA-F3342479B792",
        "name": "Opacity"
      }
    }
  ],
  "presets": [],
  "mappings": [],
  "fadeSeconds": 0.0,
  "library": [],
  "surface": {
    "title": "Color Window",
    "instructions": "See color through the moving square. Change Soft edge, then slow the sweep with Speed. The window is square at 16 × 9.",
    "widgets": [
      {
        "id": "772EFFED-DB01-505F-BEE3-653CBF34DE50",
        "kind": "Slider",
        "name": "Speed",
        "port": "34E701A4-F182-5517-84C8-794A34026BA9"
      },
      {
        "id": "23F5696E-4E51-569F-A5A8-E2E14A84A0D0",
        "kind": "Slider",
        "name": "Height on screen",
        "port": "3BBC1CC1-4AD6-5310-AE9B-1CCD43CD3693"
      },
      {
        "id": "98C21EAA-8639-5B8A-BE00-09755EA263C1",
        "kind": "Slider",
        "name": "Soft edge",
        "port": "6E4BA9CA-ED85-571A-8772-F990EB7C53E7"
      },
      {
        "id": "35463724-4F63-50B3-845E-A6BEA551FAD6",
        "kind": "Slider",
        "name": "Sun size",
        "port": "75224F7A-3D36-5342-ADE6-7FF9C1EBADBF"
      },
      {
        "id": "5E296D9B-2D86-5D14-BB8E-D0B2E7E78F30",
        "kind": "Slider",
        "name": "Mask strength",
        "port": "965DECD2-4760-583A-82FE-7489CEF1AFB7"
      }
    ],
    "color": {
      "r": 0.16470588743686676,
      "g": 0.8392156958580017,
      "b": 0.9333333373069763,
      "a": 1.0
    },
    "background": {
      "r": 0.03529411926865578,
      "g": 0.03529411926865578,
      "b": 0.08627451211214066,
      "a": 1.0
    },
    "typography": "Rounded",
    "automation": [],
    "duration": 4.0,
    "loop": true,
    "autoPlay": false,
    "installation": false,
    "saveState": false
  },
  "version": 10
}
