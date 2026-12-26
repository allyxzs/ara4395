# Command-line demo for ARA 4395 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4395"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4395.summary(lang)
puts Ara4395.privacy_note(lang)
puts
puts "== Ideas =="
Ara4395::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4395.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4395.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4395.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4395::Task.new("venue", true), Ara4395::Task.new("cake")]
guests = [Ara4395::Guest.new("Ana", 1, true), Ara4395::Guest.new("Bob", 1)]
moments = [Ara4395::Moment.new("19:00", "arrival"), Ara4395::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4395.tasks_done(tasks)}/#{tasks.size} (#{Ara4395.progress(Ara4395.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4395.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4395.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4395.budget_share(195.5, guests.size)}"
puts Ara4395.retrospective(moments, lang)
puts Ara4395.welcome("Allyson", lang)
