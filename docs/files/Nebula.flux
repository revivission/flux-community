{
  "version": 2,
  "patches": [
    {
      "id": "B2723BF9-B806-500E-9896-D7F6E21FF5A3",
      "kind": "Time",
      "position": [
        0,
        80
      ],
      "numbers": {},
      "colors": {}
    },
    {
      "id": "887C3BB0-6A29-595A-A99F-C86A2F0F549B",
      "kind": "Noise",
      "position": [
        245,
        70
      ],
      "numbers": {
        "Scale": 3
      },
      "colors": {
        "Start": {
          "r": 0.03137254901960784,
          "g": 0.027450980392156862,
          "b": 0.1568627450980392,
          "a": 1
        },
        "End": {
          "r": 0.6,
          "g": 0.26666666666666666,
          "b": 0.9607843137254902,
          "a": 1
        }
      }
    },
    {
      "id": "99E524E7-CC6F-5D8C-9A37-9AFCB2948724",
      "kind": "Noise",
      "position": [
        245,
        320
      ],
      "numbers": {
        "Scale": 6
      },
      "colors": {
        "Start": {
          "r": 0.01568627450980392,
          "g": 0.0392156862745098,
          "b": 0.11372549019607843,
          "a": 1
        },
        "End": {
          "r": 0.3137254901960784,
          "g": 0.9725490196078431,
          "b": 1.0,
          "a": 1
        }
      }
    },
    {
      "id": "95900E85-74C1-5C09-ACD6-FACDB5C3107E",
      "kind": "Displacement",
      "position": [
        510,
        115
      ],
      "numbers": {
        "Amount": 0.24
      },
      "colors": {}
    },
    {
      "id": "169DCA44-F48B-5847-A1DA-563A30EC6206",
      "kind": "Blend",
      "position": [
        775,
        240
      ],
      "numbers": {
        "Mode": 2,
        "Opacity": 0.52
      },
      "colors": {}
    },
    {
      "id": "98BFCFCC-25F2-5CC0-B917-D6204141EB49",
      "kind": "Render",
      "position": [
        1020,
        290
      ],
      "numbers": {
        "Glow": 0.28
      },
      "colors": {}
    }
  ],
  "links": [
    {
      "source": {
        "id": "B2723BF9-B806-500E-9896-D7F6E21FF5A3",
        "name": "Seconds"
      },
      "target": {
        "id": "887C3BB0-6A29-595A-A99F-C86A2F0F549B",
        "name": "Phase"
      }
    },
    {
      "source": {
        "id": "B2723BF9-B806-500E-9896-D7F6E21FF5A3",
        "name": "Seconds"
      },
      "target": {
        "id": "99E524E7-CC6F-5D8C-9A37-9AFCB2948724",
        "name": "Phase"
      }
    },
    {
      "source": {
        "id": "887C3BB0-6A29-595A-A99F-C86A2F0F549B",
        "name": "Image"
      },
      "target": {
        "id": "95900E85-74C1-5C09-ACD6-FACDB5C3107E",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "99E524E7-CC6F-5D8C-9A37-9AFCB2948724",
        "name": "Image"
      },
      "target": {
        "id": "95900E85-74C1-5C09-ACD6-FACDB5C3107E",
        "name": "Map"
      }
    },
    {
      "source": {
        "id": "95900E85-74C1-5C09-ACD6-FACDB5C3107E",
        "name": "Image"
      },
      "target": {
        "id": "169DCA44-F48B-5847-A1DA-563A30EC6206",
        "name": "Base"
      }
    },
    {
      "source": {
        "id": "99E524E7-CC6F-5D8C-9A37-9AFCB2948724",
        "name": "Image"
      },
      "target": {
        "id": "169DCA44-F48B-5847-A1DA-563A30EC6206",
        "name": "Layer"
      }
    },
    {
      "source": {
        "id": "169DCA44-F48B-5847-A1DA-563A30EC6206",
        "name": "Image"
      },
      "target": {
        "id": "98BFCFCC-25F2-5CC0-B917-D6204141EB49",
        "name": "Image"
      }
    }
  ]
}
