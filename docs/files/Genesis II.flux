{
  "cascade" : {
    "junctions" : [
      "C4D75B17-318D-45F3-97E6-BBDC44D34C8A"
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
          "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
          "independent" : false,
          "locked" : false,
          "mix" : 0.5,
          "title" : "Terrarium"
        },
        {
          "blend" : 0,
          "bypass" : false,
          "combine" : "Crossfade",
          "decay" : 0.55,
          "delay" : 2,
          "freeze" : false,
          "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
          "independent" : false,
          "locked" : false,
          "mix" : 0.5,
          "title" : "Globe"
        },
        {
          "blend" : 0,
          "branch" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
          "bypass" : false,
          "combine" : "Blend",
          "decay" : 0.55,
          "delay" : 2,
          "freeze" : false,
          "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
          "independent" : true,
          "locked" : false,
          "mix" : 1,
          "title" : "Confluence"
        },
        {
          "blend" : 0,
          "bypass" : false,
          "combine" : "Crossfade",
          "decay" : 0.55,
          "delay" : 2,
          "freeze" : false,
          "id" : "22EE11AE-6E5A-40D8-BE2A-EE0C812DC77B",
          "independent" : false,
          "locked" : false,
          "mix" : 0.5,
          "title" : "Dawn"
        }
      ]
    },
    "moments" : [

    ],
    "output" : "585CD597-8B21-44F9-AC94-B5FC4C2BFED9",
    "presets" : [
      {
        "id" : "4DD4D1C2-AFD7-473D-83C9-8C8EDE98F1CC",
        "name" : "Biosphere",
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
                "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
                "independent" : false,
                "locked" : false,
                "mix" : 0.5,
                "title" : "Terrarium"
              },
              {
                "blend" : 0,
                "bypass" : false,
                "combine" : "Crossfade",
                "decay" : 0.55,
                "delay" : 2,
                "freeze" : false,
                "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
                "independent" : false,
                "locked" : false,
                "mix" : 0.5,
                "title" : "Globe"
              },
              {
                "blend" : 0,
                "branch" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
                "bypass" : false,
                "combine" : "Blend",
                "decay" : 0.55,
                "delay" : 2,
                "freeze" : false,
                "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
                "independent" : true,
                "locked" : false,
                "mix" : 1,
                "title" : "Confluence"
              },
              {
                "blend" : 0,
                "bypass" : false,
                "combine" : "Crossfade",
                "decay" : 0.55,
                "delay" : 2,
                "freeze" : false,
                "id" : "22EE11AE-6E5A-40D8-BE2A-EE0C812DC77B",
                "independent" : false,
                "locked" : false,
                "mix" : 0.5,
                "title" : "Dawn"
              }
            ]
          },
          "routes" : [
            {
              "options" : {
                "decay" : 0.65,
                "direct" : false,
                "from" : [
                  0,
                  1
                ],
                "inverted" : false,
                "smoothing" : 0,
                "threshold" : 0.5,
                "to" : [
                  0.02,
                  0.23
                ]
              },
              "source" : {
                "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
                "name" : "@5DE421AA-BF4F-4930-8AD3-F5AE3C4B316F"
              },
              "target" : {
                "id" : "22EE11AE-6E5A-40D8-BE2A-EE0C812DC77B",
                "name" : "@CA814457-B974-460A-8A03-FB4B812660C6"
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
                "smoothing" : 0.42,
                "threshold" : 0.5,
                "to" : [
                  0.04,
                  0.46
                ]
              },
              "source" : {
                "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
                "name" : "@06FF052F-0FC2-4E29-920A-9AA38BCB5CF0"
              },
              "target" : {
                "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
                "name" : "@B2FB3F1F-D3FF-46C4-A310-E9E4D8EF6D11"
              }
            }
          ],
          "settings" : [
            {
              "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
              "name" : "@C7282FBE-A552-44F3-802E-B5D3ED8EC949"
            },
            {
              "number" : {
                "_0" : 0.16
              }
            },
            {
              "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
              "name" : "Threshold"
            },
            {
              "number" : {
                "_0" : 0.1
              }
            },
            {
              "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
              "name" : "@3BC885C2-DFDB-4592-AC33-53E62EF17758"
            },
            {
              "number" : {
                "_0" : 0.68
              }
            },
            {
              "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
              "name" : "@A6E7C9D9-B120-4A1F-8F0C-36FF8605CC24"
            },
            {
              "number" : {
                "_0" : 1
              }
            },
            {
              "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
              "name" : "@D6FE8706-4CB3-4890-9430-F95A02BD6EE8"
            },
            {
              "number" : {
                "_0" : 0.52
              }
            },
            {
              "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
              "name" : "@3F9C4961-7F03-46C8-B798-BFD91AE9097F"
            },
            {
              "number" : {
                "_0" : 0.16
              }
            },
            {
              "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
              "name" : "@BABD90EE-4470-4563-A921-6CAA16DFB6D0"
            },
            {
              "number" : {
                "_0" : 0.6
              }
            },
            {
              "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
              "name" : "Drive"
            },
            {
              "number" : {
                "_0" : 0
              }
            },
            {
              "id" : "22EE11AE-6E5A-40D8-BE2A-EE0C812DC77B",
              "name" : "Drive"
            },
            {
              "number" : {
                "_0" : 0
              }
            },
            {
              "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
              "name" : "Threshold"
            },
            {
              "number" : {
                "_0" : 0.1
              }
            },
            {
              "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
              "name" : "@28450362-65B1-4CB7-B0CC-34753C9749FF"
            },
            {
              "number" : {
                "_0" : 3.22
              }
            },
            {
              "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
              "name" : "@B2FB3F1F-D3FF-46C4-A310-E9E4D8EF6D11"
            },
            {
              "number" : {
                "_0" : 0.08
              }
            },
            {
              "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
              "name" : "Drive"
            },
            {
              "number" : {
                "_0" : 0
              }
            },
            {
              "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
              "name" : "@6473C68B-2B21-4863-9072-C77774662BA9"
            },
            {
              "number" : {
                "_0" : 1
              }
            },
            {
              "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
              "name" : "@D6B3AF31-5DCF-4945-BE8A-13A6450B9006"
            },
            {
              "number" : {
                "_0" : 18
              }
            },
            {
              "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
              "name" : "@846FBF5B-D3B4-4176-BDB8-D2D4D93521A4"
            },
            {
              "number" : {
                "_0" : 0.66
              }
            },
            {
              "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
              "name" : "Threshold"
            },
            {
              "number" : {
                "_0" : 0.1
              }
            },
            {
              "id" : "22EE11AE-6E5A-40D8-BE2A-EE0C812DC77B",
              "name" : "Threshold"
            },
            {
              "number" : {
                "_0" : 0.1
              }
            },
            {
              "id" : "22EE11AE-6E5A-40D8-BE2A-EE0C812DC77B",
              "name" : "@CA814457-B974-460A-8A03-FB4B812660C6"
            },
            {
              "number" : {
                "_0" : 0.25
              }
            },
            {
              "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
              "name" : "Drive"
            },
            {
              "number" : {
                "_0" : 0
              }
            }
          ]
        }
      },
      {
        "id" : "35C29F83-19FB-4A4D-A82D-0C61F178DF9A",
        "name" : "Spring tide",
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
                "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
                "independent" : false,
                "locked" : false,
                "mix" : 0.5,
                "title" : "Terrarium"
              },
              {
                "blend" : 0,
                "bypass" : false,
                "combine" : "Crossfade",
                "decay" : 0.55,
                "delay" : 2,
                "freeze" : false,
                "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
                "independent" : false,
                "locked" : false,
                "mix" : 0.5,
                "title" : "Globe"
              },
              {
                "blend" : 0,
                "branch" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
                "bypass" : false,
                "combine" : "Blend",
                "decay" : 0.55,
                "delay" : 2,
                "freeze" : false,
                "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
                "independent" : true,
                "locked" : false,
                "mix" : 1,
                "title" : "Confluence"
              },
              {
                "blend" : 0,
                "bypass" : false,
                "combine" : "Crossfade",
                "decay" : 0.55,
                "delay" : 2,
                "freeze" : false,
                "id" : "22EE11AE-6E5A-40D8-BE2A-EE0C812DC77B",
                "independent" : false,
                "locked" : false,
                "mix" : 0.5,
                "title" : "Dawn"
              }
            ]
          },
          "routes" : [
            {
              "options" : {
                "decay" : 0.65,
                "direct" : false,
                "from" : [
                  0,
                  1
                ],
                "inverted" : false,
                "smoothing" : 0,
                "threshold" : 0.5,
                "to" : [
                  0.02,
                  0.23
                ]
              },
              "source" : {
                "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
                "name" : "@5DE421AA-BF4F-4930-8AD3-F5AE3C4B316F"
              },
              "target" : {
                "id" : "22EE11AE-6E5A-40D8-BE2A-EE0C812DC77B",
                "name" : "@CA814457-B974-460A-8A03-FB4B812660C6"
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
                "smoothing" : 0.42,
                "threshold" : 0.5,
                "to" : [
                  0.04,
                  0.46
                ]
              },
              "source" : {
                "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
                "name" : "@06FF052F-0FC2-4E29-920A-9AA38BCB5CF0"
              },
              "target" : {
                "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
                "name" : "@B2FB3F1F-D3FF-46C4-A310-E9E4D8EF6D11"
              }
            }
          ],
          "settings" : [
            {
              "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
              "name" : "@6473C68B-2B21-4863-9072-C77774662BA9"
            },
            {
              "number" : {
                "_0" : 1.7
              }
            },
            {
              "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
              "name" : "@846FBF5B-D3B4-4176-BDB8-D2D4D93521A4"
            },
            {
              "number" : {
                "_0" : 0.92
              }
            },
            {
              "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
              "name" : "Drive"
            },
            {
              "number" : {
                "_0" : 0
              }
            },
            {
              "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
              "name" : "@3BC885C2-DFDB-4592-AC33-53E62EF17758"
            },
            {
              "number" : {
                "_0" : 0.68
              }
            },
            {
              "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
              "name" : "@B2FB3F1F-D3FF-46C4-A310-E9E4D8EF6D11"
            },
            {
              "number" : {
                "_0" : 0.08
              }
            },
            {
              "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
              "name" : "Threshold"
            },
            {
              "number" : {
                "_0" : 0.1
              }
            },
            {
              "id" : "22EE11AE-6E5A-40D8-BE2A-EE0C812DC77B",
              "name" : "Drive"
            },
            {
              "number" : {
                "_0" : 0
              }
            },
            {
              "id" : "22EE11AE-6E5A-40D8-BE2A-EE0C812DC77B",
              "name" : "@CA814457-B974-460A-8A03-FB4B812660C6"
            },
            {
              "number" : {
                "_0" : 0.25
              }
            },
            {
              "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
              "name" : "Drive"
            },
            {
              "number" : {
                "_0" : 0
              }
            },
            {
              "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
              "name" : "@D6FE8706-4CB3-4890-9430-F95A02BD6EE8"
            },
            {
              "number" : {
                "_0" : 0.52
              }
            },
            {
              "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
              "name" : "@A6E7C9D9-B120-4A1F-8F0C-36FF8605CC24"
            },
            {
              "number" : {
                "_0" : 1
              }
            },
            {
              "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
              "name" : "@3F9C4961-7F03-46C8-B798-BFD91AE9097F"
            },
            {
              "number" : {
                "_0" : 0.46
              }
            },
            {
              "id" : "22EE11AE-6E5A-40D8-BE2A-EE0C812DC77B",
              "name" : "Threshold"
            },
            {
              "number" : {
                "_0" : 0.1
              }
            },
            {
              "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
              "name" : "@C7282FBE-A552-44F3-802E-B5D3ED8EC949"
            },
            {
              "number" : {
                "_0" : 0.16
              }
            },
            {
              "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
              "name" : "@BABD90EE-4470-4563-A921-6CAA16DFB6D0"
            },
            {
              "number" : {
                "_0" : 0.6
              }
            },
            {
              "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
              "name" : "@D6B3AF31-5DCF-4945-BE8A-13A6450B9006"
            },
            {
              "number" : {
                "_0" : 18
              }
            },
            {
              "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
              "name" : "@28450362-65B1-4CB7-B0CC-34753C9749FF"
            },
            {
              "number" : {
                "_0" : 2.9
              }
            },
            {
              "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
              "name" : "Drive"
            },
            {
              "number" : {
                "_0" : 0
              }
            },
            {
              "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
              "name" : "Threshold"
            },
            {
              "number" : {
                "_0" : 0.1
              }
            },
            {
              "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
              "name" : "Threshold"
            },
            {
              "number" : {
                "_0" : 0.1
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
        "id" : "585CD597-8B21-44F9-AC94-B5FC4C2BFED9",
        "name" : "Image"
      },
      "target" : {
        "id" : "A4801EF5-644B-40DC-8576-8243F5E529AE",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
        "name" : "Image"
      },
      "target" : {
        "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
        "name" : "Image"
      },
      "target" : {
        "id" : "C4D75B17-318D-45F3-97E6-BBDC44D34C8A",
        "name" : "Base"
      }
    },
    {
      "source" : {
        "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
        "name" : "Image"
      },
      "target" : {
        "id" : "C4D75B17-318D-45F3-97E6-BBDC44D34C8A",
        "name" : "Layer"
      }
    },
    {
      "source" : {
        "id" : "C4D75B17-318D-45F3-97E6-BBDC44D34C8A",
        "name" : "Image"
      },
      "target" : {
        "id" : "22EE11AE-6E5A-40D8-BE2A-EE0C812DC77B",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "22EE11AE-6E5A-40D8-BE2A-EE0C812DC77B",
        "name" : "Image"
      },
      "target" : {
        "id" : "585CD597-8B21-44F9-AC94-B5FC4C2BFED9",
        "name" : "Image"
      }
    },
    {
      "source" : {
        "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
        "name" : "@06FF052F-0FC2-4E29-920A-9AA38BCB5CF0"
      },
      "target" : {
        "id" : "757BD96D-C311-4F70-A810-42155938748E",
        "name" : "Value"
      }
    },
    {
      "source" : {
        "id" : "757BD96D-C311-4F70-A810-42155938748E",
        "name" : "Value"
      },
      "target" : {
        "id" : "CD90255A-A7D6-4155-BD62-3B4AEFEB884C",
        "name" : "Value"
      }
    },
    {
      "source" : {
        "id" : "CD90255A-A7D6-4155-BD62-3B4AEFEB884C",
        "name" : "Value"
      },
      "target" : {
        "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
        "name" : "@B2FB3F1F-D3FF-46C4-A310-E9E4D8EF6D11"
      }
    },
    {
      "source" : {
        "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
        "name" : "@5DE421AA-BF4F-4930-8AD3-F5AE3C4B316F"
      },
      "target" : {
        "id" : "3600A053-C83F-4489-9F01-7C77C4006765",
        "name" : "Trigger"
      }
    },
    {
      "source" : {
        "id" : "3600A053-C83F-4489-9F01-7C77C4006765",
        "name" : "Value"
      },
      "target" : {
        "id" : "EA2F7009-4498-47E4-812C-3A797BF0E7A3",
        "name" : "Value"
      }
    },
    {
      "source" : {
        "id" : "EA2F7009-4498-47E4-812C-3A797BF0E7A3",
        "name" : "Value"
      },
      "target" : {
        "id" : "22EE11AE-6E5A-40D8-BE2A-EE0C812DC77B",
        "name" : "@CA814457-B974-460A-8A03-FB4B812660C6"
      }
    }
  ],
  "mappings" : [

  ],
  "patches" : [
    {
      "colors" : {

      },
      "id" : "585CD597-8B21-44F9-AC94-B5FC4C2BFED9",
      "kind" : "Transform",
      "numbers" : {

      },
      "position" : [
        1340,
        0
      ],
      "title" : "Cascade output"
    },
    {
      "colors" : {

      },
      "id" : "A4801EF5-644B-40DC-8576-8243F5E529AE",
      "kind" : "Render",
      "numbers" : {
        "Glow" : 0
      },
      "position" : [
        1675,
        0
      ]
    },
    {
      "colors" : {

      },
      "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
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
              "id" : "02E443A1-C21A-41BE-89B8-40514DD3928F",
              "name" : "Value"
            },
            "target" : {
              "id" : "6791CEF1-849F-4416-B71C-3911EF565A0B",
              "name" : "Echo"
            }
          },
          {
            "source" : {
              "id" : "02E443A1-C21A-41BE-89B8-40514DD3928F",
              "name" : "Pulse"
            },
            "target" : {
              "id" : "6954DA99-F3F6-4903-9E8E-A2A15BB484CE",
              "name" : "Trigger"
            }
          },
          {
            "source" : {
              "id" : "6954DA99-F3F6-4903-9E8E-A2A15BB484CE",
              "name" : "Pulse"
            },
            "target" : {
              "id" : "6791CEF1-849F-4416-B71C-3911EF565A0B",
              "name" : "Trigger"
            }
          },
          {
            "source" : {
              "id" : "6791CEF1-849F-4416-B71C-3911EF565A0B",
              "name" : "Energy"
            },
            "target" : {
              "id" : "B21DA84B-1C2E-483C-9CDB-30D3ADD33BDB",
              "name" : "Value"
            }
          },
          {
            "source" : {
              "id" : "6791CEF1-849F-4416-B71C-3911EF565A0B",
              "name" : "Pulse"
            },
            "target" : {
              "id" : "B21DA84B-1C2E-483C-9CDB-30D3ADD33BDB",
              "name" : "Trigger"
            }
          },
          {
            "source" : {
              "id" : "6791CEF1-849F-4416-B71C-3911EF565A0B",
              "name" : "Image"
            },
            "target" : {
              "id" : "E165E5B8-C0E7-4CE3-B263-661B1DD7B8DB",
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
            "id" : "02E443A1-C21A-41BE-89B8-40514DD3928F",
            "kind" : "World Receive",
            "numbers" : {
              "Channel" : 11
            },
            "position" : [
              0,
              0
            ]
          },
          {
            "colors" : {

            },
            "id" : "6954DA99-F3F6-4903-9E8E-A2A15BB484CE",
            "kind" : "Event Throttle",
            "numbers" : {
              "Seconds" : 1.8
            },
            "position" : [
              0,
              245
            ]
          },
          {
            "colors" : {

            },
            "id" : "6791CEF1-849F-4416-B71C-3911EF565A0B",
            "kind" : "Habitat",
            "numbers" : {

            },
            "position" : [
              320,
              0
            ]
          },
          {
            "colors" : {

            },
            "id" : "E165E5B8-C0E7-4CE3-B263-661B1DD7B8DB",
            "kind" : "Render",
            "numbers" : {

            },
            "position" : [
              640,
              0
            ]
          },
          {
            "colors" : {

            },
            "id" : "B21DA84B-1C2E-483C-9CDB-30D3ADD33BDB",
            "kind" : "World Send",
            "numbers" : {
              "Channel" : 12,
              "Gain" : 0.82
            },
            "position" : [
              640,
              305
            ]
          }
        ],
        "ports" : [
          {
            "direction" : "input",
            "id" : "846FBF5B-D3B4-4176-BDB8-D2D4D93521A4",
            "label" : "Sun",
            "signal" : "number",
            "socket" : {
              "id" : "6791CEF1-849F-4416-B71C-3911EF565A0B",
              "name" : "Sun"
            }
          },
          {
            "direction" : "input",
            "id" : "BABD90EE-4470-4563-A921-6CAA16DFB6D0",
            "label" : "Bloom",
            "signal" : "number",
            "socket" : {
              "id" : "6791CEF1-849F-4416-B71C-3911EF565A0B",
              "name" : "Bloom"
            }
          },
          {
            "direction" : "input",
            "id" : "6473C68B-2B21-4863-9072-C77774662BA9",
            "label" : "Tempo",
            "signal" : "number",
            "socket" : {
              "id" : "6791CEF1-849F-4416-B71C-3911EF565A0B",
              "name" : "Tempo"
            }
          },
          {
            "direction" : "input",
            "id" : "9AEB6E02-3329-423F-9FCF-05A8D26AA984",
            "label" : "Reset",
            "signal" : "event",
            "socket" : {
              "id" : "6791CEF1-849F-4416-B71C-3911EF565A0B",
              "name" : "Reset"
            }
          },
          {
            "direction" : "output",
            "id" : "06FF052F-0FC2-4E29-920A-9AA38BCB5CF0",
            "label" : "Energy",
            "signal" : "number",
            "socket" : {
              "id" : "6791CEF1-849F-4416-B71C-3911EF565A0B",
              "name" : "Energy"
            }
          },
          {
            "direction" : "output",
            "id" : "5DE421AA-BF4F-4930-8AD3-F5AE3C4B316F",
            "label" : "Surge",
            "signal" : "event",
            "socket" : {
              "id" : "6791CEF1-849F-4416-B71C-3911EF565A0B",
              "name" : "Pulse"
            }
          }
        ],
        "presets" : [

        ],
        "version" : 10
      },
      "title" : "Terrarium"
    },
    {
      "colors" : {

      },
      "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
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
              "id" : "B749D190-F53B-4C98-9DD1-2B4B1C87D810",
              "name" : "Image"
            },
            "target" : {
              "id" : "C57865E3-1FBA-4622-A77D-9212A54BC269",
              "name" : "Image"
            }
          },
          {
            "source" : {
              "id" : "C57865E3-1FBA-4622-A77D-9212A54BC269",
              "name" : "Image"
            },
            "target" : {
              "id" : "DE604689-66AF-4A86-BA8B-29B57595C925",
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
            "id" : "B749D190-F53B-4C98-9DD1-2B4B1C87D810",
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
            "id" : "C57865E3-1FBA-4622-A77D-9212A54BC269",
            "kind" : "Mesh Studio",
            "numbers" : {
              "Distance" : 3.22,
              "Mesh" : 1,
              "Metal" : 0.16,
              "Spin" : 0.16,
              "Warp" : 0.08
            },
            "position" : [
              310,
              0
            ]
          },
          {
            "colors" : {

            },
            "id" : "DE604689-66AF-4A86-BA8B-29B57595C925",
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
            "id" : "3F9C4961-7F03-46C8-B798-BFD91AE9097F",
            "label" : "Spin",
            "signal" : "number",
            "socket" : {
              "id" : "C57865E3-1FBA-4622-A77D-9212A54BC269",
              "name" : "Spin"
            }
          },
          {
            "direction" : "input",
            "id" : "B2FB3F1F-D3FF-46C4-A310-E9E4D8EF6D11",
            "label" : "Warp",
            "signal" : "number",
            "socket" : {
              "id" : "C57865E3-1FBA-4622-A77D-9212A54BC269",
              "name" : "Warp"
            }
          },
          {
            "direction" : "input",
            "id" : "28450362-65B1-4CB7-B0CC-34753C9749FF",
            "label" : "Distance",
            "signal" : "number",
            "socket" : {
              "id" : "C57865E3-1FBA-4622-A77D-9212A54BC269",
              "name" : "Distance"
            }
          },
          {
            "direction" : "input",
            "id" : "D6B3AF31-5DCF-4945-BE8A-13A6450B9006",
            "label" : "Pitch",
            "signal" : "number",
            "socket" : {
              "id" : "C57865E3-1FBA-4622-A77D-9212A54BC269",
              "name" : "Pitch"
            }
          },
          {
            "direction" : "input",
            "id" : "C7282FBE-A552-44F3-802E-B5D3ED8EC949",
            "label" : "Metal",
            "signal" : "number",
            "socket" : {
              "id" : "C57865E3-1FBA-4622-A77D-9212A54BC269",
              "name" : "Metal"
            }
          }
        ],
        "presets" : [

        ],
        "version" : 10
      },
      "title" : "Globe"
    },
    {
      "colors" : {

      },
      "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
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
              "id" : "CB7EEBED-80C3-43C4-AA7C-0C520F7D21C0",
              "name" : "Value"
            },
            "target" : {
              "id" : "DCFD237D-E030-4099-B134-B8E253AF257B",
              "name" : "Echo"
            }
          },
          {
            "source" : {
              "id" : "CB7EEBED-80C3-43C4-AA7C-0C520F7D21C0",
              "name" : "Pulse"
            },
            "target" : {
              "id" : "BCC955CE-0020-42DE-9D8F-D0BC2F6465A3",
              "name" : "Trigger"
            }
          },
          {
            "source" : {
              "id" : "BCC955CE-0020-42DE-9D8F-D0BC2F6465A3",
              "name" : "Pulse"
            },
            "target" : {
              "id" : "DCFD237D-E030-4099-B134-B8E253AF257B",
              "name" : "Trigger"
            }
          },
          {
            "source" : {
              "id" : "DCFD237D-E030-4099-B134-B8E253AF257B",
              "name" : "Energy"
            },
            "target" : {
              "id" : "4B504732-E2E8-4E9F-A888-D4A25C6F2751",
              "name" : "Value"
            }
          },
          {
            "source" : {
              "id" : "DCFD237D-E030-4099-B134-B8E253AF257B",
              "name" : "Pulse"
            },
            "target" : {
              "id" : "4B504732-E2E8-4E9F-A888-D4A25C6F2751",
              "name" : "Trigger"
            }
          },
          {
            "source" : {
              "id" : "DCFD237D-E030-4099-B134-B8E253AF257B",
              "name" : "Image"
            },
            "target" : {
              "id" : "DCDDA3E5-4784-476B-841A-70E9C51B186F",
              "name" : "Base"
            }
          },
          {
            "source" : {
              "id" : "829A9191-EF34-452F-95AB-F984A8E97DE0",
              "name" : "Image"
            },
            "target" : {
              "id" : "DCDDA3E5-4784-476B-841A-70E9C51B186F",
              "name" : "Layer"
            }
          },
          {
            "source" : {
              "id" : "DCDDA3E5-4784-476B-841A-70E9C51B186F",
              "name" : "Image"
            },
            "target" : {
              "id" : "33BE89AD-C2FC-4211-B6C2-6F127FC20885",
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
            "id" : "CB7EEBED-80C3-43C4-AA7C-0C520F7D21C0",
            "kind" : "World Receive",
            "numbers" : {
              "Channel" : 12
            },
            "position" : [
              0,
              0
            ]
          },
          {
            "colors" : {

            },
            "id" : "BCC955CE-0020-42DE-9D8F-D0BC2F6465A3",
            "kind" : "Event Throttle",
            "numbers" : {
              "Seconds" : 1.8
            },
            "position" : [
              0,
              245
            ]
          },
          {
            "colors" : {

            },
            "id" : "DCFD237D-E030-4099-B134-B8E253AF257B",
            "kind" : "Four Currents",
            "numbers" : {
              "Glow" : 0.04
            },
            "position" : [
              320,
              0
            ]
          },
          {
            "colors" : {

            },
            "id" : "33BE89AD-C2FC-4211-B6C2-6F127FC20885",
            "kind" : "Render",
            "numbers" : {

            },
            "position" : [
              640,
              0
            ]
          },
          {
            "colors" : {

            },
            "id" : "4B504732-E2E8-4E9F-A888-D4A25C6F2751",
            "kind" : "World Send",
            "numbers" : {
              "Channel" : 11,
              "Gain" : 0.82
            },
            "position" : [
              640,
              305
            ]
          },
          {
            "colors" : {

            },
            "id" : "829A9191-EF34-452F-95AB-F984A8E97DE0",
            "kind" : "Scene Input",
            "numbers" : {

            },
            "position" : [
              -690,
              -375
            ]
          },
          {
            "colors" : {

            },
            "id" : "DCDDA3E5-4784-476B-841A-70E9C51B186F",
            "kind" : "Blend",
            "numbers" : {
              "Mode" : 2,
              "Opacity" : 0
            },
            "position" : [
              600,
              -380
            ],
            "text" : "Flux.Cascade.Adapter",
            "title" : "Live overlay"
          }
        ],
        "ports" : [
          {
            "direction" : "input",
            "id" : "D6FE8706-4CB3-4890-9430-F95A02BD6EE8",
            "label" : "Twist",
            "signal" : "number",
            "socket" : {
              "id" : "DCFD237D-E030-4099-B134-B8E253AF257B",
              "name" : "Twist"
            }
          },
          {
            "direction" : "input",
            "id" : "3BC885C2-DFDB-4592-AC33-53E62EF17758",
            "label" : "Flow",
            "signal" : "number",
            "socket" : {
              "id" : "DCFD237D-E030-4099-B134-B8E253AF257B",
              "name" : "Flow"
            }
          },
          {
            "direction" : "input",
            "id" : "A6E7C9D9-B120-4A1F-8F0C-36FF8605CC24",
            "label" : "Tempo",
            "signal" : "number",
            "socket" : {
              "id" : "DCFD237D-E030-4099-B134-B8E253AF257B",
              "name" : "Tempo"
            }
          },
          {
            "direction" : "input",
            "id" : "861145C3-6AFF-4A42-A0FF-E76795385069",
            "label" : "Reset",
            "signal" : "event",
            "socket" : {
              "id" : "DCFD237D-E030-4099-B134-B8E253AF257B",
              "name" : "Reset"
            }
          },
          {
            "direction" : "output",
            "id" : "BEE2DFA9-2223-4B7F-BA8B-4DD4DA8813AF",
            "label" : "Energy",
            "signal" : "number",
            "socket" : {
              "id" : "DCFD237D-E030-4099-B134-B8E253AF257B",
              "name" : "Energy"
            }
          },
          {
            "direction" : "output",
            "id" : "8D96B99C-8635-4B32-AA2A-AF1C6F041B2F",
            "label" : "Surge",
            "signal" : "event",
            "socket" : {
              "id" : "DCFD237D-E030-4099-B134-B8E253AF257B",
              "name" : "Pulse"
            }
          }
        ],
        "presets" : [

        ],
        "version" : 10
      },
      "title" : "Confluence"
    },
    {
      "colors" : {

      },
      "id" : "22EE11AE-6E5A-40D8-BE2A-EE0C812DC77B",
      "kind" : "Stage",
      "numbers" : {

      },
      "position" : [
        1005,
        0
      ],
      "scene" : {
        "fadeSeconds" : 0,
        "library" : [

        ],
        "links" : [
          {
            "source" : {
              "id" : "86FAF89C-BECE-4F7F-B55B-F5F39B723AF0",
              "name" : "Image"
            },
            "target" : {
              "id" : "EE5454FE-1A09-4ABE-B3EB-6588892545BF",
              "name" : "Image"
            }
          },
          {
            "source" : {
              "id" : "EE5454FE-1A09-4ABE-B3EB-6588892545BF",
              "name" : "Image"
            },
            "target" : {
              "id" : "191A926A-E004-4373-B6A2-3289B99801C4",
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
            "id" : "86FAF89C-BECE-4F7F-B55B-F5F39B723AF0",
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
            "id" : "EE5454FE-1A09-4ABE-B3EB-6588892545BF",
            "kind" : "Bloom",
            "numbers" : {
              "Intensity" : 0.25,
              "Radius" : 24
            },
            "position" : [
              310,
              0
            ]
          },
          {
            "colors" : {

            },
            "id" : "191A926A-E004-4373-B6A2-3289B99801C4",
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
            "id" : "CA814457-B974-460A-8A03-FB4B812660C6",
            "label" : "Intensity",
            "signal" : "number",
            "socket" : {
              "id" : "EE5454FE-1A09-4ABE-B3EB-6588892545BF",
              "name" : "Intensity"
            }
          }
        ],
        "presets" : [

        ],
        "version" : 10
      },
      "title" : "Dawn"
    },
    {
      "colors" : {

      },
      "id" : "C4D75B17-318D-45F3-97E6-BBDC44D34C8A",
      "kind" : "Blend",
      "numbers" : {
        "Mode" : 0,
        "Opacity" : 1
      },
      "position" : [
        670,
        520
      ],
      "text" : "Flux.Cascade.Junction"
    },
    {
      "colors" : {

      },
      "id" : "757BD96D-C311-4F70-A810-42155938748E",
      "kind" : "Range",
      "numbers" : {
        "From max" : 1,
        "From min" : 0,
        "To max" : 0.46,
        "To min" : 0.04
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
      "id" : "CD90255A-A7D6-4155-BD62-3B4AEFEB884C",
      "kind" : "Smooth",
      "numbers" : {
        "Seconds" : 0.42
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
      "id" : "3600A053-C83F-4489-9F01-7C77C4006765",
      "kind" : "Envelope",
      "numbers" : {
        "Attack" : 0,
        "Decay" : 0.65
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
      "id" : "EA2F7009-4498-47E4-812C-3A797BF0E7A3",
      "kind" : "Range",
      "numbers" : {
        "From max" : 1,
        "From min" : 0,
        "To max" : 0.23,
        "To min" : 0.02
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
      "id" : "527B15F8-7A1F-45C8-9E82-65FB7C050DE2",
      "label" : "Current",
      "signal" : "number",
      "socket" : {
        "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
        "name" : "@3BC885C2-DFDB-4592-AC33-53E62EF17758"
      }
    },
    {
      "direction" : "input",
      "id" : "94EA23EF-57F9-4BA3-8191-6AA6DEAC896B",
      "label" : "Sunlight",
      "signal" : "number",
      "socket" : {
        "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
        "name" : "@846FBF5B-D3B4-4176-BDB8-D2D4D93521A4"
      }
    },
    {
      "direction" : "input",
      "id" : "BD321103-1147-4973-96E5-9273BC896CA2",
      "label" : "Growth",
      "signal" : "number",
      "socket" : {
        "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
        "name" : "@BABD90EE-4470-4563-A921-6CAA16DFB6D0"
      }
    },
    {
      "direction" : "input",
      "id" : "72CAB1F0-7A65-4F01-98A3-4440B2FB5D83",
      "label" : "Spin",
      "signal" : "number",
      "socket" : {
        "id" : "7416C3C1-1B10-4EC7-BBCF-BB60790D3FB8",
        "name" : "@3F9C4961-7F03-46C8-B798-BFD91AE9097F"
      }
    },
    {
      "direction" : "input",
      "id" : "5F499F85-4A36-45BF-AA51-4839EC3AAC90",
      "label" : "Reseed",
      "signal" : "event",
      "socket" : {
        "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
        "name" : "@9AEB6E02-3329-423F-9FCF-05A8D26AA984"
      }
    },
    {
      "direction" : "output",
      "id" : "45889135-1C06-4007-B172-FD5E6916D8A2",
      "label" : "Tide",
      "signal" : "number",
      "socket" : {
        "id" : "70DC1CCC-7C75-4F40-8BA3-6868C22D2BD3",
        "name" : "@BEE2DFA9-2223-4B7F-BA8B-4DD4DA8813AF"
      }
    },
    {
      "direction" : "output",
      "id" : "4F3A8E59-1430-4F37-84B1-423204389C42",
      "label" : "Life",
      "signal" : "number",
      "socket" : {
        "id" : "D570BEE7-393E-4808-A033-1B2C8342A110",
        "name" : "@06FF052F-0FC2-4E29-920A-9AA38BCB5CF0"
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
      "b" : 0.71,
      "g" : 0.94,
      "r" : 0.38
    },
    "duration" : 16,
    "installation" : false,
    "instructions" : "Tap to plant a family. Hold all four corners to send a surge through the water. New births send a pulse back and light up the globe.",
    "loop" : true,
    "saveState" : true,
    "title" : "Genesis II",
    "typography" : "Rounded",
    "widgets" : [
      {
        "id" : "A72A022C-FF44-4FB5-B98E-C7035070A3B1",
        "kind" : "Slider",
        "name" : "Current",
        "port" : "527B15F8-7A1F-45C8-9E82-65FB7C050DE2"
      },
      {
        "id" : "48668C1B-AAFF-4A53-A2C7-5CC5320C3DA5",
        "kind" : "Slider",
        "name" : "Sunlight",
        "port" : "94EA23EF-57F9-4BA3-8191-6AA6DEAC896B"
      },
      {
        "id" : "473F12C0-CAC4-4AE3-B5D4-BB2251A16469",
        "kind" : "Slider",
        "name" : "Growth",
        "port" : "BD321103-1147-4973-96E5-9273BC896CA2"
      },
      {
        "id" : "09257A35-AC81-4AFB-966C-05A01647600A",
        "kind" : "Slider",
        "name" : "Spin",
        "port" : "72CAB1F0-7A65-4F01-98A3-4440B2FB5D83"
      },
      {
        "id" : "39F53452-AE81-4C72-AB1E-4FA45293E814",
        "kind" : "Button",
        "name" : "Reseed",
        "port" : "5F499F85-4A36-45BF-AA51-4839EC3AAC90"
      },
      {
        "id" : "FEB0E588-9D51-4C60-9BA6-4DDECDB82D31",
        "kind" : "Meter",
        "name" : "Tide",
        "port" : "45889135-1C06-4007-B172-FD5E6916D8A2"
      },
      {
        "id" : "074F98F4-1BA1-4DA4-A41A-15D9675DBB91",
        "kind" : "Meter",
        "name" : "Life",
        "port" : "4F3A8E59-1430-4F37-84B1-423204389C42"
      },
      {
        "id" : "55FD2768-54ED-400D-82AE-CC0156A213CB",
        "kind" : "Multitouch",
        "name" : "Pad"
      }
    ]
  },
  "version" : 10
}