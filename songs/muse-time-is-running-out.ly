\version "2.24.4"
\include "definitions.ly"

\layout{
  \set DrumStaff.drumStyleTable = #(alist->hash-table custom-notes)
}

\header {
  title = "Muse"
  subtitle = "Time Is Running Out"
  composer = "nedsi"
  tagline = #f
}

% The PDF leaves out the music tagged play, the MP3 the music tagged print:
% the MP3 plays the parts written as text. lib/audio.ly builds the MP3
% with -dno-print-pages.
printOrPlay =
#(define-music-function (music) (ly:music?)
   (if (ly:get-option 'print-pages)
       #{ \removeWithTag #'play $music #}
       #{ \removeWithTag #'print $music #}))
% Custom markup to create vertical space after header
\markup {
  \vspace #-1
}

\score {
  \new DrumStaff {
    \override Score.MetronomeMark.outside-staff-horizontal-padding = 1
    \tempo 4 = 92
    \set DrumStaff.instrumentName = #"Intro"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \drummode {
        \compressEmptyMeasures
        \override MultiMeasureRest.expand-limit = 1
        R1*3
        r2 r4. \parenthesize hho8
      }
    }
  }
}

verseOneStart = \drummode { <hh bd>8 hh <hh sn> hh }
verseOneEndA = \drummode { <hh bd>8 hh <hh sn> hh }
verseOneEndB = \drummode { <hh bd>8 hh <hh sn> hho] }
verseOneEndC = \drummode { <hh bd>8 hh <hho sn>4 }
\score {
  \layout{ ragged-right = ##f }
  \printOrPlay
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Verse 1"
    \new DrumVoice = "all" {
      <>^\markup \bold "16×"
      \numericTimeSignature
      \voiceOne
      \bar ".|:-|"
      \repeat volta 16 {
        \drummode {
          \verseOneStart
          \alternative {
            \volta 1,2,3,5,6,7,9,10,11,13,14,15 \verseOneEndA
            \volta 4,8,12 \verseOneEndB
            % Printed 8, played on the 16th pass.
            \tag #'print \volta 8 \verseOneEndC
            \tag #'play \volta 16 \verseOneEndC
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
      <>^\markup \bold "8×"
      \numericTimeSignature
      \voiceOne
      \bar ".|:-|"
      \repeat volta 8 {
        \drummode {
          <tomfh sn bd>8 <tomfh sn bd> <tomfh sn bd> <tomfh sn bd> <tomfh sn
          bd>[ <tomfh
          sn bd>]
          \alternative {
            \volta 1,2,3,4,5,6,7 {
              <tomfh sn bd>[ <tomfh sn bd>]
            }
            \volta 8 {
              sn16 sn sn sn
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
    \set DrumStaff.instrumentName = #"Chorus 1"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \bar ".|:-|"
      \repeat volta 8 {
        \drummode {
          \alternative {
            \volta 1,2,3,4,5,6,7 {
              <cymc bd>8 <cymc bd> <cymc sn> <cymc bd> <cymc bd> <cymc bd> <cymc
              sn> <cymc bd>
            }
            \volta 8 {
              \repeat unfold 2 { <tomfh toml>8 bd \flam sn bd }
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
    \set DrumStaff.instrumentName = #"Bridge 1"
    \new DrumVoice = "all" {
      <>^\markup \bold "4×"
      \numericTimeSignature
      \voiceOne
      \bar ".|:-|"
      \repeat volta 4 {
        \drummode {
          <tomfh toml bd>8 <tomfh toml bd> \flam sn bd
          \alternative {
            \volta 1,2,3 {
                r4 \flam sn4
            }
            \volta 4 {
              <tomfh toml bd>8 <tomfh toml bd> \flam sn bd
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
      <>^\markup \bold "12×"
      \numericTimeSignature
      \voiceOne
      \bar ".|:-|"
      \repeat volta 12 {
        \drummode {
          <hh bd>8 bd <hh sn> bd
          \alternative {
            \volta 1,2,3,5,6,7,9,10,11 {
              hh4 <hh sn>
            }
            \volta 4,8,12 {
              <hh bd>8 bd <hh sn> bd
            }
          }
        }
      }
      \bar "|."
    }
  }
}

preChorusTwo = \repeat volta 8 {
  \drummode {
    \alternative {
      \volta 1,2,3,4,5,6,7 {
        tomfh16 toml tomfh bd \flam sn8 tomfh16 toml tomfh toml tomfh bd
        \flam sn8 hho
      }
      \volta 8 {
        bd8 \flam sn16 bd8  bd16 \flam sn8 \flam sn16 bd8 bd16 \flam sn16
        bd sn sn
      }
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
      \bar ".|:-|"
      \preChorusTwo
      \bar "|."
    }
  }
}

chorusTwo = \repeat volta 8 {
  \drummode {
    \alternative {
      \volta 1,2,3,4,5,6,7 {
        <cymc bd>8 <cymc bd> <cymc sn> <cymc bd> <cymc bd> <cymc bd> <cymc
        sn> <cymc bd>
      }
      \volta 8 {
        <cymc bd>8 <cymc bd> <cymc sn> <cymc bd> <cymc bd>8 sn16 sn sn sn
        sn sn
      }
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
      \bar ".|:-|"
      \chorusTwo
      \bar "|."
    }
  }
}

bridgeTwoMain = \drummode {
  \repeat unfold 2 { <cymc bd>8 cymc <cymc sn> cymc }
}
\score {
  \printOrPlay
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Bridge 2"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \bar ".|:-|"
      \repeat volta 8 {
        \drummode {
          \alternative {
            \volta 1,2,3,5 \bridgeTwoMain
            \volta 4 {
              \repeat unfold 2 { <cymc sn bd>8 <cymc bd> <cymc sn bd> <cymc bd>
              }
            }
            \volta 6 {
              <cymc bd>8 cymc <cymc sn> cymc <cymc bd> cymc <cymc sn> sn16 sn
            }
            \volta 7 {
              <cymc bd>8 <cymc bd> <cymc sn> cymc16 sn <cymc bd>8 <cymc bd>
              <cymc sn> cymc
            }
            \volta 8 {
              <cymc bd>8 sn16 sn sn sn tomh8 sn16 tomh tomfh bd \flam sn8 bd
            }
          }
        }
      }
      \bar "|."
      % The text below: Verse 1 - 12x, Pre-Chorus 2, Chorus 2.
      \tag #'play {
        \repeat unfold 3 {
          \repeat unfold 3 { \verseOneStart \verseOneEndA }
          \verseOneStart \verseOneEndB
        }
        \preChorusTwo
        \chorusTwo
      }
    }
  }
}

\markuplist {
  \column
  \bold {
    \hspace #0
    { "Verse 1 - 12x" }
    \hspace #0
    { "Pre-Chorus 2" }
    \hspace #0
    { "Chorus 2" }
  }
}

\score {
  \layout{ ragged-right = ##f }
  \printOrPlay
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Bridge 2"
    \new DrumVoice = "all" {
      <>^\markup \bold "8×"
      \numericTimeSignature
      \voiceOne
      \bar ".|:-|"
      \repeat volta 8 {
        \drummode {
          \tag #'print \makePercent
          s1
          \tag #'play \bridgeTwoMain
          \alternative {
            \volta 8 {
              <cymc bd>8 <cymc bd> <cymc sn> <cymc bd> <toml tomfh bd>8 <toml
              tomfh bd> \flam sn4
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
    \set DrumStaff.instrumentName = #"Outro"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \bar ".|:-|"
      \repeat volta 4 {
        \drummode {
          \alternative {
            \volta 1,2 {
              <toml tomfh bd>8 <toml tomfh bd> \flam sn <toml tomfh bd> r4 \flam
              sn
            }
            \volta 3 {
              <toml tomfh bd>8 <toml tomfh bd> \flam sn <toml tomfh bd> r4 \flam
              sn8 sn16 sn
            }
            \volta 4 {
              <toml tomfh bd>8 <toml tomfh bd> \flam sn <toml tomfh bd> r2
            }
          }
        }
      }
      \bar "|."
    }
  }
}
