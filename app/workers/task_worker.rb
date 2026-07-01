class TaskWorker
  include Sidekiq::Worker

  # def perform(task_id)
  #   task = Task.find(task_id)

  #   puts "🚀 Processing Task: #{task.name}"
  #   sleep 60
  #   puts "✅ Task completed"
  # end
  #
  #
  def perform(task_id)
    task = Task.find(task_id)

    puts "🚀 Processing Task: #{task.name}"

    # 🔥 Force failure
    raise "Something went wrong intentionally!"
  end
end
