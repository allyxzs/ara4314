# Command-line demo for ARA 4314 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4314"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4314.summary(lang)
puts Ara4314.privacy_note(lang)
puts
puts "== Ideas =="
Ara4314::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4314.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4314.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4314.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4314::Task.new("venue", true), Ara4314::Task.new("cake")]
guests = [Ara4314::Guest.new("Ana", 1, true), Ara4314::Guest.new("Bob", 1)]
moments = [Ara4314::Moment.new("19:00", "arrival"), Ara4314::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4314.tasks_done(tasks)}/#{tasks.size} (#{Ara4314.progress(Ara4314.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4314.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4314.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4314.budget_share(195.5, guests.size)}"
puts Ara4314.retrospective(moments, lang)
puts Ara4314.welcome("Allyson", lang)
