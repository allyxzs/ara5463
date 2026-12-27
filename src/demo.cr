# Command-line demo for ARA 5463 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5463"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5463.summary(lang)
puts Ara5463.privacy_note(lang)
puts
puts "== Ideas =="
Ara5463::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5463.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5463.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5463.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5463::Task.new("venue", true), Ara5463::Task.new("cake")]
guests = [Ara5463::Guest.new("Ana", 1, true), Ara5463::Guest.new("Bob", 1)]
moments = [Ara5463::Moment.new("19:00", "arrival"), Ara5463::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5463.tasks_done(tasks)}/#{tasks.size} (#{Ara5463.progress(Ara5463.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5463.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5463.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5463.budget_share(195.5, guests.size)}"
puts Ara5463.retrospective(moments, lang)
puts Ara5463.welcome("Allyson", lang)
