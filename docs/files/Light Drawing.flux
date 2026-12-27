{
  "version": 9,
  "patches": [
    {
      "colors": {},
      "id": "3E16BBE3-862C-5C5E-8884-79155CD45585",
      "kind": "Body Mask",
      "numbers": {
        "Thickness": 0.035,
        "Collision": 0
      },
      "position": [
        0,
        30
      ]
    },
    {
      "colors": {},
      "id": "662044AA-FAA7-56FB-B082-E1F28E25972F",
      "kind": "Bloom",
      "numbers": {
        "Intensity": 1.2,
        "Radius": 10
      },
      "position": [
        310,
        30
      ]
    },
    {
      "colors": {},
      "id": "F752692D-87D8-5125-A48D-7E1B93D8644C",
      "kind": "Render",
      "numbers": {
        "Glow": 0.14
      },
      "position": [
        620,
        30
      ]
    }
  ],
  "ports": [
    {
      "id": "BF7FCDE3-12C8-4575-8B9E-5F7A7520446D",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "3E16BBE3-862C-5C5E-8884-79155CD45585",
        "name": "Thickness"
      },
      "label": "Thickness"
    },
    {
      "id": "6E52320A-3D51-4F1E-8881-4C2F6C3AA24E",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "662044AA-FAA7-56FB-B082-E1F28E25972F",
        "name": "Intensity"
      },
      "label": "Intensity"
    }
  ],
  "links": [
    {
      "source": {
        "id": "3E16BBE3-862C-5C5E-8884-79155CD45585",
        "name": "Image"
      },
      "target": {
        "id": "662044AA-FAA7-56FB-B082-E1F28E25972F",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "662044AA-FAA7-56FB-B082-E1F28E25972F",
        "name": "Image"
      },
      "target": {
        "id": "F752692D-87D8-5125-A48D-7E1B93D8644C",
        "name": "Image"
      }
    }
  ],
  "mappings": [],
  "library": [],
  "presets": [],
  "fadeSeconds": 0
}
