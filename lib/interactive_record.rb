require_relative '../config/environment'
require 'active_support/inflector'
require 'pry'

class InteractiveRecord
  def self.table_name
    name.downcase.pluralize
  end

  def self.column_names
    sql = <<-SQL
      PRAGMA table_info('#{table_name}')
    SQL

    DB[:conn].execute(sql).map { |row| row['name'] }
  end
end
