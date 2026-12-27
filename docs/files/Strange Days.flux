{
  "fadeSeconds" : 0,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "A0F00BF1-4FE0-48B9-A2C4-D43F559F0DA6",
        "name" : "Pinch"
      },
      "target" : {
        "id" : "25792714-185C-45CF-B41A-87B6103831A1",
        "name" : "Change"
      }
    },
    {
      "source" : {
        "id" : "25792714-185C-45CF-B41A-87B6103831A1",
        "name" : "Value"
      },
      "target" : {
        "id" : "C78DEFD1-CE67-4A1A-BA1B-28F0409A2002",
        "name" : "Value"
      }
    },
    {
      "source" : {
        "id" : "C78DEFD1-CE67-4A1A-BA1B-28F0409A2002",
        "name" : "Value"
      },
      "target" : {
        "id" : "FD8AA891-C517-490B-B7CA-F559C5848AE9",
        "name" : "Zoom"
      }
    },
    {
      "source" : {
        "id" : "2CFB4666-38EA-4F95-BBA8-6B69037EDD34",
        "name" : "Seconds"
      },
      "target" : {
        "id" : "FD8AA891-C517-490B-B7CA-F559C5848AE9",
        "name" : "Phase"
      }
    },
    {
      "source" : {
        "id" : "FD8AA891-C517-490B-B7CA-F559C5848AE9",
        "name" : "Image"
      },
      "target" : {
        "id" : "244B115E-4064-4E18-A54C-EA52136FA665",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "244B115E-4064-4E18-A54C-EA52136FA665",
        "name" : "Image"
      },
      "target" : {
        "id" : "76B67309-43F2-473D-9338-9FAFC2AF4A4A",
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
      "id" : "A0F00BF1-4FE0-48B9-A2C4-D43F559F0DA6",
      "kind" : "Trackpad",
      "numbers" : {

      },
      "position" : [
        0,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "C78DEFD1-CE67-4A1A-BA1B-28F0409A2002",
      "kind" : "Range",
      "numbers" : {
        "To max" : 1.9,
        "To min" : 0.1
      },
      "position" : [
        636,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "2CFB4666-38EA-4F95-BBA8-6B69037EDD34",
      "kind" : "Pattern Clock",
      "numbers" : {
        "Freeze" : 0,
        "Speed" : 1
      },
      "position" : [
        636,
        490
      ]
    },
    {
      "colors" : {

      },
      "id" : "FD8AA891-C517-490B-B7CA-F559C5848AE9",
      "kind" : "Strange Attractor",
      "numbers" : {
        "Chaos" : 0.5,
        "Count" : 180000,
        "Disturb" : 0.75,
        "Drift" : 0.46,
        "Orbit" : -16,
        "Pitch" : 13,
        "Seed" : 17,
        "System" : 0,
        "Trail" : 0.83
      },
      "position" : [
        954,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "25792714-185C-45CF-B41A-87B6103831A1",
      "kind" : "Gesture Dial",
      "numbers" : {
        "Base" : 0.5,
        "Sensitivity" : 0.62
      },
      "position" : [
        318,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "244B115E-4064-4E18-A54C-EA52136FA665",
      "kind" : "Bloom",
      "numbers" : {
        "Intensity" : 0.32,
        "Radius" : 8
      },
      "position" : [
        1272,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "76B67309-43F2-473D-9338-9FAFC2AF4A4A",
      "kind" : "Render",
      "numbers" : {
        "Glow" : 0.09
      },
      "position" : [
        1590,
        0
      ]
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "A20113C5-6C72-4B08-9080-D7CED5DD4D6C",
      "label" : "Zoom",
      "signal" : "number",
      "socket" : {
        "id" : "25792714-185C-45CF-B41A-87B6103831A1",
        "name" : "Base"
      }
    },
    {
      "direction" : "input",
      "id" : "3FF888BB-07B3-47B4-B97E-9DA4C4CA823D",
      "label" : "Chaos",
      "signal" : "number",
      "socket" : {
        "id" : "FD8AA891-C517-490B-B7CA-F559C5848AE9",
        "name" : "Chaos"
      }
    },
    {
      "direction" : "input",
      "id" : "2FB75F23-AD23-4A33-8BC9-1EAECDB53456",
      "label" : "Orbit",
      "signal" : "number",
      "socket" : {
        "id" : "FD8AA891-C517-490B-B7CA-F559C5848AE9",
        "name" : "Orbit"
      }
    },
    {
      "direction" : "input",
      "id" : "D80D5960-1B3A-4D8A-B91D-533DA33BA9A0",
      "label" : "System",
      "signal" : "number",
      "socket" : {
        "id" : "FD8AA891-C517-490B-B7CA-F559C5848AE9",
        "name" : "System"
      }
    },
    {
      "direction" : "input",
      "id" : "9A46D011-B6A2-44B9-B18A-71F269EEB8A7",
      "label" : "Seed",
      "signal" : "number",
      "socket" : {
        "id" : "FD8AA891-C517-490B-B7CA-F559C5848AE9",
        "name" : "Seed"
      }
    },
    {
      "direction" : "input",
      "id" : "D9A4B4CF-DAB4-4CD7-A624-4419C83139E1",
      "label" : "Pitch",
      "signal" : "number",
      "socket" : {
        "id" : "FD8AA891-C517-490B-B7CA-F559C5848AE9",
        "name" : "Pitch"
      }
    },
    {
      "direction" : "input",
      "id" : "D26264F5-88EB-4F2A-94EA-8375C192B8F0",
      "label" : "Count",
      "signal" : "number",
      "socket" : {
        "id" : "FD8AA891-C517-490B-B7CA-F559C5848AE9",
        "name" : "Count"
      }
    },
    {
      "direction" : "input",
      "id" : "1CC1A5BF-6D28-4CEA-97B2-229A594561D6",
      "label" : "Trail",
      "signal" : "number",
      "socket" : {
        "id" : "FD8AA891-C517-490B-B7CA-F559C5848AE9",
        "name" : "Trail"
      }
    },
    {
      "direction" : "input",
      "id" : "A46B930C-D34D-49E4-8F67-4C193C40DF13",
      "label" : "Drift",
      "signal" : "number",
      "socket" : {
        "id" : "FD8AA891-C517-490B-B7CA-F559C5848AE9",
        "name" : "Drift"
      }
    },
    {
      "direction" : "input",
      "id" : "3E1F0F1C-1DDF-46A3-8935-FDF2BACC079B",
      "label" : "Disturb",
      "signal" : "number",
      "socket" : {
        "id" : "FD8AA891-C517-490B-B7CA-F559C5848AE9",
        "name" : "Disturb"
      }
    },
    {
      "direction" : "input",
      "id" : "C9084AFF-2019-44CF-ADD1-F62DBAF162FD",
      "label" : "Speed",
      "signal" : "number",
      "socket" : {
        "id" : "2CFB4666-38EA-4F95-BBA8-6B69037EDD34",
        "name" : "Speed"
      }
    },
    {
      "direction" : "input",
      "id" : "3CE083DB-D191-4881-A015-8986031561AC",
      "label" : "Freeze",
      "signal" : "number",
      "socket" : {
        "id" : "2CFB4666-38EA-4F95-BBA8-6B69037EDD34",
        "name" : "Freeze"
      }
    },
    {
      "direction" : "input",
      "id" : "F2A54BDF-B0E1-4E09-9B6F-55E35C0E048B",
      "label" : "Bloom",
      "signal" : "number",
      "socket" : {
        "id" : "244B115E-4064-4E18-A54C-EA52136FA665",
        "name" : "Intensity"
      }
    }
  ],
  "presets" : [
    {
      "id" : "0159779D-AE80-4F86-8E90-C6A8DF016962",
      "name" : "Lorenz",
      "values" : {
        "@1CC1A5BF-6D28-4CEA-97B2-229A594561D6" : {
          "number" : {
            "_0" : 0.83
          }
        },
        "@A20113C5-6C72-4B08-9080-D7CED5DD4D6C" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@9A46D011-B6A2-44B9-B18A-71F269EEB8A7" : {
          "number" : {
            "_0" : 17
          }
        },
        "@D9A4B4CF-DAB4-4CD7-A624-4419C83139E1" : {
          "number" : {
            "_0" : 13
          }
        },
        "@2FB75F23-AD23-4A33-8BC9-1EAECDB53456" : {
          "number" : {
            "_0" : -16
          }
        },
        "@A46B930C-D34D-49E4-8F67-4C193C40DF13" : {
          "number" : {
            "_0" : 0.46
          }
        },
        "@F2A54BDF-B0E1-4E09-9B6F-55E35C0E048B" : {
          "number" : {
            "_0" : 0.32
          }
        },
        "@D26264F5-88EB-4F2A-94EA-8375C192B8F0" : {
          "number" : {
            "_0" : 180000
          }
        },
        "@3E1F0F1C-1DDF-46A3-8935-FDF2BACC079B" : {
          "number" : {
            "_0" : 0.75
          }
        },
        "@D80D5960-1B3A-4D8A-B91D-533DA33BA9A0" : {
          "number" : {
            "_0" : 0
          }
        },
        "@C9084AFF-2019-44CF-ADD1-F62DBAF162FD" : {
          "number" : {
            "_0" : 1
          }
        },
        "@3FF888BB-07B3-47B4-B97E-9DA4C4CA823D" : {
          "number" : {
            "_0" : 0.5
          }
        }
      }
    },
    {
      "id" : "3A75632A-CEDA-4FEF-A47C-49B7B2B18C90",
      "name" : "Aizawa",
      "values" : {
        "@1CC1A5BF-6D28-4CEA-97B2-229A594561D6" : {
          "number" : {
            "_0" : 0.83
          }
        },
        "@A20113C5-6C72-4B08-9080-D7CED5DD4D6C" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@9A46D011-B6A2-44B9-B18A-71F269EEB8A7" : {
          "number" : {
            "_0" : 17
          }
        },
        "@D9A4B4CF-DAB4-4CD7-A624-4419C83139E1" : {
          "number" : {
            "_0" : 25
          }
        },
        "@2FB75F23-AD23-4A33-8BC9-1EAECDB53456" : {
          "number" : {
            "_0" : 24
          }
        },
        "@A46B930C-D34D-49E4-8F67-4C193C40DF13" : {
          "number" : {
            "_0" : 0.46
          }
        },
        "@F2A54BDF-B0E1-4E09-9B6F-55E35C0E048B" : {
          "number" : {
            "_0" : 0.32
          }
        },
        "@D26264F5-88EB-4F2A-94EA-8375C192B8F0" : {
          "number" : {
            "_0" : 180000
          }
        },
        "@3E1F0F1C-1DDF-46A3-8935-FDF2BACC079B" : {
          "number" : {
            "_0" : 0.75
          }
        },
        "@D80D5960-1B3A-4D8A-B91D-533DA33BA9A0" : {
          "number" : {
            "_0" : 1
          }
        },
        "@C9084AFF-2019-44CF-ADD1-F62DBAF162FD" : {
          "number" : {
            "_0" : 1
          }
        },
        "@3FF888BB-07B3-47B4-B97E-9DA4C4CA823D" : {
          "number" : {
            "_0" : 0.5
          }
        }
      }
    },
    {
      "id" : "B2825A47-9153-4E94-B316-D250A53671D9",
      "name" : "Thomas",
      "values" : {
        "@1CC1A5BF-6D28-4CEA-97B2-229A594561D6" : {
          "number" : {
            "_0" : 0.83
          }
        },
        "@A20113C5-6C72-4B08-9080-D7CED5DD4D6C" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@9A46D011-B6A2-44B9-B18A-71F269EEB8A7" : {
          "number" : {
            "_0" : 17
          }
        },
        "@D9A4B4CF-DAB4-4CD7-A624-4419C83139E1" : {
          "number" : {
            "_0" : 13
          }
        },
        "@2FB75F23-AD23-4A33-8BC9-1EAECDB53456" : {
          "number" : {
            "_0" : 32
          }
        },
        "@A46B930C-D34D-49E4-8F67-4C193C40DF13" : {
          "number" : {
            "_0" : 0.32
          }
        },
        "@F2A54BDF-B0E1-4E09-9B6F-55E35C0E048B" : {
          "number" : {
            "_0" : 0.32
          }
        },
        "@D26264F5-88EB-4F2A-94EA-8375C192B8F0" : {
          "number" : {
            "_0" : 180000
          }
        },
        "@3E1F0F1C-1DDF-46A3-8935-FDF2BACC079B" : {
          "number" : {
            "_0" : 0.75
          }
        },
        "@D80D5960-1B3A-4D8A-B91D-533DA33BA9A0" : {
          "number" : {
            "_0" : 2
          }
        },
        "@C9084AFF-2019-44CF-ADD1-F62DBAF162FD" : {
          "number" : {
            "_0" : 1
          }
        },
        "@3FF888BB-07B3-47B4-B97E-9DA4C4CA823D" : {
          "number" : {
            "_0" : 0.5
          }
        }
      }
    },
    {
      "id" : "0A5EC16A-5732-4A8A-BCFD-5146E1C5F12A",
      "name" : "Flyby",
      "values" : {
        "@1CC1A5BF-6D28-4CEA-97B2-229A594561D6" : {
          "number" : {
            "_0" : 0.52
          }
        },
        "@A20113C5-6C72-4B08-9080-D7CED5DD4D6C" : {
          "number" : {
            "_0" : 0.78
          }
        },
        "@9A46D011-B6A2-44B9-B18A-71F269EEB8A7" : {
          "number" : {
            "_0" : 17
          }
        },
        "@D9A4B4CF-DAB4-4CD7-A624-4419C83139E1" : {
          "number" : {
            "_0" : 13
          }
        },
        "@2FB75F23-AD23-4A33-8BC9-1EAECDB53456" : {
          "number" : {
            "_0" : -16
          }
        },
        "@A46B930C-D34D-49E4-8F67-4C193C40DF13" : {
          "number" : {
            "_0" : 0.81
          }
        },
        "@F2A54BDF-B0E1-4E09-9B6F-55E35C0E048B" : {
          "number" : {
            "_0" : 0.32
          }
        },
        "@D26264F5-88EB-4F2A-94EA-8375C192B8F0" : {
          "number" : {
            "_0" : 180000
          }
        },
        "@3E1F0F1C-1DDF-46A3-8935-FDF2BACC079B" : {
          "number" : {
            "_0" : 0.75
          }
        },
        "@D80D5960-1B3A-4D8A-B91D-533DA33BA9A0" : {
          "number" : {
            "_0" : 1
          }
        },
        "@C9084AFF-2019-44CF-ADD1-F62DBAF162FD" : {
          "number" : {
            "_0" : 1
          }
        },
        "@3FF888BB-07B3-47B4-B97E-9DA4C4CA823D" : {
          "number" : {
            "_0" : 0.5
          }
        }
      }
    },
    {
      "id" : "80D07E60-7365-4217-A6E6-CB4D3DFA77A8",
      "name" : "Dust",
      "values" : {
        "@1CC1A5BF-6D28-4CEA-97B2-229A594561D6" : {
          "number" : {
            "_0" : 0.18
          }
        },
        "@A20113C5-6C72-4B08-9080-D7CED5DD4D6C" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@9A46D011-B6A2-44B9-B18A-71F269EEB8A7" : {
          "number" : {
            "_0" : 17
          }
        },
        "@D9A4B4CF-DAB4-4CD7-A624-4419C83139E1" : {
          "number" : {
            "_0" : -42
          }
        },
        "@2FB75F23-AD23-4A33-8BC9-1EAECDB53456" : {
          "number" : {
            "_0" : -16
          }
        },
        "@A46B930C-D34D-49E4-8F67-4C193C40DF13" : {
          "number" : {
            "_0" : 0.46
          }
        },
        "@F2A54BDF-B0E1-4E09-9B6F-55E35C0E048B" : {
          "number" : {
            "_0" : 0.32
          }
        },
        "@D26264F5-88EB-4F2A-94EA-8375C192B8F0" : {
          "number" : {
            "_0" : 36000
          }
        },
        "@3E1F0F1C-1DDF-46A3-8935-FDF2BACC079B" : {
          "number" : {
            "_0" : 0.75
          }
        },
        "@D80D5960-1B3A-4D8A-B91D-533DA33BA9A0" : {
          "number" : {
            "_0" : 0
          }
        },
        "@C9084AFF-2019-44CF-ADD1-F62DBAF162FD" : {
          "number" : {
            "_0" : 1
          }
        },
        "@3FF888BB-07B3-47B4-B97E-9DA4C4CA823D" : {
          "number" : {
            "_0" : 0.5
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
      "b" : 1,
      "g" : 0.55,
      "r" : 0.24
    },
    "duration" : 16,
    "installation" : false,
    "instructions" : "Drag across the cloud to disturb the orbit. Pinch to zoom. Compare Lorenz, Aizawa and Thomas, then change Chaos a little at a time.",
    "loop" : true,
    "saveState" : false,
    "title" : "Strange Days",
    "typography" : "Rounded",
    "widgets" : [
      {
        "id" : "380A610A-5285-4375-8E16-820CC7BFA0A3",
        "kind" : "Presets",
        "name" : "Looks"
      },
      {
        "id" : "7584445B-ACD0-4133-AE1F-1C3107C72F54",
        "kind" : "Slider",
        "name" : "Zoom",
        "port" : "A20113C5-6C72-4B08-9080-D7CED5DD4D6C"
      },
      {
        "id" : "4BF50714-0494-422F-A256-393CE7F50E46",
        "kind" : "Slider",
        "name" : "Chaos",
        "port" : "3FF888BB-07B3-47B4-B97E-9DA4C4CA823D"
      },
      {
        "id" : "5F3C3823-27FD-4041-8A41-E6A66C5A6444",
        "kind" : "Slider",
        "name" : "Orbit",
        "port" : "2FB75F23-AD23-4A33-8BC9-1EAECDB53456"
      },
      {
        "id" : "116DFBF1-EFA1-4337-813E-FFEA5F719EED",
        "kind" : "Slider",
        "name" : "System",
        "port" : "D80D5960-1B3A-4D8A-B91D-533DA33BA9A0"
      },
      {
        "id" : "B6EBBFC4-E4AA-462E-AA24-8F65442AB4EA",
        "kind" : "Slider",
        "name" : "Seed",
        "port" : "9A46D011-B6A2-44B9-B18A-71F269EEB8A7"
      },
      {
        "id" : "5824FDA1-38C0-42A6-86D6-ED7995FD63DE",
        "kind" : "Slider",
        "name" : "Pitch",
        "port" : "D9A4B4CF-DAB4-4CD7-A624-4419C83139E1"
      },
      {
        "id" : "82B0C841-B2DE-4F1A-AB20-CDED0919F197",
        "kind" : "Slider",
        "name" : "Count",
        "port" : "D26264F5-88EB-4F2A-94EA-8375C192B8F0"
      },
      {
        "id" : "C74309BD-698C-45D9-AFFD-6C173C7F412B",
        "kind" : "Slider",
        "name" : "Trail",
        "port" : "1CC1A5BF-6D28-4CEA-97B2-229A594561D6"
      },
      {
        "id" : "F1F75A42-4D58-4C1C-8290-6E9F4C134C71",
        "kind" : "Slider",
        "name" : "Drift",
        "port" : "A46B930C-D34D-49E4-8F67-4C193C40DF13"
      },
      {
        "id" : "5D2F5B86-4C11-41EE-8267-EE8880089A7A",
        "kind" : "Slider",
        "name" : "Disturb",
        "port" : "3E1F0F1C-1DDF-46A3-8935-FDF2BACC079B"
      },
      {
        "id" : "B2E08765-7678-4E39-BD71-FBF742278F30",
        "kind" : "Slider",
        "name" : "Speed",
        "port" : "C9084AFF-2019-44CF-ADD1-F62DBAF162FD"
      },
      {
        "id" : "64F99032-9E01-46FD-9CB1-EDAAB50DF2EE",
        "kind" : "Slider",
        "name" : "Freeze",
        "port" : "3CE083DB-D191-4881-A015-8986031561AC"
      },
      {
        "id" : "198E66E1-DEED-4675-8827-A6DB9F1A1910",
        "kind" : "Slider",
        "name" : "Bloom",
        "port" : "F2A54BDF-B0E1-4E09-9B6F-55E35C0E048B"
      },
      {
        "id" : "0574265E-5DA5-4FB6-B8BD-856AADAB3ED9",
        "kind" : "Multitouch",
        "name" : "Pad"
      }
    ]
  },
  "version" : 10
}
