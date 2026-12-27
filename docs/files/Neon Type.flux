{
  "patches": [
    {
      "id": "6F44DE72-27B4-5719-93B4-A972D26E901C",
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
      "id": "66C93ABF-3F49-503B-95D9-24AFB0267948",
      "kind": "LFO",
      "position": [
        10.0,
        385.0
      ],
      "numbers": {
        "Amplitude": 0.15000000596046448,
        "Frequency": 0.25,
        "Offset": 0.0,
        "Phase": 0.0
      },
      "colors": {}
    },
    {
      "id": "5BD3D827-6347-56AF-8571-E8735D9DF208",
      "kind": "Text",
      "position": [
        305.0,
        376.0
      ],
      "numbers": {
        "Size": 0.5
      },
      "text": "FLUX",
      "colors": {}
    },
    {
      "id": "5F0336BD-0E13-5595-B9D9-30DD38241C66",
      "kind": "Transform",
      "position": [
        300.0,
        15.0
      ],
      "numbers": {
        "Scale": 1.034999966621399,
        "Y": -0.02500000037252903
      },
      "colors": {}
    },
    {
      "id": "1D07DA52-0052-55A1-BA01-9280E5D74ABE",
      "kind": "Blend",
      "position": [
        585.0,
        225.0
      ],
      "numbers": {
        "Mode": 3.0,
        "Opacity": 1.0
      },
      "title": "Keep inside the letters",
      "colors": {}
    },
    {
      "id": "A409DEF0-6021-57DF-8C78-64E53B2D4F07",
      "kind": "Render",
      "position": [
        855.0,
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
        "id": "6F44DE72-27B4-5719-93B4-A972D26E901C",
        "name": "Image"
      },
      "target": {
        "id": "5F0336BD-0E13-5595-B9D9-30DD38241C66",
        "name": "Image"
      }
    },
    {
      "source": {
        "id": "66C93ABF-3F49-503B-95D9-24AFB0267948",
        "name": "Value"
      },
      "target": {
        "id": "5F0336BD-0E13-5595-B9D9-30DD38241C66",
        "name": "X"
      }
    },
    {
      "source": {
        "id": "5F0336BD-0E13-5595-B9D9-30DD38241C66",
        "name": "Image"
      },
      "target": {
        "id": "1D07DA52-0052-55A1-BA01-9280E5D74ABE",
        "name": "Base"
      }
    },
    {
      "source": {
        "id": "5BD3D827-6347-56AF-8571-E8735D9DF208",
        "name": "Image"
      },
      "target": {
        "id": "1D07DA52-0052-55A1-BA01-9280E5D74ABE",
        "name": "Layer"
      }
    },
    {
      "source": {
        "id": "1D07DA52-0052-55A1-BA01-9280E5D74ABE",
        "name": "Image"
      },
      "target": {
        "id": "A409DEF0-6021-57DF-8C78-64E53B2D4F07",
        "name": "Image"
      }
    }
  ],
  "ports": [
    {
      "id": "8663FDC8-C174-5D93-B934-D1DE2553654F",
      "label": "Speed",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "66C93ABF-3F49-503B-95D9-24AFB0267948",
        "name": "Frequency"
      }
    },
    {
      "id": "050EC70C-59A9-5B2B-8BCA-A7C019E2F301",
      "label": "Letter size",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "5BD3D827-6347-56AF-8571-E8735D9DF208",
        "name": "Size"
      }
    },
    {
      "id": "2624A595-6F5B-5BCF-B115-77187EB280F7",
      "label": "Sun size",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "6F44DE72-27B4-5719-93B4-A972D26E901C",
        "name": "Radius"
      }
    },
    {
      "id": "6DE07222-53FD-5D4B-B27D-D4678E379A73",
      "label": "Mask strength",
      "direction": "input",
      "signal": "number",
      "socket": {
        "id": "1D07DA52-0052-55A1-BA01-9280E5D74ABE",
        "name": "Opacity"
      }
    }
  ],
  "presets": [],
  "mappings": [],
  "fadeSeconds": 0.0,
  "library": [],
  "surface": {
    "title": "Neon Type",
    "instructions": "Watch the sunset move inside the letters. Change Letter size, then open Text in the Editor and replace FLUX with a short word.",
    "widgets": [
      {
        "id": "F06EFF5B-2AAC-52B9-A484-2E4C8857ABC0",
        "kind": "Slider",
        "name": "Speed",
        "port": "8663FDC8-C174-5D93-B934-D1DE2553654F"
      },
      {
        "id": "D97E643A-B62B-5905-B3F2-10B31A1CC523",
        "kind": "Slider",
        "name": "Letter size",
        "port": "050EC70C-59A9-5B2B-8BCA-A7C019E2F301"
      },
      {
        "id": "1A4A5C38-792B-53B9-9C57-32A8273B012C",
        "kind": "Slider",
        "name": "Sun size",
        "port": "2624A595-6F5B-5BCF-B115-77187EB280F7"
      },
      {
        "id": "BD6B5352-85FB-54DC-A8ED-6D1A044A7FC6",
        "kind": "Slider",
        "name": "Mask strength",
        "port": "6DE07222-53FD-5D4B-B27D-D4678E379A73"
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
