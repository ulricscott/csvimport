class CsvImportService
  require 'csv'

  def call(file)
    opened_file = File.open(file)
    options = { headers: true, col_sep: ',' }

    CSV.foreach(opened_file, **options) do |row|
      existing_user = User.find_by(email: row['email']) || User.find_by(phone: row['phone'])
      next if existing_user

      user_hash = {
        email: row['email'],
        username: row['email'].split('@').first,
        name: row['name'],
        surname: row['surname'],
        preferences: row['preferences'],
        phone: row['phone']
      }

      User.create!(user_hash)
    end
  end
end
