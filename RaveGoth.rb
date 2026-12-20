use_bpm 220

grupos = ring(
[[47,54], [47,53], [47,52]],
[[43,50], [43,49], [43,48]],
[[52,59], [52,58], [52,57]],
[[55,62], [55,61], [55,60]]
)

duracoes = [1.5, 1.5, 1]

live_loop :bass do
  with_fx :gverb, room: 58, release: 1, mix: 0.2 do
    grupo = grupos.tick
    grupo.each_with_index do |acorde, i|
      acorde.each { |n| synth :fm, note: n, depth: 3 }
      sleep duracoes[i]
    end
  end
end

live_loop :kickums do
  sample :bd_haus, cutoff: 90, amp: 3
  sleep 2
end

live_loop :ooweee do
  with_fx :gverb, room: 58, release: 4, mix: 0.3 do
    ooee = synth :dtri, note: 43+54+1, note_slide: 0.75, sustain: 2, release: 8, amp: 0.08
    sleep 0.85
    control ooee, note: 43+54+1
    sleep 15.15
  end
end
