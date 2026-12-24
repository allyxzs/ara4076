# Command-line demo for ARA 4076 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4076"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4076.summary(lang)
puts Ara4076.privacy_note(lang)
puts
puts "== Ideas =="
Ara4076::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4076.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4076.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4076.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4076::Task.new("venue", true), Ara4076::Task.new("cake")]
guests = [Ara4076::Guest.new("Ana", 1, true), Ara4076::Guest.new("Bob", 1)]
moments = [Ara4076::Moment.new("19:00", "arrival"), Ara4076::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4076.tasks_done(tasks)}/#{tasks.size} (#{Ara4076.progress(Ara4076.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4076.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4076.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4076.budget_share(195.5, guests.size)}"
puts Ara4076.retrospective(moments, lang)
puts Ara4076.welcome("Allyson", lang)
