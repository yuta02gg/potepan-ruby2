hands = ["グー", "チョキ", "パー"]
directions = ["上", "下", "左", "右"]

def get_input(range, message)
  input = nil
  while !range.include?(input)
    puts message
    input = gets.to_i
    unless range.include?(input)
      puts "不正な値です。#{range.min}~#{range.max}の数字を入力してください"
    end
  end
  input
end

loop do
  puts "--------------------"
  puts "じゃんけん..."
  puts "0(グー) 1(チョキ) 2(パー)"
  puts "--------------------"

  player_hand = get_input(0..2, "手を選んでください")
  cpu_hand = rand(0..2)

  puts "--------------------"
  puts "あなた: #{hands[player_hand]}"
  puts "相手: #{hands[cpu_hand]}"
  puts "--------------------"

  # あいこ
  if player_hand == cpu_hand
    puts "あいこで..."
    next
  end

  # 勝敗判定
  win = (player_hand == 0 && cpu_hand == 1) ||
        (player_hand == 1 && cpu_hand == 2) ||
        (player_hand == 2 && cpu_hand == 0)

  puts "あっち向いてホイ"
  puts "0(上) 1(下) 2(左) 3(右)"
  puts "--------------------"

  player_dir = get_input(0..3, "方向を選んでください")
  cpu_dir = rand(0..3)

  puts "--------------------"
  puts "あなた: #{directions[player_dir]}"
  puts "相手: #{directions[cpu_dir]}"
  puts "--------------------"

  if player_dir == cpu_dir
    puts "--------------------"
    if win
      puts "あなたの勝ち！"
    else
      puts "あなたの負け..."
    end
    puts "--------------------"
    break
  else
    puts "もう一回！"
  end
end