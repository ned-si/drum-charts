\version "2.24.4"
\include "definitions.ly"
% chart: long
\layout{
  \set DrumStaff.drumStyleTable = #(alist->hash-table custom-notes)
}
#(set-global-staff-size 16)
\paper {
  system-system-spacing.basic-distance = #9
  score-system-spacing.basic-distance = #9
  markup-system-spacing.basic-distance = #8
}
\header {
  title = "Tool"
  subtitle = "The Pot"
  composer = "nedsi"
  tagline = #f
}
% Cymbals from the Drumeo part: its circled cross on a ledger line is the
% china (cymch), its plain cross on a ledger line the ride (cymr).
% Toms: the Drumeo top-space and top-line toms are tomh, its middle-line
% tom toml, both floor toms tomfh.
% Every part is written in notes, so the MP3 plays the whole song.
% Verse groove, two bars.
verseA = \drummode {
  <hh bd hhp>8 hh16 bd <hh sn>8 <hho bd> <hh hhp>16 bd <hho bd>8
  <hh sn hhp>8 hh16 bd
}
verseB = \drummode {
  hh8 <hh bd>16 bd <hh sn> bd hh bd <hh bd>8 hh16 bd <hh sn> bd <hho bd>8
}
verseOpen = \drummode {
  hh8 <hh bd>16 bd <hh sn> bd hh bd <hho bd>8 hho16 bd <hho sn>8 <hho bd>
}
% Chorus groove, two bars.
chorusA = \drummode {
  <hh bd hhp>8 hh16 bd <hh sn>8 <cymc bd> hh16 bd <hh bd>8 <hh sn>8 hh16
  <cymc bd>
}
chorusB = \drummode {
  r8 <hh bd>16 bd <hh sn> bd hh bd <hho bd>8 hho16 bd <hho sn>8 <hho bd>16 sn
}
% Open hi-hat groove of Verse 5 and Pre-Chorus 3.
openA = \drummode {
  <cymc bd>8 hho16 bd <hho sn>8 <hho bd> hho16 bd <hho bd>8 <hho sn>8 hho16 bd
}
openB = \drummode {
  hho8 <hho bd>16 bd <hho sn> bd hho bd <hho bd>8 hho16 bd <hho sn> bd <hho bd>8
}
% Interlude 3, 3/4.
threeA = \drummode {
  <cymc bd hhp>8 <cymc bd> <hh sn> hh <hho bd> <hh hhp>16 bd32 bda
}
threeB = \drummode { <cymc sn>8 q <hh bd> hh16 bd <hh sn> bd hho8 }
threeC = \drummode {
  <cymc bd hhp>8 <hho bd> <hho sn> hho16 bd32 bda <hho sn>16 bd hho8
}
threeD = \drummode { <cymc bd>8 hho16 bd <hho sn>8 hho16 bd <hho sn> bd hho8 }
% Interlude 4: the china and double bass figure, three bars of 4/4.
chinaA = \drummode {
  <cymch bd>16 bda bd bda <cymch sn>8 bd16 bda <cymch bd> bda8.
  <cymch sn bd>16 bda bd bda
}
chinaB = \drummode {
  cymch8 bd16 bda <cymch sn bd> bda8. <cymch bd>16 bda bd bda <cymch sn>8
  bd16 bda
}
chinaC = \drummode {
  <cymch bd>16 bda8. <cymch sn bd>16 bda bd bda cymch8 bd16 bda
  <cymch sn bd> bda8.
}
% Bridge, 3/4.
bridgeA = \drummode {
  <cymc bd>8. tomh16 r toml \tuplet 3/2 { bd16 bda bd } <cymc sn>8 sn16 tomh
}
bridgeRide = \drummode { <cymc bd>8 <cymr sn>16 bd cymr tomh <cymr bd> bd }
% Chorus 5, 3/4.
fiveA = \drummode { <cymc bd>8 q <hho sn> hho16 bd <hho sn> sn hho8 }
fiveB = \drummode {
  <cymc sn bd>8 <cymc bd> <hho sn> hho16 bd32 bda <hho sn>16 bd hho8
}
% Custom markup to create vertical space after header
\markup {
  \vspace #-1
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \override Score.MetronomeMark.outside-staff-horizontal-padding = 1
    \tempo 4 = 105
    \set DrumStaff.instrumentName = #"Verse 1"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \drummode {
        \compressEmptyMeasures
        \override MultiMeasureRest.expand-limit = 1
        R1*17
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Chorus 1"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \drummode {
        \repeat percent 3 { r4 bd r bd }
        r16\< sn32 sn sn16 sn sn sn sn32 sn sn16 sn sn sn sn32 sn
        sn16 sn sn sn\!
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Interlude 1"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      <>^\markup \bold "4×"
      \bar ".|:-|"
      \repeat volta 4 {
        \drummode {
          <cymc bd>8 hho16 bd hho8 <cymc sn> hho16 bd <hho bd>8 q hho16
          <cymc sn>
          \alternative {
            \volta 1,2,3 {
              r8 <hho bd>16 bd hho bd hho bd <cymc sn>8 <hho bd>16 bd hho8
              <cymc sn>
            }
            \volta 4 {
              r8 <hho bd>16 bd hho bd hho bd <cymc sn>8 <tomh sn>16 bd r
              <tomh sn>8 bd16
            }
          }
        }
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Verse 2"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      <>^\markup \bold "4×"
      <>_\markup "crash 1st time"
      \bar ".|:-|"
      \repeat volta 4 {
        \verseA
        \alternative {
          \volta 1,2,3 { \verseB }
          \volta 4 { \verseOpen }
        }
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Chorus 2"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      <>^\markup \bold "2×"
      \bar ".|:-|"
      \repeat volta 2 {
        \chorusA
        \alternative {
          \volta 1 { \verseB }
          \volta 2 {
            \drummode {
              hh8 <hh bd>16 bd <hh sn> bd hh bd <hh bd>8 hh16 bd sn sn toml toml
            }
          }
        }
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Verse 3"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      <>^\markup \bold "4×"
      <>_\markup "crash 1st time"
      \bar ".|:-|"
      \repeat volta 4 {
        \verseA
        \alternative {
          \volta 1,2,3 { \verseB }
          \volta 4 {
            \drummode {
              hh8 <hh bd>16 bd <hh sn> bd hh bd <hh bd>8 hh16 bd <hho sn>8
              <bd sn>16 sn
            }
          }
        }
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Pre-Chorus 1"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      <>^\markup \bold "2×"
      \bar ".|:-|"
      \repeat volta 2 {
        \drummode {
          <cymc bd hhp>8 hh16 bd <hh sn>8 <hho bd> hho16 bd <hho bd>8 <hho sn>8
          hho16 bd
          hho8 <hh bd hhp>16 bd <hh sn> bd hh bd <hh bd>8 hh16 bd <hh sn>8
          toml16 toml
        }
      }
      \drummode {
        <cymc bd>8 hh16 bd <hh sn>8 <hho bd> <hh hhp>16 bd <hho bd>8 <hho sn>8
        hho16 bd
        hho8 <hh bd hhp>16 bd <hh sn> bd hh bd <hho bd>8 hho16 bd sn sn toml
        toml
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Chorus 3"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      <>^\markup \bold "2×"
      <>_\markup "crash 1st time"
      \bar ".|:-|"
      \repeat volta 2 {
        \chorusA
        \alternative {
          \volta 1 { \chorusB }
          \volta 2 {
            \drummode {
              hh8 <hh bd>16 bd <hh sn>8 hh16 bd <hh sn>16. bd32 <hh sn>16 sn
              tomh tomh toml toml
            }
          }
        }
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Interlude 2"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \drummode {
        <cymc bd>8 cymr16 bd <cymc sn>8 <hho bd> <hh hhp>16 toml tomfh bd
        <cymc sn>8^\act toml16 tomh
        r16 tomh toml bd <cymc sn> bd8 tomh16 <cymc bd>8. bd16
        \flam tomfh16 bd tomfh tomfh
        <cymc bd>8 rb16 bd <cymc sn>8 <cymc bd>^\act r16 sn tomfh bd
        sn bd32 bda sn16^\act <hho bd>
        hhp16 \flam sn bd8 <cymc sn>16 bd8 tomh16 <cymc bd> bd <cymc sn> bd
        toml toml tomfh tomfh
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Verse 4"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      <>^\markup \bold "4×"
      <>_\markup "crash 1st time"
      \bar ".|:-|"
      \repeat volta 4 {
        \verseA
        \alternative {
          \volta 1,2,3 { \verseB }
          \volta 4 {
            \drummode {
              hh8 <hh bd>16 bd <hh sn> bd hh bd <hh bd>8 hh16 bd <hho sn>8
              toml16 sn
            }
          }
        }
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Pre-Chorus 2"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      <>^\markup \bold "2×"
      <>_\markup "crash both times"
      \bar ".|:-|"
      \repeat volta 2 { \verseA \verseOpen }
      \drummode {
        <cymc bd>8 hh16 bd <hh sn>8 <hho bd> <hh hhp>16 bd <hho bd>8 <hho sn>8
        hho16 bd
        hho8 <hh bd hhp>16 bd <hh sn> bd hh bd <hho bd>8 hho16 bd sn sn toml
        toml
        <cymc bd hhp>8 hh16 bd <hh sn>8 <hho bd> <hh hhp>16 <hh bd> <hho bd>8
        <hho sn>8 hho16 sn
        hho16 bd32 bda <cymc sn>16^\act sn hho sn^\act hho bd32 bda
        <cymc sn>16^\act sn bd tomh^\act bd toml tomfh tomfh
        <cymc bd>8 cymr16 bd <cymr sn>8 <cymc bd> hh16 bd <hho bd>8 <hho sn>8
        hho16 <cymc bd>
        r8 <hho bd>16 bd <hho sn> bd hho sn <hho bd>8 hho16 bd <hho sn>8
        \flam toml16 toml
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Chorus 4"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      <>^\markup \bold "2×"
      <>_\markup "crash 1st time"
      \bar ".|:-|"
      \repeat volta 2 {
        \chorusA
        \alternative {
          \volta 1 { \chorusB }
          \volta 2 {
            \drummode {
              hho8 <hho bd>16 bd <hho sn> bd hho bd <hho sn> q bd8 hho16 bd
              <hho sn>8
            }
          }
        }
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Interlude 3"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \time 3/4
      <>^\markup \bold "4×"
      \bar ".|:-|"
      \repeat volta 4 {
        \threeA
        \alternative {
          \volta 1,2,3 { \threeB }
          \volta 4 {
            \drummode { <cymc sn>8 q <hh bd> hh16 bd <hho sn> sn sn sn }
          }
        }
      }
      <>^\markup \bold "3×"
      \repeat volta 3 {
        \threeC
        \alternative {
          \volta 1,3 { \threeD }
          \volta 2 {
            \drummode {
              <cymc bd>8 hho16 bd <hho sn>8 hho16 bd <hho sn> sn tomfh tomfh
            }
          }
        }
      }
      \drummode {
        <cymc bd>8 hho16 bd <hho sn>8 hho16 bd32 bda <hho sn>16 bd hho bd32 bda
        \time 9/8
        \repeat unfold 2 { <cymc sn>8 q tomfh32 tomfh bd bda }
        <cymch sn>8 q r
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Guitar Solo"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \drummode {
        \compressEmptyMeasures
        \override MultiMeasureRest.expand-limit = 1
        \time 3/4
        <cymc cymch bd>4 r r R2.*3
        r4 sn2:32~\mp\< sn2.:32\f\> tomfh2.:32~\mp\< tomfh2.:32\f\>
        <toml sn bd>4\mp r r q r r R2.*2
      }
      <>^\markup \bold "2×"
      \bar ".|:-|"
      \repeat volta 2 {
        \drummode {
          <tomh toml>16^\act tomh toml tomh toml toml <tomh toml>8
          toml16^\act tomh toml toml
          <tomh toml>16^\act tomh toml tomh toml toml tomh^\act tomh^\act
          toml16 tomh^\act toml toml
        }
      }
      \drummode {
        <tomh toml>16^\act tomh toml tomh toml toml tomh^\act tomh
        toml tomh toml toml
        <tomh toml bd>16 tomh toml tomh^\act toml toml \tuplet 3/2 { bd bda bd }
        \flam sn8^\act <toml bd>16 tomh^\act
        <tomh toml bd>16 tomh toml tomh^\act toml toml tomh tomh
        sn^\act tomh tomfh bd
        \flam sn16^\act bd toml tomh toml bd \flam sn^\act bd toml toml tomfh
        tomfh
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Bridge"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \time 3/4
      <>^\markup \bold "4×"
      <>_\markup \dynamic "ff"
      \bar ".|:-|"
      \repeat volta 4 {
        \bridgeA
        \alternative {
          \volta 1 {
            \drummode { <cymr bd>8 tomh16 bd r tomh <cymr bd> bd <cymc sn>8 bd }
          }
          \volta 2,3 { \bridgeRide \drummode { <cymr sn>16 bd toml toml } }
          \volta 4 { \bridgeRide \drummode { <cymr sn>4 } }
        }
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Interlude 4"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \drummode {
        \time 3/4
        <tomfh bd>8^\act <toml tomfh>16^\act toml <tomfh bd>^\act toml tomfh bd
        <tomh sn>^\act tomh tomfh toml
        \time 5/4
        <tomfh bd>8 tomfh16 sn^\act
        \repeat unfold 3 { <tomfh bd>16^\act toml tomfh bd }
        bd16 tomfh tomh tomh
        \time 3/4
        <tomfh bd>16 tomh tomfh bd <sn tomfh>^\act sn tomfh bd
        <toml tomfh>^\act toml <tomfh bd> tomfh
        \time 5/4
        <sn bd>16^\act tomfh tomfh sn^\act tomfh <sn tomfh bd>^\act sn sn
        tomfh^\act sn tomfh <sn tomfh bd> <sn tomfh> sn tomh tomh
        toml toml tomfh tomfh
        \time 4/4
      }
      <>^\markup \bold "2×"
      \bar ".|:-|"
      \repeat volta 2 { \chinaA \chinaB \chinaC }
      \chinaA \chinaB
      \drummode {
        \flam <tomfh bd>16 bda bd \flam <toml bda> bd bda \flam <toml bd> bda
        bd \flam <tomfh bda> bd bda \flam <toml bd> bda bd \flam <toml bda>
        bd bda \flam <tomfh bd> bda bd \flam <toml bda> bd bda
        \flam <toml bd> bda bd \flam <tomfh bda> bd bda \flam <toml bd> bda
        <tomh toml bd>16 <tomh toml bda> <tomh toml bd> <tomh toml bda>
        bd bda <toml tomfh bd> <toml tomfh bda> <toml tomfh bd> <toml tomfh bda>
        bd bda \flam <sn bd> <sn bda> <sn bd> <sn bda>
        \flam <tomh bd>16 <tomh bda> <tomh bd> <toml bda>32 toml
        <toml bd> toml <toml bda> toml <tomh bd> tomh <tomh bda> tomh
        <toml bd> toml <toml bda> toml <toml bd> toml <tomh bda> tomh
        <tomh bd> tomh <tomh bda> tomh <tomfh bd> tomfh <tomfh bda> tomfh
        \compressEmptyMeasures
        \override MultiMeasureRest.expand-limit = 1
        <cymc bd>4 r r2 R1*2
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Verse 5"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \drummode {
        \compressEmptyMeasures
        \override MultiMeasureRest.expand-limit = 1
        R1*2
      }
      <>^\markup \bold "2×"
      \bar ".|:-|"
      \repeat volta 2 {
        \openA
        \alternative {
          \volta 1 { \openB }
          \volta 2 {
            \drummode {
              hho8 <hho bd>16 bd <hho sn> bd hho bd <hho bd>8 hho16 bd <hho sn>8
              <tomh toml>16 q
            }
          }
        }
      }
      \drummode {
        <cymc bd>8 hho16 bd <hho sn>8 <cymc bd> hho16 sn <hho bd>8 <hho sn>8
        hho16 <hho sn>
        r16 sn <hho bd> bd <hho sn> bd <hho sn> bd <hho sn> bd32 bda <hho sn>16
        sn tomh sn toml toml
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Pre-Chorus 3"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      <>^\markup \bold "2×"
      \bar ".|:-|"
      \repeat volta 2 {
        \drummode {
          <cymc bd>8 hho16 bd <hho sn>8 <hho bd> hho16 bd <hho bd>8 <hho sn>8
          hho16 <cymc bd>
        }
        \alternative {
          \volta 1 {
            \drummode {
              r8 <hho bd>16 bd <hho sn> bd hho sn <hho bd>8 hho16 bd <hho sn> sn
              tomfh tomfh
            }
          }
          \volta 2 {
            \drummode {
              r8 <hh bd>16 bd <hh sn> bd hh sn <hho bd>8 hho16 bd
              \tuplet 6/4 { sn16 tomh tomh toml toml toml }
            }
          }
        }
      }
      \openA
      \drummode {
        hho8 <hho bd>16 bd <hho sn> bd hho bd <cymc sn>8 \drag sn16 sn r
        \drag sn sn sn
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Chorus 5"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \time 3/4
      <>^\markup \bold "2×"
      \bar ".|:-|"
      \repeat volta 2 {
        \fiveA \fiveB \fiveB
        \alternative {
          \volta 1 {
            \drummode {
              <cymc sn>8 <cymc bd> <hho sn>16 sn hho bd <hho sn>8 <tomh tomfh>16 q
            }
          }
          \volta 2 { \fiveB }
        }
      }
      \drummode {
        <cymc sn>8 <cymc bd>16 bda <cymc sn>8 <cymr bd> <cymc sn>8. bd16
        <cymc sn bd>8 <cymr bd>16 bda <cymc sn>8 <cymr bd>16 bda <cymc sn>8. bd16
        <cymc sn bd>8 <cymc bd>16 bda <cymr sn>8 cymr16 bda <cymc sn>8 cymr
        \time 9/8
        <cymch sn>8 q r <cymch sn bd>16 bda bd bda bd <cymch bda> bd8
        <cymch sn bd>16 bda r8
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Outro"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \drummode {
        \time 3/4
        <cymc bd>16 bda bd bda <cymch sn>8 bd16 bda <cymch bd> bda8.
        \time 5/4
        <cymch sn bd>16 bda bd bda cymch8 bd16 bda <cymch sn bd> bda8.
        <cymch bd>16 bda bd bda <cymch sn>8 bd16 bda
        \time 3/4
        <cymch bd>16 bda8. <cymch sn bd>16 bda bd bda cymch8 bd16 bda
        \time 5/4
        <cymch sn bd>16 bda8. <cymch bd>16 bda bd bda <cymch sn>8 bd16 bda
        <cymch bd> bda8. <cymch sn bd>16 bda bd bda
        \time 3/4
        \flam sn16 \ghost sn toml tomh toml bd32 bda <cymch sn>8
        tomh16 toml tomh bd32 bda
        \time 5/4
        <cymch sn>8 tomh32 tomh tomh16 toml toml <cymch bd>8 sn16 tomh toml bd
        <cymr sn>8 sn16 sn toml toml tomfh tomfh
        \time 3/4
        <cymch bd>8 tomh16 tomh toml bd32 bda <cymch sn>8
        tomh16 tomh tomfh bd32 bda
        \time 5/4
        <cymch sn>8 tomh16 tomh toml bd32 bda <cymch sn>8 tomh16 tomh toml bd
        sn32 tomh bd bda tomfh tomfh bd bda <cymch sn>8 q
      }
      \bar "|."
    }
  }
}
