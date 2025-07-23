require_relative '../config/environment'
require 'active_support/inflector'
require 'pry'

class InteractiveRecord
  def self.table_name
    name.downcase.pluralize
  end
end
