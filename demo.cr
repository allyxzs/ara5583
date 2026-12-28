# Command-line demo for ARA 5583 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5583"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5583.summary(lang)
puts Ara5583.privacy_note(lang)
puts
puts "== Ideas =="
Ara5583::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5583.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5583.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5583.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5583::Task.new("venue", true), Ara5583::Task.new("cake")]
guests = [Ara5583::Guest.new("Ana", 1, true), Ara5583::Guest.new("Bob", 1)]
moments = [Ara5583::Moment.new("19:00", "arrival"), Ara5583::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5583.tasks_done(tasks)}/#{tasks.size} (#{Ara5583.progress(Ara5583.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5583.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5583.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5583.budget_share(195.5, guests.size)}"
puts Ara5583.retrospective(moments, lang)
puts Ara5583.welcome("Allyson", lang)
