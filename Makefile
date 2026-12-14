.PHONY: all clean

all: report/count_report.html

# Count the words in the isles book
results/isles.dat: data/isles.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=data/isles.txt --output_file=results/isles.dat
# Plot the word counts for the isles book
results/figure/isles.png: results/isles.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=results/isles.dat --output_file=results/figure/isles.png
# Count the words in the abyss book
results/abyss.dat: data/abyss.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=data/abyss.txt --output_file=results/abyss.dat

# Plot the word counts for the abyss book
results/figure/abyss.png: results/abyss.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=results/abyss.dat --output_file=results/figure/abyss.png

# Count the words in the last book
results/last.dat: data/last.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=data/last.txt --output_file=results/last.dat

# Plot the word counts for the last book
results/figure/last.png: results/last.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=results/last.dat --output_file=results/figure/last.png

# Count the words in the sierra book
results/sierra.dat: data/sierra.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=data/sierra.txt --output_file=results/sierra.dat

# Plot the word counts for the sierra book
results/figure/sierra.png: results/sierra.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=results/sierra.dat --output_file=results/figure/sierra.png
# Render the Quarto report
report/count_report.html: report/count_report.qmd \
    results/figure/isles.png \
    results/figure/abyss.png \
    results/figure/last.png \
    results/figure/sierra.png
	quarto render report/count_report.qmd
clean:
	rm -f results/isles.dat results/figure/isles.png
	rm -f results/abyss.dat results/figure/abyss.png
	rm -f results/last.dat results/figure/last.png
	rm -f results/sierra.dat results/figure/sierra.png
	rm -f report/count_report.html
	rm -rf report/count_report_files
