require_relative '../config/environment'
require 'active_support/inflector'
require 'pry'

class InteractiveRecord
  def initialize(attributes = {})
    attributes.each do |key, value|
      self.class.attr_accessor(key)
      send("#{key}=", value)
    end
  end

  def self.table_name
    name.downcase.pluralize
  end

  def self.column_names
    sql = <<-SQL
      PRAGMA table_info('#{table_name}')
    SQL

    DB[:conn].execute(sql).map { |row| row['name'] }
  end

  def table_name_for_insert
    self.class.table_name
  end

  def col_names_for_insert
    column_name_array.join(', ')
  end

  def values_for_insert
    column_name_array.map { |col_name| "'#{send(col_name)}'" }.join(', ')
  end

  private

  def column_name_array
    self.class.column_names.reject { |col_name| col_name == 'id' }
  end
end
