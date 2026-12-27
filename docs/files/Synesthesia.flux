{
  "cascade" : {
    "junctions" : [

    ],
    "layout" : {
      "steps" : [
        {
          "blend" : 0,
          "bypass" : false,
          "combine" : "Crossfade",
          "decay" : 0.55,
          "delay" : 2,
          "freeze" : false,
          "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
          "independent" : false,
          "locked" : false,
          "mix" : 0.5,
          "title" : "Aether"
        },
        {
          "blend" : 0,
          "bypass" : false,
          "combine" : "Crossfade",
          "decay" : 0.55,
          "delay" : 2,
          "freeze" : false,
          "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
          "independent" : false,
          "locked" : false,
          "mix" : 0.5,
          "title" : "Mercury"
        },
        {
          "blend" : 0,
          "bypass" : false,
          "combine" : "Crossfade",
          "decay" : 0.55,
          "delay" : 2,
          "freeze" : false,
          "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
          "independent" : false,
          "locked" : false,
          "mix" : 0.5,
          "title" : "Chime"
        }
      ]
    },
    "moments" : [

    ],
    "output" : "DC514B59-C037-4C74-B93F-AB45D0B837F8",
    "presets" : [
      {
        "id" : "A79A49E9-89C6-462A-9035-0644B6A34D7F",
        "name" : "Silver",
        "snapshot" : {
          "layout" : {
            "steps" : [
              {
                "blend" : 0,
                "bypass" : false,
                "combine" : "Crossfade",
                "decay" : 0.55,
                "delay" : 2,
                "freeze" : false,
                "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
                "independent" : false,
                "locked" : false,
                "mix" : 0.5,
                "title" : "Aether"
              },
              {
                "blend" : 0,
                "bypass" : false,
                "combine" : "Crossfade",
                "decay" : 0.55,
                "delay" : 2,
                "freeze" : false,
                "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
                "independent" : false,
                "locked" : false,
                "mix" : 0.5,
                "title" : "Mercury"
              },
              {
                "blend" : 0,
                "bypass" : false,
                "combine" : "Crossfade",
                "decay" : 0.55,
                "delay" : 2,
                "freeze" : false,
                "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
                "independent" : false,
                "locked" : false,
                "mix" : 0.5,
                "title" : "Chime"
              }
            ]
          },
          "routes" : [
            {
              "options" : {
                "decay" : 0.5,
                "direct" : false,
                "from" : [
                  0,
                  1
                ],
                "inverted" : false,
                "smoothing" : 0.06,
                "threshold" : 0.5,
                "to" : [
                  0.08,
                  0.85
                ]
              },
              "source" : {
                "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
                "name" : "@B88730A3-580C-4287-BF48-3FFA58EF5869"
              },
              "target" : {
                "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
                "name" : "@3A7A4703-CE96-4D3D-AC2E-0BB4F982B83F"
              }
            },
            {
              "options" : {
                "decay" : 0.5,
                "direct" : false,
                "from" : [
                  0,
                  1
                ],
                "inverted" : false,
                "smoothing" : 0,
                "threshold" : 0.5
              },
              "source" : {
                "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
                "name" : "@C7BFF538-76ED-4BED-BAD1-60EE3258F192"
              },
              "target" : {
                "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
                "name" : "@E6ABE3F9-8FB0-448F-AE9A-933343B7D71E"
              }
            },
            {
              "options" : {
                "decay" : 0.5,
                "direct" : false,
                "from" : [
                  0,
                  1
                ],
                "inverted" : false,
                "smoothing" : 0,
                "threshold" : 0.5
              },
              "source" : {
                "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
                "name" : "@87BD6256-0DAF-4A36-9FA0-4058399FA51B"
              },
              "target" : {
                "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
                "name" : "@D102590D-0F29-4A53-A437-C6B9553C25C7"
              }
            },
            {
              "options" : {
                "decay" : 0.5,
                "direct" : false,
                "from" : [
                  0,
                  0.37
                ],
                "inverted" : false,
                "smoothing" : 0.15,
                "threshold" : 0.5,
                "to" : [
                  0.28,
                  1.35
                ]
              },
              "source" : {
                "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
                "name" : "@9470D967-0595-4852-A63D-D9002BB36B39"
              },
              "target" : {
                "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
                "name" : "@D560FE47-CAA6-4003-A3C9-F8AE701707AE"
              }
            }
          ],
          "settings" : [
            {
              "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
              "name" : "@967CEE11-C924-4A15-A25A-93667167144A"
            },
            {
              "number" : {
                "_0" : 0.32
              }
            },
            {
              "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
              "name" : "Threshold"
            },
            {
              "number" : {
                "_0" : 0.1
              }
            },
            {
              "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
              "name" : "@20BC39AD-B677-4C3F-BE22-98E56B0AE90B"
            },
            {
              "number" : {
                "_0" : 0.24
              }
            },
            {
              "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
              "name" : "@26FBC277-2C89-4026-AE2E-3DDB20640701"
            },
            {
              "number" : {
                "_0" : 0.48
              }
            },
            {
              "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
              "name" : "@2AEC5E53-20B3-4BAB-9573-A2562DCBCF4B"
            },
            {
              "number" : {
                "_0" : 90
              }
            },
            {
              "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
              "name" : "Threshold"
            },
            {
              "number" : {
                "_0" : 0.1
              }
            },
            {
              "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
              "name" : "Threshold"
            },
            {
              "number" : {
                "_0" : 0.1
              }
            },
            {
              "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
              "name" : "Drive"
            },
            {
              "number" : {
                "_0" : 0
              }
            },
            {
              "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
              "name" : "Drive"
            },
            {
              "number" : {
                "_0" : 0
              }
            },
            {
              "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
              "name" : "@67C22EA7-0A89-49EC-B921-2DE939BB5BD9"
            },
            {
              "number" : {
                "_0" : 0.14
              }
            },
            {
              "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
              "name" : "@C64E1031-74C8-4CBE-BAFB-60C1867CC28B"
            },
            {
              "number" : {
                "_0" : 610
              }
            },
            {
              "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
              "name" : "@D560FE47-CAA6-4003-A3C9-F8AE701707AE"
            },
            {
              "number" : {
                "_0" : 0.8
              }
            },
            {
              "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
              "name" : "@725D9B37-8B01-4A78-93E0-7D251B887000"
            },
            {
              "number" : {
                "_0" : 0.34
              }
            },
            {
              "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
              "name" : "@3A7A4703-CE96-4D3D-AC2E-0BB4F982B83F"
            },
            {
              "number" : {
                "_0" : 0.25
              }
            },
            {
              "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
              "name" : "Drive"
            },
            {
              "number" : {
                "_0" : 0
              }
            },
            {
              "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
              "name" : "@A4789D52-359B-4021-BA89-34841535C3E1"
            },
            {
              "number" : {
                "_0" : 0.15
              }
            }
          ]
        }
      },
      {
        "id" : "0738990B-CDD6-4CC6-B9B1-585E490E78ED",
        "name" : "Underwater",
        "snapshot" : {
          "layout" : {
            "steps" : [
              {
                "blend" : 0,
                "bypass" : false,
                "combine" : "Crossfade",
                "decay" : 0.55,
                "delay" : 2,
                "freeze" : false,
                "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
                "independent" : false,
                "locked" : false,
                "mix" : 0.5,
                "title" : "Aether"
              },
              {
                "blend" : 0,
                "bypass" : false,
                "combine" : "Crossfade",
                "decay" : 0.55,
                "delay" : 2,
                "freeze" : false,
                "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
                "independent" : false,
                "locked" : false,
                "mix" : 0.5,
                "title" : "Mercury"
              },
              {
                "blend" : 0,
                "bypass" : false,
                "combine" : "Crossfade",
                "decay" : 0.55,
                "delay" : 2,
                "freeze" : false,
                "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
                "independent" : false,
                "locked" : false,
                "mix" : 0.5,
                "title" : "Chime"
              }
            ]
          },
          "routes" : [
            {
              "options" : {
                "decay" : 0.5,
                "direct" : false,
                "from" : [
                  0,
                  1
                ],
                "inverted" : false,
                "smoothing" : 0.06,
                "threshold" : 0.5,
                "to" : [
                  0.08,
                  0.85
                ]
              },
              "source" : {
                "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
                "name" : "@B88730A3-580C-4287-BF48-3FFA58EF5869"
              },
              "target" : {
                "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
                "name" : "@3A7A4703-CE96-4D3D-AC2E-0BB4F982B83F"
              }
            },
            {
              "options" : {
                "decay" : 0.5,
                "direct" : false,
                "from" : [
                  0,
                  1
                ],
                "inverted" : false,
                "smoothing" : 0,
                "threshold" : 0.5
              },
              "source" : {
                "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
                "name" : "@C7BFF538-76ED-4BED-BAD1-60EE3258F192"
              },
              "target" : {
                "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
                "name" : "@E6ABE3F9-8FB0-448F-AE9A-933343B7D71E"
              }
            },
            {
              "options" : {
                "decay" : 0.5,
                "direct" : false,
                "from" : [
                  0,
                  1
                ],
                "inverted" : false,
                "smoothing" : 0,
                "threshold" : 0.5
              },
              "source" : {
                "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
                "name" : "@87BD6256-0DAF-4A36-9FA0-4058399FA51B"
              },
              "target" : {
                "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
                "name" : "@D102590D-0F29-4A53-A437-C6B9553C25C7"
              }
            },
            {
              "options" : {
                "decay" : 0.5,
                "direct" : false,
                "from" : [
                  0,
                  0.37
                ],
                "inverted" : false,
                "smoothing" : 0.15,
                "threshold" : 0.5,
                "to" : [
                  0.28,
                  1.35
                ]
              },
              "source" : {
                "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
                "name" : "@9470D967-0595-4852-A63D-D9002BB36B39"
              },
              "target" : {
                "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
                "name" : "@D560FE47-CAA6-4003-A3C9-F8AE701707AE"
              }
            }
          ],
          "settings" : [
            {
              "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
              "name" : "Threshold"
            },
            {
              "number" : {
                "_0" : 0.1
              }
            },
            {
              "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
              "name" : "@2AEC5E53-20B3-4BAB-9573-A2562DCBCF4B"
            },
            {
              "number" : {
                "_0" : 54
              }
            },
            {
              "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
              "name" : "@20BC39AD-B677-4C3F-BE22-98E56B0AE90B"
            },
            {
              "number" : {
                "_0" : 0.7
              }
            },
            {
              "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
              "name" : "Drive"
            },
            {
              "number" : {
                "_0" : 0
              }
            },
            {
              "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
              "name" : "@26FBC277-2C89-4026-AE2E-3DDB20640701"
            },
            {
              "number" : {
                "_0" : 0.48
              }
            },
            {
              "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
              "name" : "@3A7A4703-CE96-4D3D-AC2E-0BB4F982B83F"
            },
            {
              "number" : {
                "_0" : 0.25
              }
            },
            {
              "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
              "name" : "@67C22EA7-0A89-49EC-B921-2DE939BB5BD9"
            },
            {
              "number" : {
                "_0" : 0.8
              }
            },
            {
              "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
              "name" : "@967CEE11-C924-4A15-A25A-93667167144A"
            },
            {
              "number" : {
                "_0" : 0.32
              }
            },
            {
              "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
              "name" : "Drive"
            },
            {
              "number" : {
                "_0" : 0
              }
            },
            {
              "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
              "name" : "@C64E1031-74C8-4CBE-BAFB-60C1867CC28B"
            },
            {
              "number" : {
                "_0" : 315
              }
            },
            {
              "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
              "name" : "Drive"
            },
            {
              "number" : {
                "_0" : 0
              }
            },
            {
              "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
              "name" : "Threshold"
            },
            {
              "number" : {
                "_0" : 0.1
              }
            },
            {
              "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
              "name" : "@A4789D52-359B-4021-BA89-34841535C3E1"
            },
            {
              "number" : {
                "_0" : 0.15
              }
            },
            {
              "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
              "name" : "@725D9B37-8B01-4A78-93E0-7D251B887000"
            },
            {
              "number" : {
                "_0" : 0.34
              }
            },
            {
              "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
              "name" : "Threshold"
            },
            {
              "number" : {
                "_0" : 0.1
              }
            },
            {
              "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
              "name" : "@D560FE47-CAA6-4003-A3C9-F8AE701707AE"
            },
            {
              "number" : {
                "_0" : 0.8
              }
            }
          ]
        }
      }
    ]
  },
  "fadeSeconds" : 0,
  "library" : [

  ],
  "links" : [
    {
      "source" : {
        "id" : "DC514B59-C037-4C74-B93F-AB45D0B837F8",
        "name" : "Image"
      },
      "target" : {
        "id" : "8D603049-C514-4802-A5E7-733DA4B22F1C",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
        "name" : "Image"
      },
      "target" : {
        "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
        "name" : "Image"
      },
      "target" : {
        "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
        "name" : "Image"
      },
      "target" : {
        "id" : "DC514B59-C037-4C74-B93F-AB45D0B837F8",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
        "name" : "@B88730A3-580C-4287-BF48-3FFA58EF5869"
      },
      "target" : {
        "id" : "784FA128-6E08-4387-A531-93127F3353BC",
        "name" : "Value"
      }
    },
    {
      "source" : {
        "id" : "784FA128-6E08-4387-A531-93127F3353BC",
        "name" : "Value"
      },
      "target" : {
        "id" : "817D3F1E-4ED8-4761-A912-57DABB31DA5C",
        "name" : "Value"
      }
    },
    {
      "source" : {
        "id" : "817D3F1E-4ED8-4761-A912-57DABB31DA5C",
        "name" : "Value"
      },
      "target" : {
        "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
        "name" : "@3A7A4703-CE96-4D3D-AC2E-0BB4F982B83F"
      }
    },
    {
      "source" : {
        "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
        "name" : "@C7BFF538-76ED-4BED-BAD1-60EE3258F192"
      },
      "target" : {
        "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
        "name" : "@E6ABE3F9-8FB0-448F-AE9A-933343B7D71E"
      }
    },
    {
      "source" : {
        "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
        "name" : "@87BD6256-0DAF-4A36-9FA0-4058399FA51B"
      },
      "target" : {
        "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
        "name" : "@D102590D-0F29-4A53-A437-C6B9553C25C7"
      }
    },
    {
      "source" : {
        "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
        "name" : "@9470D967-0595-4852-A63D-D9002BB36B39"
      },
      "target" : {
        "id" : "0E4839EF-D0FB-446A-B997-2DB8326B6F8C",
        "name" : "Value"
      }
    },
    {
      "source" : {
        "id" : "0E4839EF-D0FB-446A-B997-2DB8326B6F8C",
        "name" : "Value"
      },
      "target" : {
        "id" : "2C1B7C7A-2A7C-4A98-A6FB-605AE0576533",
        "name" : "Value"
      }
    },
    {
      "source" : {
        "id" : "2C1B7C7A-2A7C-4A98-A6FB-605AE0576533",
        "name" : "Value"
      },
      "target" : {
        "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
        "name" : "@D560FE47-CAA6-4003-A3C9-F8AE701707AE"
      }
    }
  ],
  "mappings" : [

  ],
  "patches" : [
    {
      "colors" : {

      },
      "id" : "DC514B59-C037-4C74-B93F-AB45D0B837F8",
      "kind" : "Transform",
      "numbers" : {

      },
      "position" : [
        1005,
        0
      ],
      "title" : "Cascade output"
    },
    {
      "colors" : {

      },
      "id" : "8D603049-C514-4802-A5E7-733DA4B22F1C",
      "kind" : "Render",
      "numbers" : {
        "Glow" : 0
      },
      "position" : [
        1340,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
      "kind" : "Stage",
      "numbers" : {

      },
      "position" : [
        0,
        0
      ],
      "scene" : {
        "fadeSeconds" : 0,
        "library" : [

        ],
        "links" : [
          {
            "source" : {
              "id" : "A26BEE68-8787-43E9-B220-96C40DB4CEB8",
              "name" : "Image"
            },
            "target" : {
              "id" : "406654B5-CE7C-4A73-AFDF-ABE78706E8F2",
              "name" : "Image"
            }
          },
          {
            "source" : {
              "id" : "A26BEE68-8787-43E9-B220-96C40DB4CEB8",
              "name" : "Audio"
            },
            "target" : {
              "id" : "038E85A0-DEEB-4411-8DB0-E4084251FC43",
              "name" : "Audio"
            }
          },
          {
            "source" : {
              "id" : "038E85A0-DEEB-4411-8DB0-E4084251FC43",
              "name" : "Audio"
            },
            "target" : {
              "id" : "59724554-94AC-426E-9B9A-AB06522F147E",
              "name" : "Audio"
            }
          }
        ],
        "mappings" : [

        ],
        "patches" : [
          {
            "colors" : {

            },
            "id" : "A26BEE68-8787-43E9-B220-96C40DB4CEB8",
            "kind" : "Aether",
            "numbers" : {
              "Level" : 0.48,
              "Mode" : 1,
              "Spread" : 0.52,
              "Tone" : 0.34
            },
            "position" : [
              0,
              0
            ]
          },
          {
            "colors" : {

            },
            "id" : "038E85A0-DEEB-4411-8DB0-E4084251FC43",
            "kind" : "Audio Follower",
            "numbers" : {
              "Gain" : 4,
              "Release" : 0.32,
              "Threshold" : 0.14
            },
            "position" : [
              325,
              270
            ]
          },
          {
            "colors" : {

            },
            "id" : "59724554-94AC-426E-9B9A-AB06522F147E",
            "kind" : "Audio Output",
            "numbers" : {

            },
            "position" : [
              635,
              270
            ]
          },
          {
            "colors" : {

            },
            "id" : "406654B5-CE7C-4A73-AFDF-ABE78706E8F2",
            "kind" : "Render",
            "numbers" : {

            },
            "position" : [
              325,
              0
            ]
          }
        ],
        "ports" : [
          {
            "direction" : "input",
            "id" : "725D9B37-8B01-4A78-93E0-7D251B887000",
            "label" : "Tone",
            "signal" : "number",
            "socket" : {
              "id" : "A26BEE68-8787-43E9-B220-96C40DB4CEB8",
              "name" : "Tone"
            }
          },
          {
            "direction" : "input",
            "id" : "67C22EA7-0A89-49EC-B921-2DE939BB5BD9",
            "label" : "Release",
            "signal" : "number",
            "socket" : {
              "id" : "A26BEE68-8787-43E9-B220-96C40DB4CEB8",
              "name" : "Release"
            }
          },
          {
            "direction" : "input",
            "id" : "2AEC5E53-20B3-4BAB-9573-A2562DCBCF4B",
            "label" : "Low",
            "signal" : "number",
            "socket" : {
              "id" : "A26BEE68-8787-43E9-B220-96C40DB4CEB8",
              "name" : "Low"
            }
          },
          {
            "direction" : "input",
            "id" : "26FBC277-2C89-4026-AE2E-3DDB20640701",
            "label" : "Level",
            "signal" : "number",
            "socket" : {
              "id" : "A26BEE68-8787-43E9-B220-96C40DB4CEB8",
              "name" : "Level"
            }
          },
          {
            "direction" : "output",
            "id" : "B88730A3-580C-4287-BF48-3FFA58EF5869",
            "label" : "Loudness",
            "signal" : "number",
            "socket" : {
              "id" : "038E85A0-DEEB-4411-8DB0-E4084251FC43",
              "name" : "Value"
            }
          },
          {
            "direction" : "output",
            "id" : "C7BFF538-76ED-4BED-BAD1-60EE3258F192",
            "label" : "Attack",
            "signal" : "event",
            "socket" : {
              "id" : "038E85A0-DEEB-4411-8DB0-E4084251FC43",
              "name" : "Pulse"
            }
          }
        ],
        "presets" : [

        ],
        "version" : 10
      },
      "title" : "Aether"
    },
    {
      "colors" : {

      },
      "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
      "kind" : "Stage",
      "numbers" : {

      },
      "position" : [
        335,
        0
      ],
      "scene" : {
        "fadeSeconds" : 0,
        "library" : [

        ],
        "links" : [
          {
            "source" : {
              "id" : "7A47B57C-4B6E-4C73-97D1-CE7E024C5564",
              "name" : "Image"
            },
            "target" : {
              "id" : "E3663C7A-BCD6-40C4-B88D-A5C49A726C7A",
              "name" : "Image"
            }
          },
          {
            "source" : {
              "id" : "E3663C7A-BCD6-40C4-B88D-A5C49A726C7A",
              "name" : "Image"
            },
            "target" : {
              "id" : "05D1C5D1-7898-4FB1-8357-E9363168F891",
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
            "id" : "7A47B57C-4B6E-4C73-97D1-CE7E024C5564",
            "kind" : "Scene Input",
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
            "id" : "E3663C7A-BCD6-40C4-B88D-A5C49A726C7A",
            "kind" : "Liquid",
            "numbers" : {
              "Force" : 1.2,
              "Reflection" : 0.32,
              "Threshold" : 0.06,
              "Waves" : 0.25
            },
            "position" : [
              310,
              0
            ]
          },
          {
            "colors" : {

            },
            "id" : "05D1C5D1-7898-4FB1-8357-E9363168F891",
            "kind" : "Render",
            "numbers" : {
              "Glow" : 0
            },
            "position" : [
              620,
              0
            ]
          }
        ],
        "ports" : [
          {
            "direction" : "input",
            "id" : "3A7A4703-CE96-4D3D-AC2E-0BB4F982B83F",
            "label" : "Waves",
            "signal" : "number",
            "socket" : {
              "id" : "E3663C7A-BCD6-40C4-B88D-A5C49A726C7A",
              "name" : "Waves"
            }
          },
          {
            "direction" : "input",
            "id" : "967CEE11-C924-4A15-A25A-93667167144A",
            "label" : "Reflection",
            "signal" : "number",
            "socket" : {
              "id" : "E3663C7A-BCD6-40C4-B88D-A5C49A726C7A",
              "name" : "Reflection"
            }
          },
          {
            "direction" : "input",
            "id" : "E6ABE3F9-8FB0-448F-AE9A-933343B7D71E",
            "label" : "Impulse",
            "signal" : "event",
            "socket" : {
              "id" : "E3663C7A-BCD6-40C4-B88D-A5C49A726C7A",
              "name" : "Trigger"
            }
          },
          {
            "direction" : "input",
            "id" : "20BC39AD-B677-4C3F-BE22-98E56B0AE90B",
            "label" : "Viscosity",
            "signal" : "number",
            "socket" : {
              "id" : "E3663C7A-BCD6-40C4-B88D-A5C49A726C7A",
              "name" : "Viscosity"
            }
          },
          {
            "direction" : "output",
            "id" : "87BD6256-0DAF-4A36-9FA0-4058399FA51B",
            "label" : "Impact",
            "signal" : "event",
            "socket" : {
              "id" : "E3663C7A-BCD6-40C4-B88D-A5C49A726C7A",
              "name" : "Impact"
            }
          },
          {
            "direction" : "output",
            "id" : "9470D967-0595-4852-A63D-D9002BB36B39",
            "label" : "Energy",
            "signal" : "number",
            "socket" : {
              "id" : "E3663C7A-BCD6-40C4-B88D-A5C49A726C7A",
              "name" : "Energy"
            }
          }
        ],
        "presets" : [

        ],
        "version" : 10
      },
      "title" : "Mercury"
    },
    {
      "colors" : {

      },
      "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
      "kind" : "Stage",
      "numbers" : {

      },
      "position" : [
        670,
        0
      ],
      "scene" : {
        "fadeSeconds" : 0,
        "library" : [

        ],
        "links" : [
          {
            "source" : {
              "id" : "955EFC3E-CC01-41A6-AFAA-A409E26D4B5C",
              "name" : "Image"
            },
            "target" : {
              "id" : "FA3E17CE-D9C0-4A45-BAF3-04B97F13ADFD",
              "name" : "Image"
            }
          },
          {
            "source" : {
              "id" : "FA3E17CE-D9C0-4A45-BAF3-04B97F13ADFD",
              "name" : "Image"
            },
            "target" : {
              "id" : "75402F7F-CF22-452A-838E-12E2D1A01E10",
              "name" : "Image"
            }
          },
          {
            "source" : {
              "id" : "D0CE979C-00F6-48D8-BB25-AA154393EE29",
              "name" : "Audio"
            },
            "target" : {
              "id" : "36A87093-FE17-4F98-8E2D-2306BF7DB60D",
              "name" : "Audio"
            }
          },
          {
            "source" : {
              "id" : "36A87093-FE17-4F98-8E2D-2306BF7DB60D",
              "name" : "Audio"
            },
            "target" : {
              "id" : "D3449673-90DD-4CA1-B2A4-8C1A7955884B",
              "name" : "Audio"
            }
          }
        ],
        "mappings" : [

        ],
        "patches" : [
          {
            "colors" : {

            },
            "id" : "955EFC3E-CC01-41A6-AFAA-A409E26D4B5C",
            "kind" : "Scene Input",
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
            "id" : "FA3E17CE-D9C0-4A45-BAF3-04B97F13ADFD",
            "kind" : "Bloom",
            "numbers" : {
              "Radius" : 22
            },
            "position" : [
              320,
              0
            ]
          },
          {
            "colors" : {

            },
            "id" : "75402F7F-CF22-452A-838E-12E2D1A01E10",
            "kind" : "Render",
            "numbers" : {

            },
            "position" : [
              645,
              0
            ]
          },
          {
            "colors" : {

            },
            "id" : "D0CE979C-00F6-48D8-BB25-AA154393EE29",
            "kind" : "Voice Manager",
            "numbers" : {
              "Frequency" : 610,
              "Level" : 0.15,
              "Release" : 0.66
            },
            "position" : [
              0,
              290
            ]
          },
          {
            "colors" : {

            },
            "id" : "36A87093-FE17-4F98-8E2D-2306BF7DB60D",
            "kind" : "Reverb",
            "numbers" : {
              "Mix" : 0.44
            },
            "position" : [
              320,
              290
            ]
          },
          {
            "colors" : {

            },
            "id" : "D3449673-90DD-4CA1-B2A4-8C1A7955884B",
            "kind" : "Audio Output",
            "numbers" : {

            },
            "position" : [
              645,
              290
            ]
          }
        ],
        "ports" : [
          {
            "direction" : "input",
            "id" : "D560FE47-CAA6-4003-A3C9-F8AE701707AE",
            "label" : "Intensity",
            "signal" : "number",
            "socket" : {
              "id" : "FA3E17CE-D9C0-4A45-BAF3-04B97F13ADFD",
              "name" : "Intensity"
            }
          },
          {
            "direction" : "input",
            "id" : "D102590D-0F29-4A53-A437-C6B9553C25C7",
            "label" : "Impulse",
            "signal" : "event",
            "socket" : {
              "id" : "D0CE979C-00F6-48D8-BB25-AA154393EE29",
              "name" : "Trigger"
            }
          },
          {
            "direction" : "input",
            "id" : "A4789D52-359B-4021-BA89-34841535C3E1",
            "label" : "Level",
            "signal" : "number",
            "socket" : {
              "id" : "D0CE979C-00F6-48D8-BB25-AA154393EE29",
              "name" : "Level"
            }
          },
          {
            "direction" : "input",
            "id" : "C64E1031-74C8-4CBE-BAFB-60C1867CC28B",
            "label" : "Frequency",
            "signal" : "number",
            "socket" : {
              "id" : "D0CE979C-00F6-48D8-BB25-AA154393EE29",
              "name" : "Frequency"
            }
          }
        ],
        "presets" : [

        ],
        "version" : 10
      },
      "title" : "Chime"
    },
    {
      "colors" : {

      },
      "id" : "784FA128-6E08-4387-A531-93127F3353BC",
      "kind" : "Range",
      "numbers" : {
        "From max" : 1,
        "From min" : 0,
        "To max" : 0.85,
        "To min" : 0.08
      },
      "position" : [
        0,
        1100
      ],
      "text" : "Flux.Cascade.Route"
    },
    {
      "colors" : {

      },
      "id" : "817D3F1E-4ED8-4761-A912-57DABB31DA5C",
      "kind" : "Smooth",
      "numbers" : {
        "Seconds" : 0.06
      },
      "position" : [
        305,
        1100
      ],
      "text" : "Flux.Cascade.Route"
    },
    {
      "colors" : {

      },
      "id" : "0E4839EF-D0FB-446A-B997-2DB8326B6F8C",
      "kind" : "Range",
      "numbers" : {
        "From max" : 0.37,
        "From min" : 0,
        "To max" : 1.35,
        "To min" : 0.28
      },
      "position" : [
        0,
        1390
      ],
      "text" : "Flux.Cascade.Route"
    },
    {
      "colors" : {

      },
      "id" : "2C1B7C7A-2A7C-4A98-A6FB-605AE0576533",
      "kind" : "Smooth",
      "numbers" : {
        "Seconds" : 0.15
      },
      "position" : [
        305,
        1390
      ],
      "text" : "Flux.Cascade.Route"
    }
  ],
  "ports" : [
    {
      "direction" : "input",
      "id" : "406D7A56-5710-45D5-B753-124B76965E5D",
      "label" : "Timbre",
      "signal" : "number",
      "socket" : {
        "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
        "name" : "@725D9B37-8B01-4A78-93E0-7D251B887000"
      }
    },
    {
      "direction" : "input",
      "id" : "BCC9EECE-CBF0-441A-9985-1B84CF4A7534",
      "label" : "Release",
      "signal" : "number",
      "socket" : {
        "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
        "name" : "@67C22EA7-0A89-49EC-B921-2DE939BB5BD9"
      }
    },
    {
      "direction" : "input",
      "id" : "A51AFEE8-426E-4C8A-983B-29D018E4F188",
      "label" : "Aether level",
      "signal" : "number",
      "socket" : {
        "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
        "name" : "@26FBC277-2C89-4026-AE2E-3DDB20640701"
      }
    },
    {
      "direction" : "input",
      "id" : "87818A41-AD5E-44FF-BD77-4A4CD621ADAC",
      "label" : "Reflection",
      "signal" : "number",
      "socket" : {
        "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
        "name" : "@967CEE11-C924-4A15-A25A-93667167144A"
      }
    },
    {
      "direction" : "input",
      "id" : "B2A8D0F3-A10F-4F3C-9C51-AC0D7BBD3E1C",
      "label" : "Chime level",
      "signal" : "number",
      "socket" : {
        "id" : "B3CF931A-171D-4677-9EEA-0AA3854DDA92",
        "name" : "@A4789D52-359B-4021-BA89-34841535C3E1"
      }
    },
    {
      "direction" : "output",
      "id" : "EC3FF73A-7FDB-4CE1-AF21-2D5EB940E2D9",
      "label" : "Loudness",
      "signal" : "number",
      "socket" : {
        "id" : "509FE677-D713-469B-8B08-22A01CB9364D",
        "name" : "@B88730A3-580C-4287-BF48-3FFA58EF5869"
      }
    },
    {
      "direction" : "output",
      "id" : "527E19AC-FD98-49B6-BC06-E978678B1411",
      "label" : "Energy",
      "signal" : "number",
      "socket" : {
        "id" : "99F079B5-FC83-45CA-B64C-048D34579F50",
        "name" : "@9470D967-0595-4852-A63D-D9002BB36B39"
      }
    }
  ],
  "presets" : [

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
      "g" : 0.58,
      "r" : 0.82
    },
    "duration" : 16,
    "installation" : false,
    "instructions" : "Enable Sound. Glide right to raise pitch and up to get louder. Aether sends waves into Mercury. Its impacts ring a second voice.",
    "loop" : true,
    "saveState" : false,
    "title" : "Synesthesia",
    "typography" : "Rounded",
    "widgets" : [
      {
        "id" : "D3A37DF7-E931-4BC5-AFC1-044FDAB4635E",
        "kind" : "Slider",
        "name" : "Timbre",
        "port" : "406D7A56-5710-45D5-B753-124B76965E5D"
      },
      {
        "id" : "31CDE300-8345-40DC-A0E1-F6CC510DE637",
        "kind" : "Slider",
        "name" : "Release",
        "port" : "BCC9EECE-CBF0-441A-9985-1B84CF4A7534"
      },
      {
        "id" : "6CBA4AC2-B431-4B56-939D-A6B69EA860BD",
        "kind" : "Slider",
        "name" : "Aether level",
        "port" : "A51AFEE8-426E-4C8A-983B-29D018E4F188"
      },
      {
        "id" : "E6338B71-E0E4-4F26-9236-E09195DC53BE",
        "kind" : "Slider",
        "name" : "Reflection",
        "port" : "87818A41-AD5E-44FF-BD77-4A4CD621ADAC"
      },
      {
        "id" : "F15BEE2B-2189-43C7-8701-DAF39A571E96",
        "kind" : "Slider",
        "name" : "Chime level",
        "port" : "B2A8D0F3-A10F-4F3C-9C51-AC0D7BBD3E1C"
      },
      {
        "id" : "8A4E7AD2-234A-40A3-B9DD-55E65B57560D",
        "kind" : "Meter",
        "name" : "Loudness",
        "port" : "EC3FF73A-7FDB-4CE1-AF21-2D5EB940E2D9"
      },
      {
        "id" : "49DB4EB9-C5FF-4DED-A3FF-6C4BE9106318",
        "kind" : "Meter",
        "name" : "Energy",
        "port" : "527E19AC-FD98-49B6-BC06-E978678B1411"
      },
      {
        "id" : "0874C9D3-65E9-42C4-839A-C5991BA82A20",
        "kind" : "Multitouch",
        "name" : "Pad"
      }
    ]
  },
  "version" : 10
}