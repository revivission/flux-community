{
  "version": 10,
  "fadeSeconds": 0,
  "library": [],
  "links": [
    {
      "source": {
        "id": "884FC445-5D99-5B9F-BF28-609A39B0F0AA",
        "name": "Value"
      },
      "target": {
        "id": "3A172D27-608B-5BED-ACD3-23BF3EFAC8F0",
        "name": "A"
      }
    },
    {
      "source": {
        "id": "91DD534E-36DC-5A70-9456-1668D76C098C",
        "name": "Image"
      },
      "target": {
        "id": "CF8A9EDB-073B-5615-84B5-422A8C7937BA",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "3A172D27-608B-5BED-ACD3-23BF3EFAC8F0",
        "name": "Value"
      },
      "target": {
        "id": "CF8A9EDB-073B-5615-84B5-422A8C7937BA",
        "name": "Angle"
      }
    },
    {
      "source": {
        "id": "FDEA30DE-C98D-57F2-BBEB-04561DA12F61",
        "name": "Image"
      },
      "target": {
        "id": "24BA71EF-83D2-547A-B8A6-00E954983DF5",
        "name": "Base"
      }
    },
    {
      "source": {
        "id": "CF8A9EDB-073B-5615-84B5-422A8C7937BA",
        "name": "Image"
      },
      "target": {
        "id": "24BA71EF-83D2-547A-B8A6-00E954983DF5",
        "name": "Layer"
      }
    },
    {
      "source": {
        "id": "24BA71EF-83D2-547A-B8A6-00E954983DF5",
        "name": "Image"
      },
      "target": {
        "id": "8F03C790-6877-56B8-B477-322C9E1DEB91",
        "name": "Image"
      }
    }
  ],
  "mappings": [],
  "patches": [
    {
      "kind": "Rectangle",
      "title": "House 001 panel",
      "id": "FDEA30DE-C98D-57F2-BBEB-04561DA12F61",
      "position": [
        370,
        0
      ],
      "colors": {
        "Color": {
          "r": 1.0,
          "g": 0.7058823529411765,
          "b": 0.20784313725490197,
          "a": 1
        }
      },
      "numbers": {
        "X": 0.43,
        "Y": 0.5,
        "Width": 0.14,
        "Height": 0.055,
        "Softness": 0.0008333333333333334
      }
    },
    {
      "kind": "Rectangle",
      "title": "House 002 panel",
      "id": "91DD534E-36DC-5A70-9456-1668D76C098C",
      "position": [
        370,
        440
      ],
      "colors": {
        "Color": {
          "r": 1.0,
          "g": 0.9176470588235294,
          "b": 0.47058823529411764,
          "a": 1
        }
      },
      "numbers": {
        "X": 0.565,
        "Y": 0.5,
        "Width": 0.14,
        "Height": 0.055,
        "Softness": 0.0008333333333333334
      }
    },
    {
      "kind": "Number",
      "title": "Peek",
      "id": "884FC445-5D99-5B9F-BF28-609A39B0F0AA",
      "position": [
        370,
        880
      ],
      "colors": {},
      "numbers": {
        "Value": 0
      }
    },
    {
      "kind": "Multiply",
      "title": "Angle",
      "id": "3A172D27-608B-5BED-ACD3-23BF3EFAC8F0",
      "position": [
        370,
        1320
      ],
      "colors": {},
      "numbers": {
        "B": -48
      }
    },
    {
      "kind": "Transform",
      "title": "House 003 place",
      "id": "CF8A9EDB-073B-5615-84B5-422A8C7937BA",
      "position": [
        370,
        1760
      ],
      "colors": {},
      "numbers": {
        "X": 0.0,
        "Y": 0.0,
        "Scale": 1
      }
    },
    {
      "kind": "Blend",
      "title": "House 004 layer",
      "id": "24BA71EF-83D2-547A-B8A6-00E954983DF5",
      "position": [
        370,
        2200
      ],
      "colors": {},
      "numbers": {
        "Mode": 0,
        "Opacity": 1
      }
    },
    {
      "kind": "Render",
      "title": "Preview",
      "id": "8F03C790-6877-56B8-B477-322C9E1DEB91",
      "position": [
        740,
        0
      ],
      "colors": {
        "Backdrop": {
          "r": 0.06274509803921569,
          "g": 0.13725490196078433,
          "b": 0.19215686274509805,
          "a": 1
        }
      },
      "numbers": {
        "Glow": 0
      }
    }
  ],
  "ports": [
    {
      "id": "3DBE30D8-2839-521E-87BD-1A6A6C07EC28",
      "label": "Peek",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "884FC445-5D99-5B9F-BF28-609A39B0F0AA",
        "name": "Value"
      }
    },
    {
      "direction": "output",
      "signal": "image",
      "label": "Art",
      "id": "71A24694-77AA-59C8-A68A-0ED88A8DC216",
      "socket": {
        "id": "24BA71EF-83D2-547A-B8A6-00E954983DF5",
        "name": "Image"
      }
    }
  ],
  "presets": []
}
