{
  "fadeSeconds" : 0,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "751B7DC3-9780-4D23-AB83-3A37E2028AD6",
        "name" : "Seconds"
      },
      "target" : {
        "id" : "B757E751-491F-4533-AAB0-C002C0B62721",
        "name" : "Phase"
      }
    },
    {
      "source" : {
        "id" : "051D3F63-DEF5-4E50-BF1C-9DB0070F633D",
        "name" : "Mid"
      },
      "target" : {
        "id" : "20DC99E4-EE98-4FC3-A330-9E0B0FD3376E",
        "name" : "Value"
      }
    },
    {
      "source" : {
        "id" : "20DC99E4-EE98-4FC3-A330-9E0B0FD3376E",
        "name" : "Value"
      },
      "target" : {
        "id" : "26185C7E-9AEE-4B1D-8964-B768D2FCB983",
        "name" : "B"
      }
    },
    {
      "source" : {
        "id" : "07936716-6A7E-4C66-A466-8E002A1C921E",
        "name" : "Value"
      },
      "target" : {
        "id" : "26185C7E-9AEE-4B1D-8964-B768D2FCB983",
        "name" : "A"
      }
    },
    {
      "source" : {
        "id" : "26185C7E-9AEE-4B1D-8964-B768D2FCB983",
        "name" : "Value"
      },
      "target" : {
        "id" : "B757E751-491F-4533-AAB0-C002C0B62721",
        "name" : "Growth"
      }
    },
    {
      "source" : {
        "id" : "B757E751-491F-4533-AAB0-C002C0B62721",
        "name" : "Image"
      },
      "target" : {
        "id" : "E0BBC2B3-55E5-477F-8E17-219C71F86381",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "E0BBC2B3-55E5-477F-8E17-219C71F86381",
        "name" : "Image"
      },
      "target" : {
        "id" : "4E06253B-712E-4888-A24A-380EF64DD3BF",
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
      "id" : "751B7DC3-9780-4D23-AB83-3A37E2028AD6",
      "kind" : "Pattern Clock",
      "numbers" : {
        "Freeze" : 0,
        "Speed" : 1
      },
      "position" : [
        636,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "B757E751-491F-4533-AAB0-C002C0B62721",
      "kind" : "L-System",
      "numbers" : {
        "Angle" : 29,
        "Generations" : 6,
        "Height" : 0.91,
        "Plant" : 1,
        "Seed" : 17,
        "Species" : 0,
        "Wind" : 0.24
      },
      "position" : [
        954,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "051D3F63-DEF5-4E50-BF1C-9DB0070F633D",
      "kind" : "Audio Bands",
      "numbers" : {
        "Gain" : 6
      },
      "position" : [
        0,
        620
      ]
    },
    {
      "colors" : {

      },
      "id" : "20DC99E4-EE98-4FC3-A330-9E0B0FD3376E",
      "kind" : "Smooth",
      "numbers" : {
        "Seconds" : 0.16
      },
      "position" : [
        318,
        620
      ]
    },
    {
      "colors" : {

      },
      "id" : "26185C7E-9AEE-4B1D-8964-B768D2FCB983",
      "kind" : "Add",
      "numbers" : {

      },
      "position" : [
        636,
        390
      ]
    },
    {
      "colors" : {

      },
      "id" : "07936716-6A7E-4C66-A466-8E002A1C921E",
      "kind" : "Interpolation",
      "numbers" : {
        "Mix" : 0.92
      },
      "position" : [
        318,
        292
      ]
    },
    {
      "colors" : {

      },
      "id" : "E0BBC2B3-55E5-477F-8E17-219C71F86381",
      "kind" : "Bloom",
      "numbers" : {
        "Intensity" : 0.39,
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
      "id" : "4E06253B-712E-4888-A24A-380EF64DD3BF",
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
      "id" : "6A1EAEF8-0807-432C-9228-0FFA8ED7563A",
      "label" : "Growth",
      "signal" : "number",
      "socket" : {
        "id" : "07936716-6A7E-4C66-A466-8E002A1C921E",
        "name" : "Mix"
      }
    },
    {
      "direction" : "input",
      "id" : "3C814FCD-D7FE-40ED-919E-7AA2449F2C0A",
      "label" : "Angle",
      "signal" : "number",
      "socket" : {
        "id" : "B757E751-491F-4533-AAB0-C002C0B62721",
        "name" : "Angle"
      }
    },
    {
      "direction" : "input",
      "id" : "23E47BE2-9DEB-4BB2-8403-503D18572763",
      "label" : "Wind",
      "signal" : "number",
      "socket" : {
        "id" : "B757E751-491F-4533-AAB0-C002C0B62721",
        "name" : "Wind"
      }
    },
    {
      "direction" : "input",
      "id" : "752C4F5C-3C27-4A73-B9E4-81A555F9604D",
      "label" : "Species",
      "signal" : "number",
      "socket" : {
        "id" : "B757E751-491F-4533-AAB0-C002C0B62721",
        "name" : "Species"
      }
    },
    {
      "direction" : "input",
      "id" : "D2D2A08C-9592-4EAE-B985-7FFF7167542E",
      "label" : "Seed",
      "signal" : "number",
      "socket" : {
        "id" : "B757E751-491F-4533-AAB0-C002C0B62721",
        "name" : "Seed"
      }
    },
    {
      "direction" : "input",
      "id" : "D06FEC6F-4F7D-4799-AB2F-B76A308F2B21",
      "label" : "Generations",
      "signal" : "number",
      "socket" : {
        "id" : "B757E751-491F-4533-AAB0-C002C0B62721",
        "name" : "Generations"
      }
    },
    {
      "direction" : "input",
      "id" : "6F38A258-4D48-44F3-91F9-160159F9F776",
      "label" : "Height",
      "signal" : "number",
      "socket" : {
        "id" : "B757E751-491F-4533-AAB0-C002C0B62721",
        "name" : "Height"
      }
    },
    {
      "direction" : "input",
      "id" : "2F20E5D9-3DDB-49D5-A717-F059DF3E1447",
      "label" : "Plant",
      "signal" : "number",
      "socket" : {
        "id" : "B757E751-491F-4533-AAB0-C002C0B62721",
        "name" : "Plant"
      }
    },
    {
      "direction" : "input",
      "id" : "12BF7A08-E780-4269-B451-CAE7C0AC73F0",
      "label" : "Clear",
      "signal" : "event",
      "socket" : {
        "id" : "B757E751-491F-4533-AAB0-C002C0B62721",
        "name" : "Clear"
      }
    },
    {
      "direction" : "input",
      "id" : "4DF39A4C-004D-4440-B2DB-BF7D67933810",
      "label" : "Speed",
      "signal" : "number",
      "socket" : {
        "id" : "751B7DC3-9780-4D23-AB83-3A37E2028AD6",
        "name" : "Speed"
      }
    },
    {
      "direction" : "input",
      "id" : "96F60286-A6F7-4F39-8F0F-218ABAC22119",
      "label" : "Freeze",
      "signal" : "number",
      "socket" : {
        "id" : "751B7DC3-9780-4D23-AB83-3A37E2028AD6",
        "name" : "Freeze"
      }
    },
    {
      "direction" : "input",
      "id" : "26C6AE06-68F4-4EAB-9E7E-56DE3A8B29DE",
      "label" : "Roots",
      "signal" : "points",
      "socket" : {
        "id" : "B757E751-491F-4533-AAB0-C002C0B62721",
        "name" : "Points"
      }
    },
    {
      "direction" : "input",
      "id" : "4CAF4E71-3C7A-405E-9142-F4C3490C2A50",
      "label" : "Mic gain",
      "signal" : "number",
      "socket" : {
        "id" : "051D3F63-DEF5-4E50-BF1C-9DB0070F633D",
        "name" : "Gain"
      }
    },
    {
      "direction" : "input",
      "id" : "EE60F29B-EA01-4CD2-AAF7-65A8F3C4C51B",
      "label" : "Bloom",
      "signal" : "number",
      "socket" : {
        "id" : "E0BBC2B3-55E5-477F-8E17-219C71F86381",
        "name" : "Intensity"
      }
    }
  ],
  "presets" : [
    {
      "id" : "DC7333EA-6856-4BAB-9C2A-E9A79CB27C01",
      "name" : "Fern",
      "values" : {
        "@3C814FCD-D7FE-40ED-919E-7AA2449F2C0A" : {
          "number" : {
            "_0" : 29
          }
        },
        "@D2D2A08C-9592-4EAE-B985-7FFF7167542E" : {
          "number" : {
            "_0" : 17
          }
        },
        "@EE60F29B-EA01-4CD2-AAF7-65A8F3C4C51B" : {
          "number" : {
            "_0" : 0.39
          }
        },
        "@6F38A258-4D48-44F3-91F9-160159F9F776" : {
          "number" : {
            "_0" : 0.91
          }
        },
        "@752C4F5C-3C27-4A73-B9E4-81A555F9604D" : {
          "number" : {
            "_0" : 0
          }
        },
        "@23E47BE2-9DEB-4BB2-8403-503D18572763" : {
          "number" : {
            "_0" : 0.24
          }
        },
        "@4CAF4E71-3C7A-405E-9142-F4C3490C2A50" : {
          "number" : {
            "_0" : 6
          }
        },
        "@2F20E5D9-3DDB-49D5-A717-F059DF3E1447" : {
          "number" : {
            "_0" : 1
          }
        },
        "@4DF39A4C-004D-4440-B2DB-BF7D67933810" : {
          "number" : {
            "_0" : 1
          }
        },
        "@6A1EAEF8-0807-432C-9228-0FFA8ED7563A" : {
          "number" : {
            "_0" : 0.92
          }
        },
        "@D06FEC6F-4F7D-4799-AB2F-B76A308F2B21" : {
          "number" : {
            "_0" : 6
          }
        }
      }
    },
    {
      "id" : "4726A93D-235D-431F-B97F-241D37D40057",
      "name" : "Sapling",
      "values" : {
        "@3C814FCD-D7FE-40ED-919E-7AA2449F2C0A" : {
          "number" : {
            "_0" : 18
          }
        },
        "@D2D2A08C-9592-4EAE-B985-7FFF7167542E" : {
          "number" : {
            "_0" : 17
          }
        },
        "@EE60F29B-EA01-4CD2-AAF7-65A8F3C4C51B" : {
          "number" : {
            "_0" : 0.39
          }
        },
        "@6F38A258-4D48-44F3-91F9-160159F9F776" : {
          "number" : {
            "_0" : 0.91
          }
        },
        "@752C4F5C-3C27-4A73-B9E4-81A555F9604D" : {
          "number" : {
            "_0" : 1
          }
        },
        "@23E47BE2-9DEB-4BB2-8403-503D18572763" : {
          "number" : {
            "_0" : 0.24
          }
        },
        "@4CAF4E71-3C7A-405E-9142-F4C3490C2A50" : {
          "number" : {
            "_0" : 6
          }
        },
        "@2F20E5D9-3DDB-49D5-A717-F059DF3E1447" : {
          "number" : {
            "_0" : 1
          }
        },
        "@4DF39A4C-004D-4440-B2DB-BF7D67933810" : {
          "number" : {
            "_0" : 1
          }
        },
        "@6A1EAEF8-0807-432C-9228-0FFA8ED7563A" : {
          "number" : {
            "_0" : 0.75
          }
        },
        "@D06FEC6F-4F7D-4799-AB2F-B76A308F2B21" : {
          "number" : {
            "_0" : 6
          }
        }
      }
    },
    {
      "id" : "5A9B6AFA-8FAE-4573-AB78-FC2E7A3CD856",
      "name" : "Canopy",
      "values" : {
        "@3C814FCD-D7FE-40ED-919E-7AA2449F2C0A" : {
          "number" : {
            "_0" : 40
          }
        },
        "@D2D2A08C-9592-4EAE-B985-7FFF7167542E" : {
          "number" : {
            "_0" : 17
          }
        },
        "@EE60F29B-EA01-4CD2-AAF7-65A8F3C4C51B" : {
          "number" : {
            "_0" : 0.39
          }
        },
        "@6F38A258-4D48-44F3-91F9-160159F9F776" : {
          "number" : {
            "_0" : 0.86
          }
        },
        "@752C4F5C-3C27-4A73-B9E4-81A555F9604D" : {
          "number" : {
            "_0" : 2
          }
        },
        "@23E47BE2-9DEB-4BB2-8403-503D18572763" : {
          "number" : {
            "_0" : 0.24
          }
        },
        "@4CAF4E71-3C7A-405E-9142-F4C3490C2A50" : {
          "number" : {
            "_0" : 6
          }
        },
        "@2F20E5D9-3DDB-49D5-A717-F059DF3E1447" : {
          "number" : {
            "_0" : 1
          }
        },
        "@4DF39A4C-004D-4440-B2DB-BF7D67933810" : {
          "number" : {
            "_0" : 1
          }
        },
        "@6A1EAEF8-0807-432C-9228-0FFA8ED7563A" : {
          "number" : {
            "_0" : 1
          }
        },
        "@D06FEC6F-4F7D-4799-AB2F-B76A308F2B21" : {
          "number" : {
            "_0" : 6
          }
        }
      }
    },
    {
      "id" : "4D637FC3-2610-46F2-8C86-6D349032C86E",
      "name" : "Gale",
      "values" : {
        "@3C814FCD-D7FE-40ED-919E-7AA2449F2C0A" : {
          "number" : {
            "_0" : 25
          }
        },
        "@D2D2A08C-9592-4EAE-B985-7FFF7167542E" : {
          "number" : {
            "_0" : 17
          }
        },
        "@EE60F29B-EA01-4CD2-AAF7-65A8F3C4C51B" : {
          "number" : {
            "_0" : 0.39
          }
        },
        "@6F38A258-4D48-44F3-91F9-160159F9F776" : {
          "number" : {
            "_0" : 0.91
          }
        },
        "@752C4F5C-3C27-4A73-B9E4-81A555F9604D" : {
          "number" : {
            "_0" : 3
          }
        },
        "@23E47BE2-9DEB-4BB2-8403-503D18572763" : {
          "number" : {
            "_0" : 0.91
          }
        },
        "@4CAF4E71-3C7A-405E-9142-F4C3490C2A50" : {
          "number" : {
            "_0" : 6
          }
        },
        "@2F20E5D9-3DDB-49D5-A717-F059DF3E1447" : {
          "number" : {
            "_0" : 1
          }
        },
        "@4DF39A4C-004D-4440-B2DB-BF7D67933810" : {
          "number" : {
            "_0" : 1.54
          }
        },
        "@6A1EAEF8-0807-432C-9228-0FFA8ED7563A" : {
          "number" : {
            "_0" : 0.92
          }
        },
        "@D06FEC6F-4F7D-4799-AB2F-B76A308F2B21" : {
          "number" : {
            "_0" : 6
          }
        }
      }
    },
    {
      "id" : "3D469A82-82DD-4316-9784-24AB0F4E7439",
      "name" : "Sing to grow",
      "values" : {
        "@3C814FCD-D7FE-40ED-919E-7AA2449F2C0A" : {
          "number" : {
            "_0" : 29
          }
        },
        "@D2D2A08C-9592-4EAE-B985-7FFF7167542E" : {
          "number" : {
            "_0" : 17
          }
        },
        "@EE60F29B-EA01-4CD2-AAF7-65A8F3C4C51B" : {
          "number" : {
            "_0" : 0.39
          }
        },
        "@6F38A258-4D48-44F3-91F9-160159F9F776" : {
          "number" : {
            "_0" : 0.91
          }
        },
        "@752C4F5C-3C27-4A73-B9E4-81A555F9604D" : {
          "number" : {
            "_0" : 0
          }
        },
        "@23E47BE2-9DEB-4BB2-8403-503D18572763" : {
          "number" : {
            "_0" : 0.08
          }
        },
        "@4CAF4E71-3C7A-405E-9142-F4C3490C2A50" : {
          "number" : {
            "_0" : 15
          }
        },
        "@2F20E5D9-3DDB-49D5-A717-F059DF3E1447" : {
          "number" : {
            "_0" : 1
          }
        },
        "@4DF39A4C-004D-4440-B2DB-BF7D67933810" : {
          "number" : {
            "_0" : 1
          }
        },
        "@6A1EAEF8-0807-432C-9228-0FFA8ED7563A" : {
          "number" : {
            "_0" : 0.43
          }
        },
        "@D06FEC6F-4F7D-4799-AB2F-B76A308F2B21" : {
          "number" : {
            "_0" : 6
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
      "b" : 0.54,
      "g" : 0.93,
      "r" : 0.35
    },
    "duration" : 16,
    "installation" : false,
    "instructions" : "Hold a finger to grow a plant, then lift and plant again. Try one corner per player. Increase Wind and watch the outer leaves move. Clear starts a new garden.",
    "loop" : true,
    "saveState" : false,
    "title" : "Herbarium",
    "typography" : "Rounded",
    "widgets" : [
      {
        "id" : "42113435-6E9D-453C-AEF8-2E06055632BC",
        "kind" : "Presets",
        "name" : "Looks"
      },
      {
        "id" : "83A459A6-090C-4A81-A5A8-B45A10A270AD",
        "kind" : "Slider",
        "name" : "Growth",
        "port" : "6A1EAEF8-0807-432C-9228-0FFA8ED7563A"
      },
      {
        "id" : "FC2AE3B3-DD26-40C3-AE36-13A998A5768C",
        "kind" : "Slider",
        "name" : "Angle",
        "port" : "3C814FCD-D7FE-40ED-919E-7AA2449F2C0A"
      },
      {
        "id" : "54639819-7401-44A8-803E-02D1FC1ED7E8",
        "kind" : "Slider",
        "name" : "Wind",
        "port" : "23E47BE2-9DEB-4BB2-8403-503D18572763"
      },
      {
        "id" : "D2648FED-0B4C-4064-9F6E-E33456A12174",
        "kind" : "Slider",
        "name" : "Species",
        "port" : "752C4F5C-3C27-4A73-B9E4-81A555F9604D"
      },
      {
        "id" : "E6E36425-AA97-4BD1-9E48-DA85303BB154",
        "kind" : "Slider",
        "name" : "Seed",
        "port" : "D2D2A08C-9592-4EAE-B985-7FFF7167542E"
      },
      {
        "id" : "4B71BD25-7985-4246-9978-D5DCAF10E61C",
        "kind" : "Slider",
        "name" : "Generations",
        "port" : "D06FEC6F-4F7D-4799-AB2F-B76A308F2B21"
      },
      {
        "id" : "29F1C841-7ED3-4D28-8E96-61842B05F359",
        "kind" : "Slider",
        "name" : "Height",
        "port" : "6F38A258-4D48-44F3-91F9-160159F9F776"
      },
      {
        "id" : "0F64E477-91E3-4022-A31E-8D6CF3A96E63",
        "kind" : "Slider",
        "name" : "Plant",
        "port" : "2F20E5D9-3DDB-49D5-A717-F059DF3E1447"
      },
      {
        "id" : "4A9D3D31-B644-428C-9B1A-92EA0B4212B0",
        "kind" : "Button",
        "name" : "Clear",
        "port" : "12BF7A08-E780-4269-B451-CAE7C0AC73F0"
      },
      {
        "id" : "A236D1B1-1144-4A68-BD3B-6D3B4D708DFE",
        "kind" : "Slider",
        "name" : "Speed",
        "port" : "4DF39A4C-004D-4440-B2DB-BF7D67933810"
      },
      {
        "id" : "08579310-3F54-44C6-8090-A8D7DCBBC2DF",
        "kind" : "Slider",
        "name" : "Freeze",
        "port" : "96F60286-A6F7-4F39-8F0F-218ABAC22119"
      },
      {
        "id" : "69D7460D-B579-414C-B1CF-A7439B02F30B",
        "kind" : "Slider",
        "name" : "Mic gain",
        "port" : "4CAF4E71-3C7A-405E-9142-F4C3490C2A50"
      },
      {
        "id" : "D84C0A21-30D6-4FCE-865E-26F93ED870F8",
        "kind" : "Slider",
        "name" : "Bloom",
        "port" : "EE60F29B-EA01-4CD2-AAF7-65A8F3C4C51B"
      },
      {
        "id" : "0919BDFB-D530-422B-A541-7B295C6F4F20",
        "kind" : "Multitouch",
        "name" : "Pad"
      }
    ]
  },
  "version" : 10
}
