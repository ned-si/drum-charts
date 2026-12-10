\version "2.24.4"
\include "definitions.ly"
\layout{
  \set DrumStaff.drumStyleTable = #(alist->hash-table custom-notes)
}
\header {
  title = "Parkway Drive"
  subtitle = "Glitch"
  composer = "nedsi"
  tagline = #f
}
% From the official Ultimate Guitar drum tab. Its two crash positions are
% one crash (cymc), its hat-shaped cross the china (cymch); its high and
% mid toms are tomh, low tom toml, floor toms tomfh and tomfl.
% The PDF leaves out the music tagged play, the MP3 the music tagged print:
% the MP3 plays the parts written as text. lib/audio.ly builds the MP3
% with -dno-print-pages.
printOrPlay =
#(define-music-function (music) (ly:music?)
   (if (ly:get-option 'print-pages)
       #{ \removeWithTag #'play $music #}
       #{ \removeWithTag #'print $music #}))
crashFour = \drummode { <cymc bd>4 <cymc sn> <cymc bd> <cymc sn> }
crashKicks = \drummode { <cymc bd>4 <cymc sn> <cymc bd>8 bd16 bd <cymc sn>4 }
verseCrash = \drummode {
  <cymc bd>16 bd bd8 <cymc sn bd>16 bd bd8 hho4 <hho sn>
}
verseA = \drummode { <hho bd>16 bd bd8 <hho sn bd>16 bd bd8 hho4 <hho sn> }
verseRun = \drummode { <hho bd>16 bd bd8 <hho sn bd>16 bd bd8 <hho bd>16 bd bd8 }
preChorusA = \drummode {
  <hho bd>16 bd bd8 <hho sn bd>16 bd bd8 hho8 cymch <hho sn> cymch
}
preChorus = \drummode {
  <cymc bd>16 bd bd8 <hho sn bd>16 bd bd8 hho8 cymch <hho sn> cymch
  \repeat percent 2 { \preChorusA }
  <hho bd>16 bd bd8 <hho sn bd>16 bd bd8 <cymc bd>8 sn16 sn <cymc bd>4
  <cymc bd>8 \ghost cymr cymr16 \ghost cymr \ghost cymr \ghost cymr
  cymr cymr cymr8 cymr cymr
  <cymc bd>8 \ghost cymr cymr \ghost cymr cymr16 cymr cymr8 rb cymr16 cymr
  <cymc bd>8 \ghost cymr16 \ghost cymr cymr8 \ghost cymr cymr16 cymr cymr8
  cymr cymr16 cymr
  cymr1
}
chorusA = \drummode { <cymc bd>4 <hho sn>8. bd16 hho8 bd <cymc sn>4 }
chorusB = \drummode { <cymc bd>4 <hho sn>8 bd16 bd <hho bd>8 hho <cymc sn>4 }
chorusChina = \drummode {
  <cymch bd>16 bd bd8 <cymch sn>8 bd16 bd <cymch bd>16 bd bd8 <cymch sn>4
}
chorusFill = \drummode {
  <cymch bd>8 tomh32 tomh tomh tomh sn16 toml tomfh sn
  hho \ghost toml tomfh \ghost sn sn toml tomfh tomfh
}
chorus = \repeat volta 2 {
  \chorusA \chorusB \chorusChina
  \alternative {
    \volta 1 {
      \drummode { <cymc bd>4 <hho sn>8. bd16 hho8 bd sn16 sn sn sn }
    }
    \volta 2 { \chorusFill }
  }
}
tomGroove = \drummode {
  <tomfl bd>16 toml toml8 <tomfl bd>16 toml toml8 <tomfl bd>8 toml16 toml
  <tomfl bd>16 toml toml8
}
tomRun = \drummode { <tomfl bd>16 toml toml8 <tomfl bd>16 toml toml8 }
letMeOut = \drummode { <sn bd>16 sn8. <sn bd>16 sn8. }
letMeOutToms = \drummode {
  <sn tomfl bd>16 <sn tomfl>8. <sn tomfl bd>16 <sn tomfl>8.
}
breakdownA = \drummode {
  <cymc bd>16 bd bd8 <cymc bd>8 bd16 bd <cymc sn bd>16 bd bd8 <cymc bd>8 bd16
  bd
}
breakdownB = \drummode {
  <cymc bd>16 bd bd8 <cymc bd>8 bd16 bd <cymc sn bd>16 bd bd bd <cymc bd> bd
  bd bd
}
breakdownHalf = \drummode { <cymc bd>16 bd <hho bd>8 <cymc sn>8 bd16 bd }
outroChina = \drummode {
  <cymch bd>16 bd bd8 <cymch sn bd>16 bd bd8 cymch4 <cymch sn>
}
% Custom markup to create vertical space after header
\markup {
  \vspace #-1
}
\score {
  \new DrumStaff {
    \override Score.MetronomeMark.outside-staff-horizontal-padding = 1
    \tempo 4 = 106
    \set DrumStaff.instrumentName = #"Intro"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \drummode {
        \compressEmptyMeasures
        \override MultiMeasureRest.expand-limit = 1
        R1*8
      }
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Pre-Verse"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      <>^\markup \bold "2×"
      \bar ".|:-|"
      \repeat volta 2 {
        \crashFour \crashKicks \crashFour
        \alternative {
          \volta 1 {
            \drummode { <cymc bd>4 <cymc sn> <cymc bd>8 sn16 sn sn sn sn sn }
          }
          \volta 2 {
            \drummode { <cymc bd>8 sn16 sn sn sn sn sn <cymc bd>4 r }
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
    \set DrumStaff.instrumentName = #"Verse 1"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \verseCrash
      \repeat percent 2 { \verseA }
      \verseRun \drummode { <hho sn bd>16 bd bd8 }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Pre-Chorus"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \preChorus
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Chorus"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      <>^\markup \bold "2×"
      \bar ".|:-|"
      \chorus
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Post-Chorus"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \crashFour \crashKicks \crashFour
      \drummode { <cymc bd>8 sn16 sn sn toml tomfh bd <sn tomfl>4 r }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \printOrPlay
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Verse 2"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \verseCrash
      \repeat percent 2 { \verseA }
      \verseRun \drummode { <hho sn bd>16 bd sn sn }
      \bar "|."
      % The text below: Pre-Chorus, Chorus.
      \tag #'play { \preChorus \chorus }
    }
  }
}
\markuplist {
  \column
  \bold {
    \hspace #0
    { "Pre-Chorus" }
    \hspace #0
    { "Chorus" }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Interlude"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \drummode {
        \compressEmptyMeasures
        \override MultiMeasureRest.expand-limit = 1
        <cymc bd>1 R1*3
      }
      <>^\markup \bold "2×"
      \bar ".|:-|"
      \repeat volta 2 {
        \tomGroove \tomGroove \tomGroove
        \alternative {
          \volta 1 {
            \tomRun
            \drummode { <tomfl bd>16 toml toml toml <tomfl bd> toml toml toml }
          }
          \volta 2 {
            \tomRun
            \drummode { <tomfl bd>16 toml toml toml <tomfl bd> toml toml8 }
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
    \set DrumStaff.instrumentName = #"Bridge"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      <>^\markup \bold "4×"
      \bar ".|:-|"
      \repeat volta 4 { \letMeOut \drummode { bd4 bd } }
      \letMeOut
      \drummode { bd8 tomh16 tomh <tomfh bd> tomfh tomfl8 }
      <>^\markup \bold "3×"
      \repeat volta 3 {
        \letMeOutToms \drummode { bd8 tomh16 tomh bd toml toml8 }
        \alternative {
          \volta 1,2 {
            \letMeOutToms
            \drummode { <toml bd>16 toml toml toml <toml bd> tomfh tomfh tomfh }
          }
          \volta 3 {
            \letMeOutToms
            \drummode { <toml bd>16 toml toml toml <toml bd> tomfh tomfl tomfl }
          }
        }
      }
      \letMeOutToms \drummode { r2 }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Breakdown"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      <>^\markup \bold "2×"
      \bar ".|:-|"
      \repeat volta 2 {
        \breakdownA \breakdownB \breakdownA
        \alternative {
          \volta 1 {
            \drummode {
              <cymc bd>16 bd bd8 <cymc bd>8 bd16 bd <cymc sn> sn sn sn toml
              toml tomfh tomfh
            }
          }
          \volta 2 {
            \drummode {
              <cymc bd>16 bd bd8 <cymc bd>8 bd sn32 sn bd bd sn16 bd sn sn sn
              sn
            }
          }
        }
      }
      \breakdownHalf \breakdownHalf
      \breakdownHalf
      \drummode { <cymc bd>16 bd <hho bd> bd <cymc sn bd> bd bd bd }
      \breakdownHalf \breakdownHalf
      \drummode {
        sn16 sn <cymc bd>8 sn16 sn <cymc bd>8 sn16 sn sn sn sn sn <cymc bd>8
      }
      \bar "|."
    }
  }
}
\score {
  \layout{ ragged-right = ##f }
  \new DrumStaff {
    \set DrumStaff.instrumentName = #"Last Chorus"
    \new DrumVoice = "all" {
      \numericTimeSignature
      \voiceOne
      \drummode {
        <cymc bd>2. q4
        q2 r4 \flam sn16 bd8.
      }
      \chorusChina
      \drummode { <cymc bd>4 <hho sn>8. bd16 hho8 bd sn16 sn sn sn }
      \chorusA \chorusB \chorusChina \chorusFill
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
      \crashFour \crashKicks \crashFour
      \drummode {
        <cymc bd>8 sn16 sn sn sn sn sn <cymc bd>16 tomh32 tomh sn16 sn
        sn sn tomfh tomfl
      }
      \repeat percent 3 { \outroChina }
      \drummode {
        <cymc bd>8 tomh32 tomh tomh tomh sn16 tomfh tomfl sn
        \tuplet 3/2 { <hho bd>16 sn sn } \tuplet 3/2 { sn sn sn }
        \tuplet 3/2 { toml toml toml } \tuplet 3/2 { tomfh tomfh tomfh }
        \tempo 4 = 120
        <cymc bd>8. q <cymc bd>8 r8. sn32 sn <tomfl bd>4
      }
      \bar "|."
    }
  }
}
