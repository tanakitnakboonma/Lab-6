"""Root entry point for the Lab 06 web app.

Run from the repository root with either command:
    python app.py
    flask --app app run

The canonical command documented in README is still `python -m src.webapp`.
"""

from src.webapp import app, main

__all__ = ["app"]

if __name__ == "__main__":
    main()
