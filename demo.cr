# Command-line demo for ARA 5236 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5236"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5236.summary(lang)
puts Ara5236.privacy_note(lang)
puts
puts "== Ideas =="
Ara5236::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5236.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5236.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5236.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5236::Task.new("venue", true), Ara5236::Task.new("cake")]
guests = [Ara5236::Guest.new("Ana", 1, true), Ara5236::Guest.new("Bob", 1)]
moments = [Ara5236::Moment.new("19:00", "arrival"), Ara5236::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5236.tasks_done(tasks)}/#{tasks.size} (#{Ara5236.progress(Ara5236.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5236.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5236.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5236.budget_share(195.5, guests.size)}"
puts Ara5236.retrospective(moments, lang)
puts Ara5236.welcome("Allyson", lang)
