require_relative "student"
class ChattyStudent < Student
	def hello
		super
	end

	def raise_hand
		10.times { |_| super }
	end
end
