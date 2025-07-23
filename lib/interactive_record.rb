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

  def save
    insert
  end

  def self.find_by_name(name)
    sql = <<-SQL
      SELECT * FROM #{table_name} WHERE name = "#{name}"
    SQL
    DB[:conn].execute(sql)
  end

  def self.find_by(attribute)
    sql = <<-SQL
      SELECT * FROM #{table_name} WHERE #{attribute.keys[0]} = "#{attribute.values[0]}"
    SQL
    DB[:conn].execute(sql)
  end

  private

  def insert
    sql = <<-SQL
      INSERT INTO #{table_name_for_insert} (#{col_names_for_insert}) VALUES (#{values_for_insert})
    SQL
    DB[:conn].execute(sql)
    self.id = DB[:conn].last_insert_row_id
  end

  def column_name_array
    self.class.column_names.reject { |col_name| col_name == 'id' }
  end
end
