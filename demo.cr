# Command-line demo for ARA 5389 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5389"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5389.summary(lang)
puts Ara5389.privacy_note(lang)
puts
puts "== Ideas =="
Ara5389::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5389.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5389.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5389.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5389::Task.new("venue", true), Ara5389::Task.new("cake")]
guests = [Ara5389::Guest.new("Ana", 1, true), Ara5389::Guest.new("Bob", 1)]
moments = [Ara5389::Moment.new("19:00", "arrival"), Ara5389::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5389.tasks_done(tasks)}/#{tasks.size} (#{Ara5389.progress(Ara5389.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5389.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5389.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5389.budget_share(195.5, guests.size)}"
puts Ara5389.retrospective(moments, lang)
puts Ara5389.welcome("Allyson", lang)
