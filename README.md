# 📋 User Import & Management App

A simple Rails 8.0.1 application built with Ruby 3.3.1 that allows you to:

- 📂 Bulk import users from CSV files
- 🧍 Manually create users via a web form
- 🧾 View, browse, and manage existing users

---

## 🚀 Features

- ✅ CSV import of user data via a service object
- ✅ Auto-skip duplicates based on email or phone
- ✅ Manual user creation via web interface
- ✅ Basic user listing and show views

---

## 📁 Folder Structure Highlights

app/
├── controllers/
│ └── users_controller.rb
├── views/
│ └── users/
│ ├── index.html.erb # List users and import CSV
│ ├── new.html.erb # Manual user creation
│ └── _form.html.erb # Shared form partial
├── services/
│ └── csv_import_service.rb # CSV import logic



---
## 📄 CSV Format Example

Make sure your file has headers like the following:

```csv
email,name,surname,preferences,phone
jane.doe@example.com,Jane,Doe,vegan,0241234567
john.smith@example.com,John,Smith,gluten-free,0207654321
```
## 📦 Using the CSV Import

You can import users from a CSV file in two ways:

### 🧑‍💻 Rails Console
```ruby
	CsvImportService.new.call("path/to/your_file.csv")
```

### 🌐 Web UI

If you’ve added a file upload form to `users/index.html.erb`, you can upload your CSV directly from the browser.

---

## 🧑 Manual User Creation

Navigate to `/users` and click on **“New user”** to manually create a new user through the form.

---

## ⚙️ Requirements

- **Ruby** 3.3.1
    
- **Rails** 8.0.1
    
- PostgreSQL or your preferred database
    
- The application comes with a fully defined `User` model and database schema. No additional setup required.
    

---

## 🛠 Planned Features

- Admin UI for user and survey management
- Background job support for large CSV files
- Upload history and import logs
- Role-based permissions
- Extended survey and customer features

---
📬 Getting Started
1. Clone the repo:
```bash
	git clone https://github.com/ulricscott/csvimport.git
	cd csvimport
```
2. Install dependencies:
```bash
	bundle install
```
3. Set up the database:
```bash
	rails db:setup
```
4. Start the server:
```bash
	bin/dev
```
5. Visit [http://localhost:3000/users](http://localhost:3000/users) to manage users.

---
## 🤝 Contributing

Pull requests are welcome! If you’d like to contribute:

1. Fork the repo
2. Create a new branch:
```bash
	git checkout -b feature-name
```
3. Make your changes
4. Commit and push:
```bash
	git push origin feature-name
```
5. Open a pull request

---

## 📄 License

This project is licensed under the MIT License.

---

## 📬 Contact

Built with 🍜 by [@ulricscott](https://github.com/ulricscott)