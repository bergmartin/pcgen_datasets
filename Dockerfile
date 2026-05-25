FROM pcgen

# The pcgen base image installs pcgen into /app.
# As per the documentation, we copy the homebrew files into the installation folders.

# Place data files in a recognized homebrew folder
COPY data/ /app/data/homebrewdata/

# Copy the export templates for character sheets
COPY outputsheets/ /app/outputsheets/

# Copy the in-app sheets
COPY preview/ /app/preview/

# Copy the core game system files
COPY system/gameModes/ /app/system/gameModes/

WORKDIR /app
