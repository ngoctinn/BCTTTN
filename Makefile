.PHONY: build clean help

# Biên dịch LaTeX
build:
	@echo "🔨 Biên dịch LaTeX..."
	xelatex -interaction=nonstopmode main.tex > /dev/null 2>&1 || true
	xelatex -interaction=nonstopmode main.tex > /dev/null 2>&1 || true
	xelatex -interaction=nonstopmode main.tex > /dev/null 2>&1 || true
	@echo "✅ Hoàn thành! File PDF: main.pdf"

# Biên dịch với output chi tiết
build-verbose:
	@echo "🔨 Biên dịch LaTeX (chi tiết)..."
	xelatex -interaction=nonstopmode main.tex
	xelatex -interaction=nonstopmode main.tex
	xelatex -interaction=nonstopmode main.tex
	@echo "✅ Hoàn thành! File PDF: main.pdf"

# Xóa file tạm thời
clean:
	@echo "🧹 Xóa file tạm thời..."
	rm -f *.aux *.log *.lof *.lot *.toc *.out *.fls *.fdb_latexmk *.synctex.gz
	rm -f contents/*.aux
	@echo "✅ Xóa xong!"

# Xóa tất cả (bao gồm PDF)
clean-all: clean
	@echo "🗑️  Xóa file PDF..."
	rm -f main.pdf
	@echo "✅ Xóa xong!"

# Hiển thị hướng dẫn
help:
	@echo "📖 Hướng dẫn sử dụng Makefile"
	@echo ""
	@echo "Lệnh có sẵn:"
	@echo "  make build          - Biên dịch LaTeX (3 lần)"
	@echo "  make build-verbose  - Biên dịch với output chi tiết"
	@echo "  make clean          - Xóa file tạm thời"
	@echo "  make clean-all      - Xóa file tạm thời + PDF"
	@echo "  make help           - Hiển thị hướng dẫn này"
	@echo ""
	@echo "Ví dụ:"
	@echo "  make build          # Biên dịch báo cáo"
	@echo "  make clean          # Dọn dẹp file tạm"
