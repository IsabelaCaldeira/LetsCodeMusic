#Hellooo World! Welcome to my first track :))

live_loop :guit do
  with_fx :echo, mix: 0.32, phase: 1 do
    sample :guit_e_fifths, rate: 0.5
  end
  sample :guit_e_fifths, rate: 0.5
  sleep 8
end

live_loop :boom do
  with_fx :reverb, room: 1 do
    sample :bd_boom, amp: 10, rate: 1
  end
  sleep 4
end

live_loop :fibble do
  with_fx :reverb, room: 0.99 do
    sample :ambi_choir, rate: -0.3
  end
  sleep 4
end