# Movie Review Platform

CSE 412 - Group 29

A web application that allows users to browse movies, rate movies,
and create personal watchlists using a PostgreSQL database.

## Technologies

- Python (Flask)
- HTML and CSS
- PostgreSQL

## Setup

1. Install Python and PostgreSQL.
2. Create a database named `movie_watchlist` in pgAdmin.
3. Run the `database.sql` file in the new database.
4. Open the project folder in an IDE.
5. Install the required dependencies.

Mac:
```bash
python3 -m pip install -r requirements.txt
```

Windows:
```powershell
python -m pip install -r requirements.txt
```

6. Enter your local PostgreSQL username and password and run the application.

Mac:
```bash
export DB_USER=""
export DB_PASSWORD=""
python3 app.py
```

Windows:
```powershell
$env:DB_USER=""
$env:DB_PASSWORD=""
python app.py
```

Leave the password empty if one is not required.

7. Open http://127.0.0.1:8000 in your browser.

## Features

- Browse and search movies
- Filter movies by genre
- Create and view watchlists
- Add and remove movies from watchlists
- Add and update movie ratings
- View average ratings by genre
- Switch between sample users