# Command-line demo for ARA 5773 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5773"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5773.summary(lang)
puts Ara5773.privacy_note(lang)
puts
puts "== Ideas =="
Ara5773::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5773.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5773.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5773.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5773::Task.new("venue", true), Ara5773::Task.new("cake")]
guests = [Ara5773::Guest.new("Ana", 1, true), Ara5773::Guest.new("Bob", 1)]
moments = [Ara5773::Moment.new("19:00", "arrival"), Ara5773::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5773.tasks_done(tasks)}/#{tasks.size} (#{Ara5773.progress(Ara5773.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5773.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5773.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5773.budget_share(195.5, guests.size)}"
puts Ara5773.retrospective(moments, lang)
puts Ara5773.welcome("Allyson", lang)
