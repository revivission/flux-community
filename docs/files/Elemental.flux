{
  "fadeSeconds" : 0,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "EBA3DAB0-0CB0-47B0-8D9D-CEB7E05DE76E",
        "name" : "Image"
      },
      "target" : {
        "id" : "F0EB37AA-4E07-4778-9CE0-9FBC97CD2765",
        "name" : "Field Map"
      }
    },
    {
      "source" : {
        "id" : "F0EB37AA-4E07-4778-9CE0-9FBC97CD2765",
        "name" : "Image"
      },
      "target" : {
        "id" : "DB49065D-3208-45D8-906E-C963C815BF7B",
        "name" : "Field Map"
      }
    },
    {
      "source" : {
        "id" : "F0EB37AA-4E07-4778-9CE0-9FBC97CD2765",
        "name" : "Image"
      },
      "target" : {
        "id" : "AD1277FC-7E06-42A5-A15A-F71531228CE8",
        "name" : "Field Map"
      }
    },
    {
      "source" : {
        "id" : "F0EB37AA-4E07-4778-9CE0-9FBC97CD2765",
        "name" : "Image"
      },
      "target" : {
        "id" : "51D1DD02-F41B-4D76-A334-93EBD11F8E7E",
        "name" : "Field Map"
      }
    },
    {
      "source" : {
        "id" : "DB49065D-3208-45D8-906E-C963C815BF7B",
        "name" : "Image"
      },
      "target" : {
        "id" : "716694E4-04D3-4D73-97A0-D9DD5AA47825",
        "name" : "Base"
      }
    },
    {
      "source" : {
        "id" : "AD1277FC-7E06-42A5-A15A-F71531228CE8",
        "name" : "Image"
      },
      "target" : {
        "id" : "716694E4-04D3-4D73-97A0-D9DD5AA47825",
        "name" : "Layer"
      }
    },
    {
      "source" : {
        "id" : "716694E4-04D3-4D73-97A0-D9DD5AA47825",
        "name" : "Image"
      },
      "target" : {
        "id" : "51D1DD02-F41B-4D76-A334-93EBD11F8E7E",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "51D1DD02-F41B-4D76-A334-93EBD11F8E7E",
        "name" : "Image"
      },
      "target" : {
        "id" : "BE31108D-D91C-4A0B-A569-AA3E102821E6",
        "name" : "Image"
      }
    }
  ],
  "mappings" : [

  ],
  "patches" : [
    {
      "colors" : {

      },
      "id" : "EBA3DAB0-0CB0-47B0-8D9D-CEB7E05DE76E",
      "kind" : "Body Mask",
      "numbers" : {
        "Collision" : 1
      },
      "position" : [
        0,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "F0EB37AA-4E07-4778-9CE0-9FBC97CD2765",
      "kind" : "Four Elements",
      "numbers" : {
        "Earth" : 1,
        "Flow" : 1,
        "Heat" : 1,
        "Radius" : 0.24,
        "Wind" : 1
      },
      "position" : [
        275,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "DB49065D-3208-45D8-906E-C963C815BF7B",
      "kind" : "Sand",
      "numbers" : {
        "Feed" : 0.11,
        "Gesture" : 7,
        "Gravity" : 0.8,
        "Tilt" : 0
      },
      "position" : [
        575,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "AD1277FC-7E06-42A5-A15A-F71531228CE8",
      "kind" : "Volume Smoke",
      "numbers" : {
        "Cloud" : 0.56,
        "Gesture" : 7,
        "Lift" : 0.54,
        "Turbulence" : 0.72,
        "Yaw" : 0
      },
      "position" : [
        575,
        800
      ]
    },
    {
      "colors" : {

      },
      "id" : "716694E4-04D3-4D73-97A0-D9DD5AA47825",
      "kind" : "Blend",
      "numbers" : {
        "Mode" : 2,
        "Opacity" : 0.78
      },
      "position" : [
        878,
        20
      ]
    },
    {
      "colors" : {

      },
      "id" : "51D1DD02-F41B-4D76-A334-93EBD11F8E7E",
      "kind" : "Field Viewer",
      "numbers" : {
        "Opacity" : 0.66,
        "Spacing" : 36
      },
      "position" : [
        1160,
        30
      ]
    },
    {
      "colors" : {

      },
      "id" : "BE31108D-D91C-4A0B-A569-AA3E102821E6",
      "kind" : "Render",
      "numbers" : {
        "Glow" : 0.1
      },
      "position" : [
        1460,
        0
      ]
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "260C4C5A-9F73-4C13-93C9-555635A9E442",
      "label" : "Heat",
      "signal" : "number",
      "socket" : {
        "id" : "F0EB37AA-4E07-4778-9CE0-9FBC97CD2765",
        "name" : "Heat"
      }
    },
    {
      "direction" : "input",
      "id" : "F0146275-A748-4916-A5F5-B71EA79100BD",
      "label" : "Flow",
      "signal" : "number",
      "socket" : {
        "id" : "F0EB37AA-4E07-4778-9CE0-9FBC97CD2765",
        "name" : "Flow"
      }
    },
    {
      "direction" : "input",
      "id" : "D2CF340B-47C2-40E3-96DC-54385503406B",
      "label" : "Earth",
      "signal" : "number",
      "socket" : {
        "id" : "F0EB37AA-4E07-4778-9CE0-9FBC97CD2765",
        "name" : "Earth"
      }
    },
    {
      "direction" : "input",
      "id" : "9DAC4681-2F43-495E-8C8B-28E422620B8C",
      "label" : "Wind",
      "signal" : "number",
      "socket" : {
        "id" : "F0EB37AA-4E07-4778-9CE0-9FBC97CD2765",
        "name" : "Wind"
      }
    },
    {
      "direction" : "input",
      "id" : "99DDACF5-5920-4962-9821-A8E1C981E9C3",
      "label" : "Radius",
      "signal" : "number",
      "socket" : {
        "id" : "F0EB37AA-4E07-4778-9CE0-9FBC97CD2765",
        "name" : "Radius"
      }
    },
    {
      "direction" : "input",
      "id" : "5F39CFC3-69F2-459B-87AA-A945E3E032E5",
      "label" : "Gravity",
      "signal" : "number",
      "socket" : {
        "id" : "DB49065D-3208-45D8-906E-C963C815BF7B",
        "name" : "Gravity"
      }
    },
    {
      "direction" : "input",
      "id" : "560A1851-0CA1-49AF-8996-C21C43D1B068",
      "label" : "Feed",
      "signal" : "number",
      "socket" : {
        "id" : "DB49065D-3208-45D8-906E-C963C815BF7B",
        "name" : "Feed"
      }
    },
    {
      "direction" : "input",
      "id" : "613863E2-8F73-47FF-B398-FAA350291808",
      "label" : "Tilt",
      "signal" : "number",
      "socket" : {
        "id" : "DB49065D-3208-45D8-906E-C963C815BF7B",
        "name" : "Tilt"
      }
    },
    {
      "direction" : "input",
      "id" : "F55DDF08-1148-430B-ACF6-00E1C472B768",
      "label" : "Lift",
      "signal" : "number",
      "socket" : {
        "id" : "AD1277FC-7E06-42A5-A15A-F71531228CE8",
        "name" : "Lift"
      }
    },
    {
      "direction" : "input",
      "id" : "8AA99BDD-0BE8-4810-8F95-6FC9024C7DB3",
      "label" : "Cloud",
      "signal" : "number",
      "socket" : {
        "id" : "AD1277FC-7E06-42A5-A15A-F71531228CE8",
        "name" : "Cloud"
      }
    },
    {
      "direction" : "input",
      "id" : "1BFC8B44-C2E0-4C4C-98FF-A3B02B4A1D9B",
      "label" : "Yaw",
      "signal" : "number",
      "socket" : {
        "id" : "AD1277FC-7E06-42A5-A15A-F71531228CE8",
        "name" : "Yaw"
      }
    },
    {
      "direction" : "input",
      "id" : "9D9A7DA9-D02A-4D2F-B5C2-6972B3F288C6",
      "label" : "Opacity",
      "signal" : "number",
      "socket" : {
        "id" : "51D1DD02-F41B-4D76-A334-93EBD11F8E7E",
        "name" : "Opacity"
      }
    },
    {
      "direction" : "input",
      "id" : "D4B16B1E-14D7-4D63-AEA2-C0242F4934F4",
      "label" : "Reset",
      "signal" : "event",
      "socket" : {
        "id" : "DB49065D-3208-45D8-906E-C963C815BF7B",
        "name" : "Reset"
      }
    }
  ],
  "presets" : [
    {
      "id" : "4F1BE016-342C-4929-A03A-0A9EE83F2E3F",
      "name" : "Four corners",
      "values" : {
        "@1BFC8B44-C2E0-4C4C-98FF-A3B02B4A1D9B" : {
          "number" : {
            "_0" : 0
          }
        },
        "@260C4C5A-9F73-4C13-93C9-555635A9E442" : {
          "number" : {
            "_0" : 1
          }
        },
        "@560A1851-0CA1-49AF-8996-C21C43D1B068" : {
          "number" : {
            "_0" : 0.11
          }
        },
        "@5F39CFC3-69F2-459B-87AA-A945E3E032E5" : {
          "number" : {
            "_0" : 0.8
          }
        },
        "@613863E2-8F73-47FF-B398-FAA350291808" : {
          "number" : {
            "_0" : 0
          }
        },
        "@8AA99BDD-0BE8-4810-8F95-6FC9024C7DB3" : {
          "number" : {
            "_0" : 0.56
          }
        },
        "@99DDACF5-5920-4962-9821-A8E1C981E9C3" : {
          "number" : {
            "_0" : 0.24
          }
        },
        "@9D9A7DA9-D02A-4D2F-B5C2-6972B3F288C6" : {
          "number" : {
            "_0" : 0.66
          }
        },
        "@9DAC4681-2F43-495E-8C8B-28E422620B8C" : {
          "number" : {
            "_0" : 1
          }
        },
        "@D2CF340B-47C2-40E3-96DC-54385503406B" : {
          "number" : {
            "_0" : 1
          }
        },
        "@F0146275-A748-4916-A5F5-B71EA79100BD" : {
          "number" : {
            "_0" : 1
          }
        },
        "@F55DDF08-1148-430B-ACF6-00E1C472B768" : {
          "number" : {
            "_0" : 0.54
          }
        }
      }
    },
    {
      "id" : "E45F057D-338C-48DD-A4F3-91EFA78924BD",
      "name" : "Sandstorm",
      "values" : {
        "@1BFC8B44-C2E0-4C4C-98FF-A3B02B4A1D9B" : {
          "number" : {
            "_0" : 0
          }
        },
        "@260C4C5A-9F73-4C13-93C9-555635A9E442" : {
          "number" : {
            "_0" : 1
          }
        },
        "@560A1851-0CA1-49AF-8996-C21C43D1B068" : {
          "number" : {
            "_0" : 0.76
          }
        },
        "@5F39CFC3-69F2-459B-87AA-A945E3E032E5" : {
          "number" : {
            "_0" : 0.8
          }
        },
        "@613863E2-8F73-47FF-B398-FAA350291808" : {
          "number" : {
            "_0" : 0.61
          }
        },
        "@8AA99BDD-0BE8-4810-8F95-6FC9024C7DB3" : {
          "number" : {
            "_0" : 0.09
          }
        },
        "@99DDACF5-5920-4962-9821-A8E1C981E9C3" : {
          "number" : {
            "_0" : 0.24
          }
        },
        "@9D9A7DA9-D02A-4D2F-B5C2-6972B3F288C6" : {
          "number" : {
            "_0" : 0.66
          }
        },
        "@9DAC4681-2F43-495E-8C8B-28E422620B8C" : {
          "number" : {
            "_0" : 1
          }
        },
        "@D2CF340B-47C2-40E3-96DC-54385503406B" : {
          "number" : {
            "_0" : 1
          }
        },
        "@F0146275-A748-4916-A5F5-B71EA79100BD" : {
          "number" : {
            "_0" : 1
          }
        },
        "@F55DDF08-1148-430B-ACF6-00E1C472B768" : {
          "number" : {
            "_0" : 0.54
          }
        }
      }
    },
    {
      "id" : "DCEBF2E4-DAF4-4AD8-B936-B227DDC8D80A",
      "name" : "Atmosphere",
      "values" : {
        "@1BFC8B44-C2E0-4C4C-98FF-A3B02B4A1D9B" : {
          "number" : {
            "_0" : 35
          }
        },
        "@260C4C5A-9F73-4C13-93C9-555635A9E442" : {
          "number" : {
            "_0" : 1
          }
        },
        "@560A1851-0CA1-49AF-8996-C21C43D1B068" : {
          "number" : {
            "_0" : 0.11
          }
        },
        "@5F39CFC3-69F2-459B-87AA-A945E3E032E5" : {
          "number" : {
            "_0" : 0.8
          }
        },
        "@613863E2-8F73-47FF-B398-FAA350291808" : {
          "number" : {
            "_0" : 0
          }
        },
        "@8AA99BDD-0BE8-4810-8F95-6FC9024C7DB3" : {
          "number" : {
            "_0" : 1
          }
        },
        "@99DDACF5-5920-4962-9821-A8E1C981E9C3" : {
          "number" : {
            "_0" : 0.24
          }
        },
        "@9D9A7DA9-D02A-4D2F-B5C2-6972B3F288C6" : {
          "number" : {
            "_0" : 0.08
          }
        },
        "@9DAC4681-2F43-495E-8C8B-28E422620B8C" : {
          "number" : {
            "_0" : 1
          }
        },
        "@D2CF340B-47C2-40E3-96DC-54385503406B" : {
          "number" : {
            "_0" : 1
          }
        },
        "@F0146275-A748-4916-A5F5-B71EA79100BD" : {
          "number" : {
            "_0" : 1
          }
        },
        "@F55DDF08-1148-430B-ACF6-00E1C472B768" : {
          "number" : {
            "_0" : 0.86
          }
        }
      }
    }
  ],
  "version" : 9
}