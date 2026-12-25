{
  "version": 2,
  "patches": [
    {
      "id": "C26B8EFA-9543-54B3-9562-534C84E4EC8E",
      "kind": "Time",
      "position": [
        0,
        20
      ],
      "numbers": {},
      "colors": {}
    },
    {
      "id": "F8F75021-B4C1-5244-BD6C-FF25270C46C3",
      "kind": "Multiply",
      "position": [
        220,
        325
      ],
      "numbers": {
        "B": 10
      },
      "colors": {}
    },
    {
      "id": "DFAF41B5-EA50-574B-A8F4-EC53428002FE",
      "kind": "Gradient",
      "position": [
        250,
        35
      ],
      "numbers": {
        "Style": 2,
        "Angle": -20
      },
      "colors": {}
    },
    {
      "id": "189085C6-ADAB-54D9-9476-D8D3EE39FC93",
      "kind": "Kaleidoscope",
      "position": [
        510,
        145
      ],
      "numbers": {
        "Slices": 8
      },
      "colors": {}
    },
    {
      "id": "71056399-6570-5BC1-9977-17936F812BF9",
      "kind": "Bloom",
      "position": [
        760,
        190
      ],
      "numbers": {
        "Radius": 28,
        "Intensity": 0.28
      },
      "colors": {}
    },
    {
      "id": "55E41419-9FA4-5055-B05A-35F5A53FF5F8",
      "kind": "Render",
      "position": [
        1000,
        245
      ],
      "numbers": {},
      "colors": {}
    }
  ],
  "links": [
    {
      "source": {
        "id": "C26B8EFA-9543-54B3-9562-534C84E4EC8E",
        "name": "Seconds"
      },
      "target": {
        "id": "DFAF41B5-EA50-574B-A8F4-EC53428002FE",
        "name": "Phase"
      }
    },
    {
      "source": {
        "id": "C26B8EFA-9543-54B3-9562-534C84E4EC8E",
        "name": "Seconds"
      },
      "target": {
        "id": "F8F75021-B4C1-5244-BD6C-FF25270C46C3",
        "name": "A"
      }
    },
    {
      "source": {
        "id": "F8F75021-B4C1-5244-BD6C-FF25270C46C3",
        "name": "Value"
      },
      "target": {
        "id": "189085C6-ADAB-54D9-9476-D8D3EE39FC93",
        "name": "Angle"
      }
    },
    {
      "source": {
        "id": "DFAF41B5-EA50-574B-A8F4-EC53428002FE",
        "name": "Image"
      },
      "target": {
        "id": "189085C6-ADAB-54D9-9476-D8D3EE39FC93",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "189085C6-ADAB-54D9-9476-D8D3EE39FC93",
        "name": "Image"
      },
      "target": {
        "id": "71056399-6570-5BC1-9977-17936F812BF9",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "71056399-6570-5BC1-9977-17936F812BF9",
        "name": "Image"
      },
      "target": {
        "id": "55E41419-9FA4-5055-B05A-35F5A53FF5F8",
        "name": "Image"
      }
    }
  ]
}
