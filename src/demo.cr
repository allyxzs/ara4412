# Command-line demo for ARA 4412 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4412"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4412.summary(lang)
puts Ara4412.privacy_note(lang)
puts
puts "== Ideas =="
Ara4412::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4412.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4412.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4412.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4412::Task.new("venue", true), Ara4412::Task.new("cake")]
guests = [Ara4412::Guest.new("Ana", 1, true), Ara4412::Guest.new("Bob", 1)]
moments = [Ara4412::Moment.new("19:00", "arrival"), Ara4412::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4412.tasks_done(tasks)}/#{tasks.size} (#{Ara4412.progress(Ara4412.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4412.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4412.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4412.budget_share(195.5, guests.size)}"
puts Ara4412.retrospective(moments, lang)
puts Ara4412.welcome("Allyson", lang)
