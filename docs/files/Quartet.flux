{
  "fadeSeconds" : 0,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "8402EC10-62E7-43B4-90A4-4BE681E9F209",
        "name" : "Image"
      },
      "target" : {
        "id" : "D3888717-ECCB-40B9-A5C6-74B32F8C18D8",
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
      "id" : "8402EC10-62E7-43B4-90A4-4BE681E9F209",
      "kind" : "Four Voices",
      "numbers" : {
        "Air" : 0.9,
        "Focus X" : 0.5,
        "Focus Y" : 0.5,
        "Lens" : 0.65,
        "Sparks" : 0.95,
        "Sun" : 0.9
      },
      "position" : [
        920,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "D3888717-ECCB-40B9-A5C6-74B32F8C18D8",
      "kind" : "Render",
      "numbers" : {
        "Glow" : 0.18
      },
      "position" : [
        1250,
        0
      ]
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "EDE8BC94-9649-4D04-918E-B91F42468376",
      "label" : "Air",
      "signal" : "number",
      "socket" : {
        "id" : "8402EC10-62E7-43B4-90A4-4BE681E9F209",
        "name" : "Air"
      }
    },
    {
      "direction" : "input",
      "id" : "F98AD171-B678-4A50-A128-13A9B4C7F6E3",
      "label" : "Sparks",
      "signal" : "number",
      "socket" : {
        "id" : "8402EC10-62E7-43B4-90A4-4BE681E9F209",
        "name" : "Sparks"
      }
    },
    {
      "direction" : "input",
      "id" : "26C2B8CE-435E-4632-838C-BED71DFCB1B5",
      "label" : "Lens",
      "signal" : "number",
      "socket" : {
        "id" : "8402EC10-62E7-43B4-90A4-4BE681E9F209",
        "name" : "Lens"
      }
    },
    {
      "direction" : "input",
      "id" : "F64A5869-A482-40AD-A097-8AB9257EE35F",
      "label" : "Sun",
      "signal" : "number",
      "socket" : {
        "id" : "8402EC10-62E7-43B4-90A4-4BE681E9F209",
        "name" : "Sun"
      }
    },
    {
      "direction" : "input",
      "id" : "CA078DA8-3899-4FF8-81BB-FB4ADE17D655",
      "label" : "Reset",
      "signal" : "event",
      "socket" : {
        "id" : "8402EC10-62E7-43B4-90A4-4BE681E9F209",
        "name" : "Reset"
      }
    },
    {
      "direction" : "input",
      "id" : "877E342A-2AE5-4B6F-8ED7-DC8689F6A44C",
      "label" : "Focus X",
      "signal" : "number",
      "socket" : {
        "id" : "8402EC10-62E7-43B4-90A4-4BE681E9F209",
        "name" : "Focus X"
      }
    },
    {
      "direction" : "input",
      "id" : "9A9C381E-8D56-4488-B0EE-A38FC64808BD",
      "label" : "Focus Y",
      "signal" : "number",
      "socket" : {
        "id" : "8402EC10-62E7-43B4-90A4-4BE681E9F209",
        "name" : "Focus Y"
      }
    },
    {
      "direction" : "input",
      "id" : "69712132-E3C8-4536-BBDD-334F6160A9A4",
      "label" : "Speed",
      "signal" : "number",
      "socket" : {
        "id" : "8402EC10-62E7-43B4-90A4-4BE681E9F209",
        "name" : "Speed"
      }
    }
  ],
  "presets" : [
    {
      "id" : "D8904DFA-AE47-4F40-82C7-F2EC93373D40",
      "name" : "Overture",
      "values" : {
        "@26C2B8CE-435E-4632-838C-BED71DFCB1B5" : {
          "number" : {
            "_0" : 0.65
          }
        },
        "@877E342A-2AE5-4B6F-8ED7-DC8689F6A44C" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@9A9C381E-8D56-4488-B0EE-A38FC64808BD" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@EDE8BC94-9649-4D04-918E-B91F42468376" : {
          "number" : {
            "_0" : 0.9
          }
        },
        "@F64A5869-A482-40AD-A097-8AB9257EE35F" : {
          "number" : {
            "_0" : 0.9
          }
        },
        "@F98AD171-B678-4A50-A128-13A9B4C7F6E3" : {
          "number" : {
            "_0" : 0.95
          }
        }
      }
    },
    {
      "id" : "AFB74089-69CE-4AF2-A427-80669E9A5B3F",
      "name" : "Embers",
      "values" : {
        "@26C2B8CE-435E-4632-838C-BED71DFCB1B5" : {
          "number" : {
            "_0" : 0.18
          }
        },
        "@877E342A-2AE5-4B6F-8ED7-DC8689F6A44C" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@9A9C381E-8D56-4488-B0EE-A38FC64808BD" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@EDE8BC94-9649-4D04-918E-B91F42468376" : {
          "number" : {
            "_0" : 0.9
          }
        },
        "@F64A5869-A482-40AD-A097-8AB9257EE35F" : {
          "number" : {
            "_0" : 0.32
          }
        },
        "@F98AD171-B678-4A50-A128-13A9B4C7F6E3" : {
          "number" : {
            "_0" : 0.95
          }
        }
      }
    },
    {
      "id" : "6D331C75-1F95-4925-AB83-AA51F6D88DF1",
      "name" : "Rush",
      "values" : {
        "@26C2B8CE-435E-4632-838C-BED71DFCB1B5" : {
          "number" : {
            "_0" : 1
          }
        },
        "@877E342A-2AE5-4B6F-8ED7-DC8689F6A44C" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@9A9C381E-8D56-4488-B0EE-A38FC64808BD" : {
          "number" : {
            "_0" : 0.5
          }
        },
        "@EDE8BC94-9649-4D04-918E-B91F42468376" : {
          "number" : {
            "_0" : 0.9
          }
        },
        "@F64A5869-A482-40AD-A097-8AB9257EE35F" : {
          "number" : {
            "_0" : 1
          }
        },
        "@F98AD171-B678-4A50-A128-13A9B4C7F6E3" : {
          "number" : {
            "_0" : 0.95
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
      "b" : 0.39,
      "g" : 0.48,
      "r" : 1
    },
    "duration" : 16,
    "installation" : false,
    "instructions" : "Drag to record. Lift to loop. Tap a take to mute or resume. Top left air, top right sparks, bottom left lens, bottom right sun.",
    "loop" : true,
    "saveState" : false,
    "title" : "Quartet",
    "typography" : "Rounded",
    "widgets" : [
      {
        "id" : "476F23E2-604B-4BBB-8706-27606E5F88D1",
        "kind" : "Presets",
        "name" : "Looks"
      },
      {
        "id" : "BF99BE6B-97DE-42A7-B939-B17A31FE8FBA",
        "kind" : "Knob",
        "name" : "Air",
        "port" : "EDE8BC94-9649-4D04-918E-B91F42468376"
      },
      {
        "id" : "94B6BECC-B215-47E4-8238-1B17FC349FB5",
        "kind" : "Knob",
        "name" : "Sparks",
        "port" : "F98AD171-B678-4A50-A128-13A9B4C7F6E3"
      },
      {
        "id" : "1F993DA4-B5F5-4596-A6BB-0CC9DAC93464",
        "kind" : "Slider",
        "name" : "Lens",
        "port" : "26C2B8CE-435E-4632-838C-BED71DFCB1B5"
      },
      {
        "id" : "245AADC0-5B98-4B75-B581-B9E3817F63B1",
        "kind" : "Slider",
        "name" : "Sun",
        "port" : "F64A5869-A482-40AD-A097-8AB9257EE35F"
      },
      {
        "id" : "65C61A71-E620-4E49-B172-7CFE6D5E1BFA",
        "kind" : "Slider",
        "name" : "Speed",
        "port" : "69712132-E3C8-4536-BBDD-334F6160A9A4"
      },
      {
        "id" : "3633E7C2-E6FF-4B5D-8150-D43F49EA7348",
        "kind" : "XY pad",
        "name" : "Focus X \/ Focus Y",
        "port" : "877E342A-2AE5-4B6F-8ED7-DC8689F6A44C",
        "second" : "9A9C381E-8D56-4488-B0EE-A38FC64808BD"
      },
      {
        "id" : "EAA2EEC0-FFCF-49B5-9179-09C93E884D89",
        "kind" : "Button",
        "name" : "Reset",
        "port" : "CA078DA8-3899-4FF8-81BB-FB4ADE17D655"
      },
      {
        "id" : "29229BE1-231B-4110-B9E2-2471EC797B29",
        "kind" : "Multitouch",
        "name" : "Play"
      }
    ]
  },
  "version" : 10
}