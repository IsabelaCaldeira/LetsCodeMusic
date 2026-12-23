use_bpm 142

synth_vocal = :winwood_lead
synth_base  = :bass_foundation

vol_vocal = 1.3
vol_base  = 1

vocal = [
[:r,2], [:Ab5,0.5], [:G5,0.5], [:G5,0.5], [:Eb5,0.5],
[:F5,2], [:G5,1], [:G5,0.5], [:G5,1],
[:Ab5,1.5], [:Ab5,0.5], [:G5,0.5], [:G5,0.5], [:Eb5,0.5],
[:F5,1], [:Ab5,0.5], [:Bb5,1], [:Ab5,0.5], [:G5,0.5], [:F5,2.5],
[:Ab5,0.5], [:G5,0.5], [:G5,0.5], [:Eb5,0.5],
[:F5,1], [:Ab5,1], [:Eb5,1], [:Ab5,1],
[:G5,0.5], [:F5,0.5], [:G5,0.5], [:Ab5,2.5],
[:Ab5,1], [:Eb5,0.5], [:Eb5,1], [:C5,0.5], [:Eb5,0.5], [:Bb4,4.5]
]

base = [
:r,   :r,  :r,   :r,   :r,   :r,   :r,   :r,
:Db3, :F3, :Ab3, :Db4, :Eb3, :G3,  :Bb3, :Eb4,
:F3,  :Ab3, :C4, :F4,  :C4,  :Ab3, :F3,  :Ab3,
:Db3, :F3, :Ab3, :Db4, :Eb3, :G3,  :Bb3, :Eb4,
:F3,  :Ab3, :C4, :F4,  :C4,  :Ab3, :F3,  :Ab3,
:Db3, :F3, :Ab3, :Db4, :Ab2, :C3,  :Eb3, :Ab3,
:Eb2, :G2, :Bb2, :Eb3, :F2,  :Ab2, :C3,  :F3,
:Ab2, :C3, :Eb3, :Ab3, :Eb3, :C3,  :Ab2, :C3,
:Eb3, :G3, :Bb3, :Eb4, :Bb3, :G3,  :Eb3, :G3
]

with_fx :reverb, room: 0.7, mix: 0.3 do
  in_thread do
    use_synth synth_vocal
    vocal.each do |nota, dur|
      play nota, amp: vol_vocal, attack: 0.06,
      sustain: dur * 0.75, release: 0.25, cutoff: 95
      sleep dur
    end
  end

  use_synth synth_base
  base.each do |nota|
    play nota, amp: vol_base, attack: 0.01, sustain: 0.3, release: 0.2
    sleep 0.5
  end
end