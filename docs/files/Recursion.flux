{
  "fadeSeconds" : 0.6,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "55CE4F4A-A783-4064-8E9C-66DEDC861ABC",
        "name" : "Image"
      },
      "target" : {
        "id" : "7366F31C-6354-4337-A037-538310F566C9",
        "name" : "Base"
      }
    },
    {
      "source" : {
        "id" : "84267943-6695-46CF-814E-DE83CD127568",
        "name" : "Image"
      },
      "target" : {
        "id" : "7366F31C-6354-4337-A037-538310F566C9",
        "name" : "Layer"
      }
    },
    {
      "source" : {
        "id" : "7366F31C-6354-4337-A037-538310F566C9",
        "name" : "Image"
      },
      "target" : {
        "id" : "653EB3A9-8783-416C-BF70-55DC6A20C5A0",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "653EB3A9-8783-416C-BF70-55DC6A20C5A0",
        "name" : "Image"
      },
      "target" : {
        "id" : "2E75291F-2B49-40E7-984D-F773BC7D9353",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "043AF7B9-6656-4B8E-A811-7B499183A3D9",
        "name" : "Value"
      },
      "target" : {
        "id" : "2648F716-0710-4A67-8470-45F531CB7530",
        "name" : "A"
      }
    },
    {
      "source" : {
        "id" : "2648F716-0710-4A67-8470-45F531CB7530",
        "name" : "Value"
      },
      "target" : {
        "id" : "2E75291F-2B49-40E7-984D-F773BC7D9353",
        "name" : "Turn"
      }
    },
    {
      "source" : {
        "id" : "2E75291F-2B49-40E7-984D-F773BC7D9353",
        "name" : "Image"
      },
      "target" : {
        "id" : "BC43E953-3AD8-4149-A93E-3EF70B24AB7D",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "2E75291F-2B49-40E7-984D-F773BC7D9353",
        "name" : "Image"
      },
      "target" : {
        "id" : "62FE9ECA-2968-4B9B-94E7-39CADA495138",
        "name" : "A"
      }
    },
    {
      "source" : {
        "id" : "BC43E953-3AD8-4149-A93E-3EF70B24AB7D",
        "name" : "Image"
      },
      "target" : {
        "id" : "62FE9ECA-2968-4B9B-94E7-39CADA495138",
        "name" : "B"
      }
    },
    {
      "source" : {
        "id" : "62FE9ECA-2968-4B9B-94E7-39CADA495138",
        "name" : "Image"
      },
      "target" : {
        "id" : "4ED2BCDF-4069-4D2B-B3B3-EE9033011BDB",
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
      "id" : "55CE4F4A-A783-4064-8E9C-66DEDC861ABC",
      "kind" : "Movie Player",
      "media" : {
        "duration" : 9.558333333333334,
        "fps" : 59.3303108215332,
        "path" : "Media\/Continuum.mov"
      },
      "numbers" : {
        "Beats" : 16,
        "Fit" : 1,
        "Position" : 0,
        "Speed" : 1
      },
      "position" : [
        0,
        0
      ],
      "title" : "Continuum.mov"
    },
    {
      "colors" : {

      },
      "id" : "84267943-6695-46CF-814E-DE83CD127568",
      "kind" : "Scene Input",
      "numbers" : {

      },
      "position" : [
        0,
        500
      ]
    },
    {
      "colors" : {

      },
      "id" : "7366F31C-6354-4337-A037-538310F566C9",
      "kind" : "Blend",
      "numbers" : {
        "Mode" : 2,
        "Opacity" : 0.25
      },
      "position" : [
        255,
        240
      ]
    },
    {
      "colors" : {

      },
      "id" : "043AF7B9-6656-4B8E-A811-7B499183A3D9",
      "kind" : "LFO",
      "numbers" : {
        "Amplitude" : 0.92,
        "Frequency" : 0.045,
        "Offset" : 0
      },
      "position" : [
        500,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "2648F716-0710-4A67-8470-45F531CB7530",
      "kind" : "Multiply",
      "numbers" : {
        "B" : 2.3
      },
      "position" : [
        750,
        50
      ]
    },
    {
      "colors" : {

      },
      "id" : "653EB3A9-8783-416C-BF70-55DC6A20C5A0",
      "kind" : "Transform",
      "numbers" : {
        "Scale" : 0.63
      },
      "position" : [
        500,
        295
      ]
    },
    {
      "colors" : {

      },
      "id" : "2E75291F-2B49-40E7-984D-F773BC7D9353",
      "kind" : "Feedback",
      "numbers" : {
        "Keep" : 0.985,
        "Scale" : 1.041
      },
      "position" : [
        995,
        250
      ]
    },
    {
      "colors" : {

      },
      "id" : "BC43E953-3AD8-4149-A93E-3EF70B24AB7D",
      "kind" : "Kaleidoscope",
      "numbers" : {
        "Angle" : 90,
        "Slices" : 6
      },
      "position" : [
        1240,
        30
      ]
    },
    {
      "colors" : {

      },
      "id" : "62FE9ECA-2968-4B9B-94E7-39CADA495138",
      "kind" : "Media Mix",
      "numbers" : {
        "Mix" : 0.27
      },
      "position" : [
        1485,
        185
      ]
    },
    {
      "colors" : {

      },
      "id" : "4ED2BCDF-4069-4D2B-B3B3-EE9033011BDB",
      "kind" : "Render",
      "numbers" : {
        "Glow" : 0.12
      },
      "position" : [
        1730,
        255
      ]
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "DF2F941B-517B-4AFB-8CF8-A83145491280",
      "label" : "Prism",
      "signal" : "number",
      "socket" : {
        "id" : "62FE9ECA-2968-4B9B-94E7-39CADA495138",
        "name" : "Mix"
      }
    },
    {
      "direction" : "input",
      "id" : "C4582E55-85D1-45F5-8443-BCCB7D652075",
      "label" : "Aperture",
      "signal" : "number",
      "socket" : {
        "id" : "653EB3A9-8783-416C-BF70-55DC6A20C5A0",
        "name" : "Scale"
      }
    },
    {
      "direction" : "input",
      "id" : "8CC1988F-0EB4-4F39-8031-C967F2918573",
      "label" : "Cascade",
      "signal" : "number",
      "socket" : {
        "id" : "7366F31C-6354-4337-A037-538310F566C9",
        "name" : "Opacity"
      }
    },
    {
      "direction" : "input",
      "id" : "FF50296A-5C9B-4544-A9CE-BA1E62405D43",
      "label" : "Speed",
      "signal" : "number",
      "socket" : {
        "id" : "55CE4F4A-A783-4064-8E9C-66DEDC861ABC",
        "name" : "Speed"
      }
    },
    {
      "direction" : "input",
      "id" : "C767F6D3-FEB6-47F3-ABEE-FCF642798F3A",
      "label" : "Seek",
      "signal" : "number",
      "socket" : {
        "id" : "55CE4F4A-A783-4064-8E9C-66DEDC861ABC",
        "name" : "Position"
      }
    },
    {
      "direction" : "input",
      "id" : "993E04B6-309E-4950-9560-12D1CACBC9BE",
      "label" : "Restart",
      "signal" : "event",
      "socket" : {
        "id" : "55CE4F4A-A783-4064-8E9C-66DEDC861ABC",
        "name" : "Trigger"
      }
    },
    {
      "direction" : "output",
      "id" : "0B6B86AC-1C65-482D-99B7-0E3AB0BF658E",
      "label" : "Loop end",
      "signal" : "event",
      "socket" : {
        "id" : "55CE4F4A-A783-4064-8E9C-66DEDC861ABC",
        "name" : "Finished"
      }
    }
  ],
  "presets" : [
    {
      "id" : "9EAB3826-F06E-4243-85EE-31FAE3687AA6",
      "name" : "Portal",
      "values" : {
        "@8CC1988F-0EB4-4F39-8031-C967F2918573" : {
          "number" : {
            "_0" : 0.25
          }
        },
        "@C4582E55-85D1-45F5-8443-BCCB7D652075" : {
          "number" : {
            "_0" : 0.63
          }
        },
        "@C767F6D3-FEB6-47F3-ABEE-FCF642798F3A" : {
          "number" : {
            "_0" : 0
          }
        },
        "@DF2F941B-517B-4AFB-8CF8-A83145491280" : {
          "number" : {
            "_0" : 0.27
          }
        },
        "@FF50296A-5C9B-4544-A9CE-BA1E62405D43" : {
          "number" : {
            "_0" : 1
          }
        }
      }
    },
    {
      "id" : "6CB33821-D21E-40F2-A415-D9AE40A53AD0",
      "name" : "Crystal",
      "values" : {
        "@8CC1988F-0EB4-4F39-8031-C967F2918573" : {
          "number" : {
            "_0" : 0.25
          }
        },
        "@C4582E55-85D1-45F5-8443-BCCB7D652075" : {
          "number" : {
            "_0" : 0.48
          }
        },
        "@C767F6D3-FEB6-47F3-ABEE-FCF642798F3A" : {
          "number" : {
            "_0" : 0
          }
        },
        "@DF2F941B-517B-4AFB-8CF8-A83145491280" : {
          "number" : {
            "_0" : 0.94
          }
        },
        "@FF50296A-5C9B-4544-A9CE-BA1E62405D43" : {
          "number" : {
            "_0" : 1
          }
        }
      }
    },
    {
      "id" : "34F74499-FED0-428A-9ECA-2EDCA2CA1193",
      "name" : "Reverse",
      "values" : {
        "@8CC1988F-0EB4-4F39-8031-C967F2918573" : {
          "number" : {
            "_0" : 0.25
          }
        },
        "@C4582E55-85D1-45F5-8443-BCCB7D652075" : {
          "number" : {
            "_0" : 0.79
          }
        },
        "@C767F6D3-FEB6-47F3-ABEE-FCF642798F3A" : {
          "number" : {
            "_0" : 0
          }
        },
        "@DF2F941B-517B-4AFB-8CF8-A83145491280" : {
          "number" : {
            "_0" : 0.16
          }
        },
        "@FF50296A-5C9B-4544-A9CE-BA1E62405D43" : {
          "number" : {
            "_0" : -1
          }
        }
      }
    }
  ],
  "version" : 6
}