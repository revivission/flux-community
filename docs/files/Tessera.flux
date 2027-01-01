{
  "fadeSeconds" : 0,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "311B439C-05DB-496E-A3D1-5FE0F3A1C7F7",
        "name" : "Seconds"
      },
      "target" : {
        "id" : "34DF9D37-556E-42B8-9324-2A2757E08BF1",
        "name" : "Phase"
      }
    },
    {
      "source" : {
        "id" : "34DF9D37-556E-42B8-9324-2A2757E08BF1",
        "name" : "Image"
      },
      "target" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Mask"
      },
      "target" : {
        "id" : "4C17D6E5-D375-4024-ADDE-775B1BD1B8A1",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Image"
      },
      "target" : {
        "id" : "CD88F197-B0EE-4857-A685-2669310408CD",
        "name" : "Base"
      }
    },
    {
      "source" : {
        "id" : "4C17D6E5-D375-4024-ADDE-775B1BD1B8A1",
        "name" : "Image"
      },
      "target" : {
        "id" : "CD88F197-B0EE-4857-A685-2669310408CD",
        "name" : "Layer"
      }
    },
    {
      "source" : {
        "id" : "CD88F197-B0EE-4857-A685-2669310408CD",
        "name" : "Image"
      },
      "target" : {
        "id" : "D925BE03-359B-4697-8108-F129674192D8",
        "name" : "Image"
      }
    }
  ],
  "mappings" : [
    {
      "high" : 180,
      "low" : -180,
      "source" : {
        "cc" : {
          "channel" : 1,
          "number" : 16
        }
      },
      "target" : "506F0AEC-6F69-43BA-A82C-A005147B42F5"
    }
  ],
  "minimumReaderBuild" : 36,
  "patches" : [
    {
      "colors" : {

      },
      "id" : "311B439C-05DB-496E-A3D1-5FE0F3A1C7F7",
      "kind" : "Time",
      "numbers" : {

      },
      "position" : [
        0,
        0
      ],
      "title" : "Clock"
    },
    {
      "colors" : {
        "End" : {
          "a" : 1,
          "b" : 0.18,
          "g" : 0.32,
          "r" : 1
        },
        "Start" : {
          "a" : 1,
          "b" : 0.41,
          "g" : 0.26,
          "r" : 0.02
        }
      },
      "id" : "34DF9D37-556E-42B8-9324-2A2757E08BF1",
      "kind" : "Gradient",
      "numbers" : {
        "Style" : 2
      },
      "position" : [
        300,
        0
      ],
      "title" : "Replace with any image"
    },
    {
      "colors" : {
        "Accent" : {
          "a" : 1,
          "b" : 0.79,
          "g" : 0.87,
          "r" : 0.06
        },
        "Background" : {
          "a" : 1,
          "b" : 0.06,
          "g" : 0.023,
          "r" : 0.013
        },
        "Color" : {
          "a" : 1,
          "b" : 0.39,
          "g" : 0.22,
          "r" : 0.04
        },
        "Ink" : {
          "a" : 1,
          "b" : 0.43,
          "g" : 0.79,
          "r" : 1
        }
      },
      "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
      "kind" : "Hyperbolic Geometry",
      "numbers" : {
        "Border" : 1.45,
        "Direction" : 27,
        "Fade" : 0.055,
        "Pause" : 0,
        "Reflection" : 1,
        "Rotation" : 0,
        "Sides" : 7,
        "Source mix" : 0.19,
        "Speed" : 0.24,
        "Tile angle" : 0,
        "Touch" : 1,
        "Valence" : 3
      },
      "position" : [
        600,
        0
      ],
      "title" : "Enamel disk"
    },
    {
      "colors" : {

      },
      "id" : "4C17D6E5-D375-4024-ADDE-775B1BD1B8A1",
      "kind" : "Bloom",
      "numbers" : {
        "Intensity" : 1.25,
        "Radius" : 12
      },
      "position" : [
        900,
        350
      ],
      "title" : "Boundaries only"
    },
    {
      "colors" : {

      },
      "id" : "CD88F197-B0EE-4857-A685-2669310408CD",
      "kind" : "Blend",
      "numbers" : {
        "Mode" : 1,
        "Opacity" : 0.25
      },
      "position" : [
        1200,
        0
      ],
      "title" : "Gilding"
    },
    {
      "colors" : {

      },
      "id" : "D925BE03-359B-4697-8108-F129674192D8",
      "kind" : "Render",
      "numbers" : {
        "Glow" : 0
      },
      "position" : [
        1500,
        0
      ],
      "title" : "Tessera"
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "376A038C-8AD0-42E2-914B-A513E38805E6",
      "label" : "Speed",
      "signal" : "number",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Speed"
      }
    },
    {
      "direction" : "input",
      "id" : "0247C113-96C6-4A83-90BF-51014B964879",
      "label" : "Direction",
      "signal" : "number",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Direction"
      }
    },
    {
      "direction" : "input",
      "id" : "506F0AEC-6F69-43BA-A82C-A005147B42F5",
      "label" : "Rotation",
      "signal" : "number",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Rotation"
      }
    },
    {
      "direction" : "input",
      "id" : "74EF9270-EA76-45E0-BABD-797D5664DA18",
      "label" : "Pause",
      "signal" : "number",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Pause"
      }
    },
    {
      "direction" : "input",
      "id" : "AF164B68-2AE9-4D6D-BEB9-5306AF7CAB21",
      "label" : "Reset",
      "signal" : "event",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Reset"
      }
    },
    {
      "direction" : "input",
      "id" : "78DE84AF-769B-4360-834F-4F316C98FA7A",
      "label" : "Sides",
      "signal" : "number",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Sides"
      }
    },
    {
      "direction" : "input",
      "id" : "4CA39FA3-719D-4FC0-9F32-C1F880F5BFFF",
      "label" : "Valence",
      "signal" : "number",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Valence"
      }
    },
    {
      "direction" : "input",
      "id" : "33B1B194-3C5B-4A85-B8F4-1E04A4B2601F",
      "label" : "Border",
      "signal" : "number",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Border"
      }
    },
    {
      "direction" : "input",
      "id" : "74D2EBD9-6A0C-496E-AD55-489CF282C6B5",
      "label" : "Source mix",
      "signal" : "number",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Source mix"
      }
    },
    {
      "direction" : "input",
      "id" : "1C6AA87F-010A-483D-A5FE-C8165AE2D7A0",
      "label" : "Tile angle",
      "signal" : "number",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Tile angle"
      }
    },
    {
      "direction" : "input",
      "id" : "9FDB5CA1-560A-4449-8B25-C0AA969A3FE7",
      "label" : "Reflection",
      "signal" : "number",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Reflection"
      }
    },
    {
      "direction" : "input",
      "id" : "C6A4ABC2-9C48-4943-821C-538A3F931642",
      "label" : "Fade",
      "signal" : "number",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Fade"
      }
    },
    {
      "direction" : "input",
      "id" : "1785C1E3-458F-4503-B1DA-7B1C322D13BD",
      "label" : "Touch",
      "signal" : "number",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Touch"
      }
    },
    {
      "direction" : "input",
      "id" : "89F20615-2F68-4F3D-A421-4E383527B1EC",
      "label" : "Color",
      "signal" : "color",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Color"
      }
    },
    {
      "direction" : "input",
      "id" : "038EFFE2-22C5-44B7-91D4-E33D7A84700F",
      "label" : "Accent",
      "signal" : "color",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Accent"
      }
    },
    {
      "direction" : "input",
      "id" : "3D3318EE-CD5D-4AF4-B834-F9851F64698A",
      "label" : "Ink",
      "signal" : "color",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Ink"
      }
    },
    {
      "direction" : "input",
      "id" : "070B3B5E-7314-4A0E-9163-711FADDE0588",
      "label" : "Background",
      "signal" : "color",
      "socket" : {
        "id" : "9CF1BC7E-4C2A-4D0F-B7F7-97D94CAC1AB1",
        "name" : "Background"
      }
    },
    {
      "direction" : "input",
      "id" : "C4F365D5-C63A-4E69-9251-48F698B83635",
      "label" : "Edge glow",
      "signal" : "number",
      "socket" : {
        "id" : "CD88F197-B0EE-4857-A685-2669310408CD",
        "name" : "Opacity"
      }
    },
    {
      "direction" : "input",
      "id" : "C86A18C2-5C09-48A2-8D91-6DA521F0D732",
      "label" : "Source A",
      "signal" : "color",
      "socket" : {
        "id" : "34DF9D37-556E-42B8-9324-2A2757E08BF1",
        "name" : "Start"
      }
    },
    {
      "direction" : "input",
      "id" : "AAB2ADE5-B134-4CC7-B3C6-25841C176A9A",
      "label" : "Source B",
      "signal" : "color",
      "socket" : {
        "id" : "34DF9D37-556E-42B8-9324-2A2757E08BF1",
        "name" : "End"
      }
    }
  ],
  "presets" : [
    {
      "id" : "22C5263A-AAF2-4ED8-A9BC-6368F501BC07",
      "name" : "Heptagons · 7,3",
      "values" : {
        "@0247C113-96C6-4A83-90BF-51014B964879" : {
          "number" : {
            "_0" : 27
          }
        },
        "@038EFFE2-22C5-44B7-91D4-E33D7A84700F" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.79,
              "g" : 0.87,
              "r" : 0.06
            }
          }
        },
        "@070B3B5E-7314-4A0E-9163-711FADDE0588" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.06,
              "g" : 0.023,
              "r" : 0.013
            }
          }
        },
        "@1785C1E3-458F-4503-B1DA-7B1C322D13BD" : {
          "number" : {
            "_0" : 1
          }
        },
        "@1C6AA87F-010A-483D-A5FE-C8165AE2D7A0" : {
          "number" : {
            "_0" : 0
          }
        },
        "@33B1B194-3C5B-4A85-B8F4-1E04A4B2601F" : {
          "number" : {
            "_0" : 1.45
          }
        },
        "@376A038C-8AD0-42E2-914B-A513E38805E6" : {
          "number" : {
            "_0" : 0.24
          }
        },
        "@3D3318EE-CD5D-4AF4-B834-F9851F64698A" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.43,
              "g" : 0.79,
              "r" : 1
            }
          }
        },
        "@4CA39FA3-719D-4FC0-9F32-C1F880F5BFFF" : {
          "number" : {
            "_0" : 3
          }
        },
        "@506F0AEC-6F69-43BA-A82C-A005147B42F5" : {
          "number" : {
            "_0" : 0
          }
        },
        "@74D2EBD9-6A0C-496E-AD55-489CF282C6B5" : {
          "number" : {
            "_0" : 0.19
          }
        },
        "@74EF9270-EA76-45E0-BABD-797D5664DA18" : {
          "number" : {
            "_0" : 0
          }
        },
        "@78DE84AF-769B-4360-834F-4F316C98FA7A" : {
          "number" : {
            "_0" : 7
          }
        },
        "@89F20615-2F68-4F3D-A421-4E383527B1EC" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.39,
              "g" : 0.22,
              "r" : 0.04
            }
          }
        },
        "@9FDB5CA1-560A-4449-8B25-C0AA969A3FE7" : {
          "number" : {
            "_0" : 1
          }
        },
        "@AAB2ADE5-B134-4CC7-B3C6-25841C176A9A" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.18,
              "g" : 0.32,
              "r" : 1
            }
          }
        },
        "@C4F365D5-C63A-4E69-9251-48F698B83635" : {
          "number" : {
            "_0" : 0.25
          }
        },
        "@C6A4ABC2-9C48-4943-821C-538A3F931642" : {
          "number" : {
            "_0" : 0.055
          }
        },
        "@C86A18C2-5C09-48A2-8D91-6DA521F0D732" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.41,
              "g" : 0.26,
              "r" : 0.02
            }
          }
        }
      }
    },
    {
      "id" : "4F58D26D-5F8F-4A13-8C65-0563ACBDE48C",
      "name" : "Squares · 4,5",
      "values" : {
        "@0247C113-96C6-4A83-90BF-51014B964879" : {
          "number" : {
            "_0" : -32
          }
        },
        "@038EFFE2-22C5-44B7-91D4-E33D7A84700F" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.79,
              "g" : 0.87,
              "r" : 0.06
            }
          }
        },
        "@070B3B5E-7314-4A0E-9163-711FADDE0588" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.06,
              "g" : 0.023,
              "r" : 0.013
            }
          }
        },
        "@1785C1E3-458F-4503-B1DA-7B1C322D13BD" : {
          "number" : {
            "_0" : 1
          }
        },
        "@1C6AA87F-010A-483D-A5FE-C8165AE2D7A0" : {
          "number" : {
            "_0" : 0
          }
        },
        "@33B1B194-3C5B-4A85-B8F4-1E04A4B2601F" : {
          "number" : {
            "_0" : 2.2
          }
        },
        "@376A038C-8AD0-42E2-914B-A513E38805E6" : {
          "number" : {
            "_0" : 0.24
          }
        },
        "@3D3318EE-CD5D-4AF4-B834-F9851F64698A" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.43,
              "g" : 0.79,
              "r" : 1
            }
          }
        },
        "@4CA39FA3-719D-4FC0-9F32-C1F880F5BFFF" : {
          "number" : {
            "_0" : 5
          }
        },
        "@506F0AEC-6F69-43BA-A82C-A005147B42F5" : {
          "number" : {
            "_0" : 15
          }
        },
        "@74D2EBD9-6A0C-496E-AD55-489CF282C6B5" : {
          "number" : {
            "_0" : 0.45
          }
        },
        "@74EF9270-EA76-45E0-BABD-797D5664DA18" : {
          "number" : {
            "_0" : 0
          }
        },
        "@78DE84AF-769B-4360-834F-4F316C98FA7A" : {
          "number" : {
            "_0" : 4
          }
        },
        "@89F20615-2F68-4F3D-A421-4E383527B1EC" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.39,
              "g" : 0.22,
              "r" : 0.04
            }
          }
        },
        "@9FDB5CA1-560A-4449-8B25-C0AA969A3FE7" : {
          "number" : {
            "_0" : 1
          }
        },
        "@AAB2ADE5-B134-4CC7-B3C6-25841C176A9A" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.18,
              "g" : 0.32,
              "r" : 1
            }
          }
        },
        "@C4F365D5-C63A-4E69-9251-48F698B83635" : {
          "number" : {
            "_0" : 0.25
          }
        },
        "@C6A4ABC2-9C48-4943-821C-538A3F931642" : {
          "number" : {
            "_0" : 0.055
          }
        },
        "@C86A18C2-5C09-48A2-8D91-6DA521F0D732" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.41,
              "g" : 0.26,
              "r" : 0.02
            }
          }
        }
      }
    },
    {
      "id" : "026D070F-C088-48E3-8F2F-6C2F91A1FA8E",
      "name" : "Pentagons · 5,4",
      "values" : {
        "@0247C113-96C6-4A83-90BF-51014B964879" : {
          "number" : {
            "_0" : 27
          }
        },
        "@038EFFE2-22C5-44B7-91D4-E33D7A84700F" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.79,
              "g" : 0.87,
              "r" : 0.06
            }
          }
        },
        "@070B3B5E-7314-4A0E-9163-711FADDE0588" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.06,
              "g" : 0.023,
              "r" : 0.013
            }
          }
        },
        "@1785C1E3-458F-4503-B1DA-7B1C322D13BD" : {
          "number" : {
            "_0" : 1
          }
        },
        "@1C6AA87F-010A-483D-A5FE-C8165AE2D7A0" : {
          "number" : {
            "_0" : 0
          }
        },
        "@33B1B194-3C5B-4A85-B8F4-1E04A4B2601F" : {
          "number" : {
            "_0" : 1.45
          }
        },
        "@376A038C-8AD0-42E2-914B-A513E38805E6" : {
          "number" : {
            "_0" : -0.16
          }
        },
        "@3D3318EE-CD5D-4AF4-B834-F9851F64698A" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.43,
              "g" : 0.79,
              "r" : 1
            }
          }
        },
        "@4CA39FA3-719D-4FC0-9F32-C1F880F5BFFF" : {
          "number" : {
            "_0" : 4
          }
        },
        "@506F0AEC-6F69-43BA-A82C-A005147B42F5" : {
          "number" : {
            "_0" : 0
          }
        },
        "@74D2EBD9-6A0C-496E-AD55-489CF282C6B5" : {
          "number" : {
            "_0" : 0
          }
        },
        "@74EF9270-EA76-45E0-BABD-797D5664DA18" : {
          "number" : {
            "_0" : 0
          }
        },
        "@78DE84AF-769B-4360-834F-4F316C98FA7A" : {
          "number" : {
            "_0" : 5
          }
        },
        "@89F20615-2F68-4F3D-A421-4E383527B1EC" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.39,
              "g" : 0.22,
              "r" : 0.04
            }
          }
        },
        "@9FDB5CA1-560A-4449-8B25-C0AA969A3FE7" : {
          "number" : {
            "_0" : 0
          }
        },
        "@AAB2ADE5-B134-4CC7-B3C6-25841C176A9A" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.18,
              "g" : 0.32,
              "r" : 1
            }
          }
        },
        "@C4F365D5-C63A-4E69-9251-48F698B83635" : {
          "number" : {
            "_0" : 0.1
          }
        },
        "@C6A4ABC2-9C48-4943-821C-538A3F931642" : {
          "number" : {
            "_0" : 0.055
          }
        },
        "@C86A18C2-5C09-48A2-8D91-6DA521F0D732" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.41,
              "g" : 0.26,
              "r" : 0.02
            }
          }
        }
      }
    },
    {
      "id" : "6EA79CE8-3F2F-4591-84A7-1F28C934C08B",
      "name" : "Triangles · 3,7",
      "values" : {
        "@0247C113-96C6-4A83-90BF-51014B964879" : {
          "number" : {
            "_0" : 27
          }
        },
        "@038EFFE2-22C5-44B7-91D4-E33D7A84700F" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.79,
              "g" : 0.87,
              "r" : 0.06
            }
          }
        },
        "@070B3B5E-7314-4A0E-9163-711FADDE0588" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.06,
              "g" : 0.023,
              "r" : 0.013
            }
          }
        },
        "@1785C1E3-458F-4503-B1DA-7B1C322D13BD" : {
          "number" : {
            "_0" : 1
          }
        },
        "@1C6AA87F-010A-483D-A5FE-C8165AE2D7A0" : {
          "number" : {
            "_0" : 90
          }
        },
        "@33B1B194-3C5B-4A85-B8F4-1E04A4B2601F" : {
          "number" : {
            "_0" : 1
          }
        },
        "@376A038C-8AD0-42E2-914B-A513E38805E6" : {
          "number" : {
            "_0" : 0.18
          }
        },
        "@3D3318EE-CD5D-4AF4-B834-F9851F64698A" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.43,
              "g" : 0.79,
              "r" : 1
            }
          }
        },
        "@4CA39FA3-719D-4FC0-9F32-C1F880F5BFFF" : {
          "number" : {
            "_0" : 7
          }
        },
        "@506F0AEC-6F69-43BA-A82C-A005147B42F5" : {
          "number" : {
            "_0" : 30
          }
        },
        "@74D2EBD9-6A0C-496E-AD55-489CF282C6B5" : {
          "number" : {
            "_0" : 0.88
          }
        },
        "@74EF9270-EA76-45E0-BABD-797D5664DA18" : {
          "number" : {
            "_0" : 0
          }
        },
        "@78DE84AF-769B-4360-834F-4F316C98FA7A" : {
          "number" : {
            "_0" : 3
          }
        },
        "@89F20615-2F68-4F3D-A421-4E383527B1EC" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.39,
              "g" : 0.22,
              "r" : 0.04
            }
          }
        },
        "@9FDB5CA1-560A-4449-8B25-C0AA969A3FE7" : {
          "number" : {
            "_0" : 1
          }
        },
        "@AAB2ADE5-B134-4CC7-B3C6-25841C176A9A" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.18,
              "g" : 0.32,
              "r" : 1
            }
          }
        },
        "@C4F365D5-C63A-4E69-9251-48F698B83635" : {
          "number" : {
            "_0" : 0.25
          }
        },
        "@C6A4ABC2-9C48-4943-821C-538A3F931642" : {
          "number" : {
            "_0" : 0.055
          }
        },
        "@C86A18C2-5C09-48A2-8D91-6DA521F0D732" : {
          "color" : {
            "_0" : {
              "a" : 1,
              "b" : 0.41,
              "g" : 0.26,
              "r" : 0.02
            }
          }
        }
      }
    }
  ],
  "surface" : {
    "autoPlay" : false,
    "automation" : [

    ],
    "background" : {
      "a" : 1,
      "b" : 0.05,
      "g" : 0.025,
      "r" : 0.022
    },
    "color" : {
      "a" : 1,
      "b" : 0.87,
      "g" : 1,
      "r" : 0.2
    },
    "duration" : 16,
    "installation" : false,
    "instructions" : "Drag on Pad to bring a tile closer. Pause holds the flight. MIDI CC 16 on channel 1 rotates the disk. Try a preset or choose sides p and valence q with (p − 2)(q − 2) > 4. Invalid pairs hold the last view.",
    "loop" : true,
    "saveState" : false,
    "title" : "Tessera",
    "typography" : "Rounded",
    "widgets" : [
      {
        "id" : "00000000-0000-0000-0000-000000000100",
        "kind" : "Presets",
        "name" : "Looks"
      },
      {
        "id" : "376A038C-8AD0-42E2-914B-A513E38805E6",
        "kind" : "Slider",
        "name" : "Speed",
        "port" : "376A038C-8AD0-42E2-914B-A513E38805E6"
      },
      {
        "id" : "0247C113-96C6-4A83-90BF-51014B964879",
        "kind" : "Slider",
        "name" : "Direction",
        "port" : "0247C113-96C6-4A83-90BF-51014B964879"
      },
      {
        "id" : "506F0AEC-6F69-43BA-A82C-A005147B42F5",
        "kind" : "Slider",
        "name" : "Rotation",
        "port" : "506F0AEC-6F69-43BA-A82C-A005147B42F5"
      },
      {
        "id" : "74EF9270-EA76-45E0-BABD-797D5664DA18",
        "kind" : "Slider",
        "name" : "Pause",
        "port" : "74EF9270-EA76-45E0-BABD-797D5664DA18"
      },
      {
        "id" : "AF164B68-2AE9-4D6D-BEB9-5306AF7CAB21",
        "kind" : "Button",
        "name" : "Reset",
        "port" : "AF164B68-2AE9-4D6D-BEB9-5306AF7CAB21"
      },
      {
        "id" : "78DE84AF-769B-4360-834F-4F316C98FA7A",
        "kind" : "Slider",
        "name" : "Sides",
        "port" : "78DE84AF-769B-4360-834F-4F316C98FA7A"
      },
      {
        "id" : "4CA39FA3-719D-4FC0-9F32-C1F880F5BFFF",
        "kind" : "Slider",
        "name" : "Valence",
        "port" : "4CA39FA3-719D-4FC0-9F32-C1F880F5BFFF"
      },
      {
        "id" : "33B1B194-3C5B-4A85-B8F4-1E04A4B2601F",
        "kind" : "Slider",
        "name" : "Border",
        "port" : "33B1B194-3C5B-4A85-B8F4-1E04A4B2601F"
      },
      {
        "id" : "74D2EBD9-6A0C-496E-AD55-489CF282C6B5",
        "kind" : "Slider",
        "name" : "Source mix",
        "port" : "74D2EBD9-6A0C-496E-AD55-489CF282C6B5"
      },
      {
        "id" : "1C6AA87F-010A-483D-A5FE-C8165AE2D7A0",
        "kind" : "Slider",
        "name" : "Tile angle",
        "port" : "1C6AA87F-010A-483D-A5FE-C8165AE2D7A0"
      },
      {
        "id" : "9FDB5CA1-560A-4449-8B25-C0AA969A3FE7",
        "kind" : "Slider",
        "name" : "Reflection",
        "port" : "9FDB5CA1-560A-4449-8B25-C0AA969A3FE7"
      },
      {
        "id" : "C6A4ABC2-9C48-4943-821C-538A3F931642",
        "kind" : "Slider",
        "name" : "Fade",
        "port" : "C6A4ABC2-9C48-4943-821C-538A3F931642"
      },
      {
        "id" : "1785C1E3-458F-4503-B1DA-7B1C322D13BD",
        "kind" : "Slider",
        "name" : "Touch",
        "port" : "1785C1E3-458F-4503-B1DA-7B1C322D13BD"
      },
      {
        "id" : "C4F365D5-C63A-4E69-9251-48F698B83635",
        "kind" : "Slider",
        "name" : "Edge glow",
        "port" : "C4F365D5-C63A-4E69-9251-48F698B83635"
      },
      {
        "id" : "00000000-0000-0000-0000-000000000200",
        "kind" : "Multitouch",
        "name" : "Pad"
      }
    ]
  },
  "version" : 11
}