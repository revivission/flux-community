{
  "fadeSeconds" : 0,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "41AEB3ED-F2F8-47B3-BB20-B7CA6D6C229F",
        "name" : "Phase"
      },
      "target" : {
        "id" : "256E4851-BB53-457B-AFDB-FF07951698A4",
        "name" : "Phase"
      }
    },
    {
      "source" : {
        "id" : "41AEB3ED-F2F8-47B3-BB20-B7CA6D6C229F",
        "name" : "Phase"
      },
      "target" : {
        "id" : "80A9C4A7-6507-4922-9EC3-E266AC16A01D",
        "name" : "Phase"
      }
    },
    {
      "source" : {
        "id" : "41AEB3ED-F2F8-47B3-BB20-B7CA6D6C229F",
        "name" : "Phase"
      },
      "target" : {
        "id" : "71E6D9F9-79D9-4A00-8985-212784C92EC6",
        "name" : "Phase"
      }
    },
    {
      "source" : {
        "id" : "41AEB3ED-F2F8-47B3-BB20-B7CA6D6C229F",
        "name" : "Phase"
      },
      "target" : {
        "id" : "E8B02A54-4312-4E02-94CA-25F357DED8E9",
        "name" : "Phase"
      }
    },
    {
      "source" : {
        "id" : "41AEB3ED-F2F8-47B3-BB20-B7CA6D6C229F",
        "name" : "Phase"
      },
      "target" : {
        "id" : "07126450-E356-4A4B-AB97-BA0F7A8B8AEA",
        "name" : "Motes"
      }
    },
    {
      "source" : {
        "id" : "256E4851-BB53-457B-AFDB-FF07951698A4",
        "name" : "Phase"
      },
      "target" : {
        "id" : "07126450-E356-4A4B-AB97-BA0F7A8B8AEA",
        "name" : "Phase"
      }
    },
    {
      "source" : {
        "id" : "80A9C4A7-6507-4922-9EC3-E266AC16A01D",
        "name" : "Sine"
      },
      "target" : {
        "id" : "07126450-E356-4A4B-AB97-BA0F7A8B8AEA",
        "name" : "Bend"
      }
    },
    {
      "source" : {
        "id" : "71E6D9F9-79D9-4A00-8985-212784C92EC6",
        "name" : "Sine"
      },
      "target" : {
        "id" : "07126450-E356-4A4B-AB97-BA0F7A8B8AEA",
        "name" : "Orbit"
      }
    },
    {
      "source" : {
        "id" : "E8B02A54-4312-4E02-94CA-25F357DED8E9",
        "name" : "Cosine"
      },
      "target" : {
        "id" : "07126450-E356-4A4B-AB97-BA0F7A8B8AEA",
        "name" : "Tint"
      }
    },
    {
      "source" : {
        "id" : "41AEB3ED-F2F8-47B3-BB20-B7CA6D6C229F",
        "name" : "Phase"
      },
      "target" : {
        "id" : "7613D85D-85C5-41D8-8A7E-33307FBEC47C",
        "name" : "Phase"
      }
    },
    {
      "source" : {
        "id" : "7613D85D-85C5-41D8-8A7E-33307FBEC47C",
        "name" : "Audio"
      },
      "target" : {
        "id" : "29D289B8-E1C7-49E8-9287-ACB9F6CD0750",
        "name" : "Audio"
      }
    },
    {
      "source" : {
        "id" : "07126450-E356-4A4B-AB97-BA0F7A8B8AEA",
        "name" : "Image"
      },
      "target" : {
        "id" : "E74C0F3D-9FED-4822-9D0A-051B485A76C7",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "E74C0F3D-9FED-4822-9D0A-051B485A76C7",
        "name" : "Image"
      },
      "target" : {
        "id" : "065E30C9-EA85-44BD-A5E9-5957C2782A68",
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
      "id" : "41AEB3ED-F2F8-47B3-BB20-B7CA6D6C229F",
      "kind" : "Phase Generator",
      "numbers" : {
        "Calibration" : 0,
        "Difference" : 6
      },
      "position" : [
        0,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "07126450-E356-4A4B-AB97-BA0F7A8B8AEA",
      "kind" : "Resonance Field",
      "numbers" : {
        "Motion" : 0.66,
        "Rings" : 6,
        "Spacing" : 0.52
      },
      "position" : [
        636,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "256E4851-BB53-457B-AFDB-FF07951698A4",
      "kind" : "Harmonic Divider",
      "numbers" : {
        "Divide" : 16
      },
      "position" : [
        318,
        0
      ],
      "title" : "÷ 16"
    },
    {
      "colors" : {

      },
      "id" : "80A9C4A7-6507-4922-9EC3-E266AC16A01D",
      "kind" : "Harmonic Divider",
      "numbers" : {
        "Divide" : 4
      },
      "position" : [
        318,
        390
      ],
      "title" : "÷ 4"
    },
    {
      "colors" : {

      },
      "id" : "71E6D9F9-79D9-4A00-8985-212784C92EC6",
      "kind" : "Harmonic Divider",
      "numbers" : {
        "Divide" : 32
      },
      "position" : [
        318,
        780
      ],
      "title" : "÷ 32"
    },
    {
      "colors" : {

      },
      "id" : "E8B02A54-4312-4E02-94CA-25F357DED8E9",
      "kind" : "Harmonic Divider",
      "numbers" : {
        "Divide" : 128
      },
      "position" : [
        318,
        1170
      ],
      "title" : "÷ 128"
    },
    {
      "colors" : {

      },
      "id" : "7613D85D-85C5-41D8-8A7E-33307FBEC47C",
      "kind" : "Binaural Oscillator",
      "numbers" : {
        "Gate" : 1,
        "Level" : 0.12,
        "Reference" : 200
      },
      "position" : [
        318,
        1560
      ]
    },
    {
      "colors" : {

      },
      "id" : "29D289B8-E1C7-49E8-9287-ACB9F6CD0750",
      "kind" : "Audio Output",
      "numbers" : {

      },
      "position" : [
        636,
        1560
      ]
    },
    {
      "colors" : {

      },
      "id" : "E74C0F3D-9FED-4822-9D0A-051B485A76C7",
      "kind" : "Bloom",
      "numbers" : {
        "Intensity" : 0.13,
        "Radius" : 8
      },
      "position" : [
        954,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "065E30C9-EA85-44BD-A5E9-5957C2782A68",
      "kind" : "Render",
      "numbers" : {
        "Glow" : 0.06
      },
      "position" : [
        1272,
        0
      ]
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "61A42581-30AF-4AB5-80C1-84D8C450712C",
      "label" : "Difference",
      "signal" : "number",
      "socket" : {
        "id" : "41AEB3ED-F2F8-47B3-BB20-B7CA6D6C229F",
        "name" : "Difference"
      }
    },
    {
      "direction" : "input",
      "id" : "C5E6002E-C523-44B7-B144-813B6C55E310",
      "label" : "Spacing",
      "signal" : "number",
      "socket" : {
        "id" : "07126450-E356-4A4B-AB97-BA0F7A8B8AEA",
        "name" : "Spacing"
      }
    },
    {
      "direction" : "input",
      "id" : "59A1791A-A5B8-4AF6-B22A-B7261A9EE1A3",
      "label" : "Rings",
      "signal" : "number",
      "socket" : {
        "id" : "07126450-E356-4A4B-AB97-BA0F7A8B8AEA",
        "name" : "Rings"
      }
    },
    {
      "direction" : "input",
      "id" : "7EAFCCF6-62D7-4155-ADCF-19A04879BEE8",
      "label" : "Motion",
      "signal" : "number",
      "socket" : {
        "id" : "07126450-E356-4A4B-AB97-BA0F7A8B8AEA",
        "name" : "Motion"
      }
    },
    {
      "direction" : "input",
      "id" : "EA262B5F-CBC3-4589-9D43-362B6ACE0DDB",
      "label" : "Reference",
      "signal" : "number",
      "socket" : {
        "id" : "7613D85D-85C5-41D8-8A7E-33307FBEC47C",
        "name" : "Reference"
      }
    },
    {
      "direction" : "input",
      "id" : "F454F542-0708-4014-AD59-80522D5FFEE7",
      "label" : "Level",
      "signal" : "number",
      "socket" : {
        "id" : "7613D85D-85C5-41D8-8A7E-33307FBEC47C",
        "name" : "Level"
      }
    },
    {
      "direction" : "input",
      "id" : "F1082A2A-2E04-4F9A-97AC-32745DA646AC",
      "label" : "Gate",
      "signal" : "number",
      "socket" : {
        "id" : "7613D85D-85C5-41D8-8A7E-33307FBEC47C",
        "name" : "Gate"
      }
    },
    {
      "direction" : "input",
      "id" : "2CDA4E46-C00C-4B3C-8E3B-328A045E6012",
      "label" : "Calibration",
      "signal" : "number",
      "socket" : {
        "id" : "41AEB3ED-F2F8-47B3-BB20-B7CA6D6C229F",
        "name" : "Calibration"
      }
    },
    {
      "direction" : "output",
      "id" : "846846C5-35B6-4770-A655-5120243221D3",
      "label" : "Phase",
      "signal" : "phase",
      "socket" : {
        "id" : "41AEB3ED-F2F8-47B3-BB20-B7CA6D6C229F",
        "name" : "Phase"
      }
    },
    {
      "direction" : "output",
      "id" : "115CD1E9-144D-4689-912D-8863AD1C864B",
      "label" : "Orbit",
      "signal" : "phase",
      "socket" : {
        "id" : "71E6D9F9-79D9-4A00-8985-212784C92EC6",
        "name" : "Phase"
      }
    },
    {
      "direction" : "output",
      "id" : "6B2996E5-0C1F-462C-AFCA-147F70D58361",
      "label" : "Tide",
      "signal" : "number",
      "socket" : {
        "id" : "E8B02A54-4312-4E02-94CA-25F357DED8E9",
        "name" : "Value"
      }
    },
    {
      "direction" : "input",
      "id" : "9F8D7CC3-D01B-4437-BC53-49F389BC1281",
      "label" : "Bloom",
      "signal" : "number",
      "socket" : {
        "id" : "E74C0F3D-9FED-4822-9D0A-051B485A76C7",
        "name" : "Intensity"
      }
    }
  ],
  "presets" : [
    {
      "id" : "C9AE0BB3-C393-4B26-BFAD-B1A71E355DFC",
      "name" : "Six hertz",
      "values" : {
        "@59A1791A-A5B8-4AF6-B22A-B7261A9EE1A3" : {
          "number" : {
            "_0" : 6
          }
        },
        "@61A42581-30AF-4AB5-80C1-84D8C450712C" : {
          "number" : {
            "_0" : 6
          }
        },
        "@7EAFCCF6-62D7-4155-ADCF-19A04879BEE8" : {
          "number" : {
            "_0" : 0.66
          }
        },
        "@9F8D7CC3-D01B-4437-BC53-49F389BC1281" : {
          "number" : {
            "_0" : 0.13
          }
        },
        "@C5E6002E-C523-44B7-B144-813B6C55E310" : {
          "number" : {
            "_0" : 0.52
          }
        },
        "@EA262B5F-CBC3-4589-9D43-362B6ACE0DDB" : {
          "number" : {
            "_0" : 200
          }
        }
      }
    },
    {
      "id" : "8CA94BF6-F77C-429D-807D-F03EE242B529",
      "name" : "Still water",
      "values" : {
        "@59A1791A-A5B8-4AF6-B22A-B7261A9EE1A3" : {
          "number" : {
            "_0" : 4
          }
        },
        "@61A42581-30AF-4AB5-80C1-84D8C450712C" : {
          "number" : {
            "_0" : 0
          }
        },
        "@7EAFCCF6-62D7-4155-ADCF-19A04879BEE8" : {
          "number" : {
            "_0" : 0.66
          }
        },
        "@9F8D7CC3-D01B-4437-BC53-49F389BC1281" : {
          "number" : {
            "_0" : 0.13
          }
        },
        "@C5E6002E-C523-44B7-B144-813B6C55E310" : {
          "number" : {
            "_0" : 0.25
          }
        },
        "@EA262B5F-CBC3-4589-9D43-362B6ACE0DDB" : {
          "number" : {
            "_0" : 200
          }
        }
      }
    },
    {
      "id" : "2A51EBD3-3450-4EBC-9906-1E38BA146749",
      "name" : "Tidal",
      "values" : {
        "@59A1791A-A5B8-4AF6-B22A-B7261A9EE1A3" : {
          "number" : {
            "_0" : 3
          }
        },
        "@61A42581-30AF-4AB5-80C1-84D8C450712C" : {
          "number" : {
            "_0" : 2
          }
        },
        "@7EAFCCF6-62D7-4155-ADCF-19A04879BEE8" : {
          "number" : {
            "_0" : 0.94
          }
        },
        "@9F8D7CC3-D01B-4437-BC53-49F389BC1281" : {
          "number" : {
            "_0" : 0.13
          }
        },
        "@C5E6002E-C523-44B7-B144-813B6C55E310" : {
          "number" : {
            "_0" : 0.81
          }
        },
        "@EA262B5F-CBC3-4589-9D43-362B6ACE0DDB" : {
          "number" : {
            "_0" : 200
          }
        }
      }
    },
    {
      "id" : "6C832570-DA28-43A5-80B7-8E7771B0222A",
      "name" : "Shells",
      "values" : {
        "@59A1791A-A5B8-4AF6-B22A-B7261A9EE1A3" : {
          "number" : {
            "_0" : 8
          }
        },
        "@61A42581-30AF-4AB5-80C1-84D8C450712C" : {
          "number" : {
            "_0" : 4
          }
        },
        "@7EAFCCF6-62D7-4155-ADCF-19A04879BEE8" : {
          "number" : {
            "_0" : 0.66
          }
        },
        "@9F8D7CC3-D01B-4437-BC53-49F389BC1281" : {
          "number" : {
            "_0" : 0.13
          }
        },
        "@C5E6002E-C523-44B7-B144-813B6C55E310" : {
          "number" : {
            "_0" : 0.26
          }
        },
        "@EA262B5F-CBC3-4589-9D43-362B6ACE0DDB" : {
          "number" : {
            "_0" : 200
          }
        }
      }
    },
    {
      "id" : "B9E05449-0BA8-42D9-9297-849CA8BFE869",
      "name" : "Close pair",
      "values" : {
        "@59A1791A-A5B8-4AF6-B22A-B7261A9EE1A3" : {
          "number" : {
            "_0" : 5
          }
        },
        "@61A42581-30AF-4AB5-80C1-84D8C450712C" : {
          "number" : {
            "_0" : 1
          }
        },
        "@7EAFCCF6-62D7-4155-ADCF-19A04879BEE8" : {
          "number" : {
            "_0" : 0.66
          }
        },
        "@9F8D7CC3-D01B-4437-BC53-49F389BC1281" : {
          "number" : {
            "_0" : 0.13
          }
        },
        "@C5E6002E-C523-44B7-B144-813B6C55E310" : {
          "number" : {
            "_0" : 0
          }
        },
        "@EA262B5F-CBC3-4589-9D43-362B6ACE0DDB" : {
          "number" : {
            "_0" : 200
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
      "b" : 0.9,
      "g" : 0.92,
      "r" : 0.25
    },
    "duration" : 16,
    "installation" : false,
    "instructions" : "Change Difference to move the two wave fields together. For sound, start at low volume with stereo headphones and enable Sound. Set Gate to zero to quiet the tones.",
    "loop" : true,
    "saveState" : false,
    "title" : "Interference",
    "typography" : "Rounded",
    "widgets" : [
      {
        "id" : "C84202FC-2328-49F9-A123-66A302212305",
        "kind" : "Presets",
        "name" : "Looks"
      },
      {
        "id" : "3107ACF8-CAD8-4E18-9E75-9E4BBFDE77AF",
        "kind" : "Slider",
        "name" : "Difference",
        "port" : "61A42581-30AF-4AB5-80C1-84D8C450712C"
      },
      {
        "id" : "28466DA7-4C94-4FBC-B3FC-CDF907DB4D8C",
        "kind" : "Slider",
        "name" : "Spacing",
        "port" : "C5E6002E-C523-44B7-B144-813B6C55E310"
      },
      {
        "id" : "B4CC8923-24E6-4ABE-B80B-AC4EA159EFFF",
        "kind" : "Slider",
        "name" : "Rings",
        "port" : "59A1791A-A5B8-4AF6-B22A-B7261A9EE1A3"
      },
      {
        "id" : "AD78229B-269E-4008-9330-C78D6815A9E7",
        "kind" : "Slider",
        "name" : "Motion",
        "port" : "7EAFCCF6-62D7-4155-ADCF-19A04879BEE8"
      },
      {
        "id" : "DE5E1FC8-C4F6-4919-B927-C40CB87576C2",
        "kind" : "Slider",
        "name" : "Reference",
        "port" : "EA262B5F-CBC3-4589-9D43-362B6ACE0DDB"
      },
      {
        "id" : "D3909E76-AC19-4A06-88E3-E03D7933E95C",
        "kind" : "Slider",
        "name" : "Level",
        "port" : "F454F542-0708-4014-AD59-80522D5FFEE7"
      },
      {
        "id" : "27EDDBA7-50F1-49AD-8D82-7531E6799CA8",
        "kind" : "Slider",
        "name" : "Gate",
        "port" : "F1082A2A-2E04-4F9A-97AC-32745DA646AC"
      },
      {
        "id" : "B4C092D5-C244-4DD7-B7B0-2D5C15EF44D0",
        "kind" : "Slider",
        "name" : "Calibration",
        "port" : "2CDA4E46-C00C-4B3C-8E3B-328A045E6012"
      },
      {
        "id" : "AFFDE1D4-DF58-4216-A1CA-DF1573F52E63",
        "kind" : "Meter",
        "name" : "Tide",
        "port" : "6B2996E5-0C1F-462C-AFCA-147F70D58361"
      },
      {
        "id" : "BC76D418-FFAE-4437-9396-DC037041CA76",
        "kind" : "Slider",
        "name" : "Bloom",
        "port" : "9F8D7CC3-D01B-4437-BC53-49F389BC1281"
      },
      {
        "id" : "90850A28-F6AF-479A-A8C7-0B5479F93D32",
        "kind" : "Multitouch",
        "name" : "Pad"
      }
    ]
  },
  "version" : 10
}