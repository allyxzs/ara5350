# Command-line demo for ARA 5350 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5350"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5350.summary(lang)
puts Ara5350.privacy_note(lang)
puts
puts "== Ideas =="
Ara5350::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5350.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5350.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5350.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5350::Task.new("venue", true), Ara5350::Task.new("cake")]
guests = [Ara5350::Guest.new("Ana", 1, true), Ara5350::Guest.new("Bob", 1)]
moments = [Ara5350::Moment.new("19:00", "arrival"), Ara5350::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5350.tasks_done(tasks)}/#{tasks.size} (#{Ara5350.progress(Ara5350.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5350.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5350.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5350.budget_share(195.5, guests.size)}"
puts Ara5350.retrospective(moments, lang)
puts Ara5350.welcome("Allyson", lang)
