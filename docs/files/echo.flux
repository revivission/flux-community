{
  "version": 2,
  "patches": [
    {
      "id": "BE42009B-2768-5824-8A9C-97643DE4EFB7",
      "kind": "Mouse Position",
      "position": [
        0,
        130
      ],
      "numbers": {},
      "colors": {}
    },
    {
      "id": "09DD2F92-4450-5AA9-911D-3B938880CC67",
      "kind": "Spring",
      "position": [
        245,
        10
      ],
      "numbers": {
        "Speed": 2.1,
        "Damping": 0.38
      },
      "colors": {}
    },
    {
      "id": "C10EC820-C070-5B76-9D61-0F5168E8491F",
      "kind": "Spring",
      "position": [
        245,
        235
      ],
      "numbers": {
        "Speed": 2.1,
        "Damping": 0.38
      },
      "colors": {}
    },
    {
      "id": "CB03DA85-74E5-572E-A884-49476F074AE3",
      "kind": "Ring",
      "position": [
        495,
        85
      ],
      "numbers": {
        "Radius": 0.066,
        "Width": 0.006,
        "Softness": 0.002
      },
      "colors": {
        "Color": {
          "r": 0.26666666666666666,
          "g": 0.9372549019607843,
          "b": 0.8549019607843137,
          "a": 1
        }
      }
    },
    {
      "id": "980C24D1-E297-5A65-A5EF-F6AD909A4714",
      "kind": "Feedback",
      "position": [
        755,
        95
      ],
      "numbers": {
        "Keep": 0.966,
        "Scale": 1.017,
        "Turn": 1.4
      },
      "colors": {}
    },
    {
      "id": "E259AEED-B6FE-5623-A61F-ECA5CD1CD2CE",
      "kind": "Render",
      "position": [
        1000,
        145
      ],
      "numbers": {
        "Glow": 0.63
      },
      "colors": {}
    }
  ],
  "links": [
    {
      "source": {
        "id": "BE42009B-2768-5824-8A9C-97643DE4EFB7",
        "name": "X"
      },
      "target": {
        "id": "09DD2F92-4450-5AA9-911D-3B938880CC67",
        "name": "Value"
      }
    },
    {
      "source": {
        "id": "09DD2F92-4450-5AA9-911D-3B938880CC67",
        "name": "Value"
      },
      "target": {
        "id": "CB03DA85-74E5-572E-A884-49476F074AE3",
        "name": "X"
      }
    },
    {
      "source": {
        "id": "BE42009B-2768-5824-8A9C-97643DE4EFB7",
        "name": "Y"
      },
      "target": {
        "id": "C10EC820-C070-5B76-9D61-0F5168E8491F",
        "name": "Value"
      }
    },
    {
      "source": {
        "id": "C10EC820-C070-5B76-9D61-0F5168E8491F",
        "name": "Value"
      },
      "target": {
        "id": "CB03DA85-74E5-572E-A884-49476F074AE3",
        "name": "Y"
      }
    },
    {
      "source": {
        "id": "CB03DA85-74E5-572E-A884-49476F074AE3",
        "name": "Image"
      },
      "target": {
        "id": "980C24D1-E297-5A65-A5EF-F6AD909A4714",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "980C24D1-E297-5A65-A5EF-F6AD909A4714",
        "name": "Image"
      },
      "target": {
        "id": "E259AEED-B6FE-5623-A61F-ECA5CD1CD2CE",
        "name": "Image"
      }
    }
  ]
}
