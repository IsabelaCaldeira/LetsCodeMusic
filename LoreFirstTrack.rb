use_bpm 135
live_loop :relogio do
  sleep 4
end
live_loop :bateria_eletronica, sync: :relogio do
  4.times do
    sample :bd_tek, amp: 1.8, cutoff: 115
    sleep 0.5
    sample :drum_cymbal_closed, amp: 0.5, rate: 1.2
    sleep 0.5
  end
end
live_loop :caixa_eletronica, sync: :relogio do
  sleep 1
  sample :sn_dub, amp: 0.9, lpf: 110
  sleep 2
  sample :sn_dub, amp: 0.9, lpf: 110
  sleep 1
end
live_loop :baixo_eletronico, sync: :relogio do
  use_synth :tb303
  4.times do
    sleep 0.25
    3.times do
      play :e1, release: 0.14, cutoff: 72, res: 0.75, amp: 1.1
      sleep 0.25
    end
  end
end
with_fx :reverb, room: 0.65, mix: 0.4 do
  live_loop :riff_arabe, sync: :relogio do
    use_synth :pluck
    melodia = [:e4, :f4, :gs4, :a4, :b4, :c5, :b4, :gs4,
               :a4, :gs4, :f4, :e4, :f4, :gs4, :f4, :e4]
melodia.each do |nota|
  play nota, release: 0.7, coef: 0.25, amp: 1.6
  sleep 0.25
end
  end
end
with_fx :reverb, room: 0.8, mix: 0.55 do
  live_loop :lead_oriental, sync: :relogio do
    use_synth :blade
    play :b4, attack: 0.2, sustain: 1.2, release: 0.6, amp: 0.65
    sleep 2
    play :c5, attack: 0.2, sustain: 0.6, release: 0.4, amp: 0.65
    sleep 1
    play :gs4, attack: 0.1, sustain: 0.6, release: 0.4, amp: 0.65
    sleep 1
  end
end