.PHONY: build build-ngoc-tin build-tuyetthu clean help

# Biên dịch LaTeX
build:
	@echo "🔨 Biên dịch 2 bản báo cáo..."
	$(MAKE) build-ngoc-tin
	$(MAKE) build-tuyetthu
	@echo "✅ Hoàn thành! File PDF: ngoc_tin.pdf, tuyet_thu.pdf"

build-ngoc-tin:
	@echo "🔨 Biên dịch báo cáo Ngọc Tín..."
	xelatex -jobname=ngoc_tin -interaction=nonstopmode main.tex > /dev/null 2>&1 || true
	xelatex -jobname=ngoc_tin -interaction=nonstopmode main.tex > /dev/null 2>&1 || true
	xelatex -jobname=ngoc_tin -interaction=nonstopmode main.tex > /dev/null 2>&1 || true

build-tuyetthu:
	@echo "🔨 Biên dịch báo cáo Tuyết Thư..."
	xelatex -jobname=tuyet_thu -interaction=nonstopmode tuyet_thu.tex > /dev/null 2>&1 || true
	xelatex -jobname=tuyet_thu -interaction=nonstopmode tuyet_thu.tex > /dev/null 2>&1 || true
	xelatex -jobname=tuyet_thu -interaction=nonstopmode tuyet_thu.tex > /dev/null 2>&1 || true

# Biên dịch với output chi tiết
build-verbose:
	@echo "🔨 Biên dịch LaTeX (chi tiết)..."
	xelatex -jobname=ngoc_tin -interaction=nonstopmode main.tex
	xelatex -jobname=ngoc_tin -interaction=nonstopmode main.tex
	xelatex -jobname=ngoc_tin -interaction=nonstopmode main.tex
	xelatex -jobname=tuyet_thu -interaction=nonstopmode tuyet_thu.tex
	xelatex -jobname=tuyet_thu -interaction=nonstopmode tuyet_thu.tex
	xelatex -jobname=tuyet_thu -interaction=nonstopmode tuyet_thu.tex
	@echo "✅ Hoàn thành! File PDF: ngoc_tin.pdf, tuyet_thu.pdf"

# Xóa file tạm thời
clean:
	@echo "🧹 Xóa file tạm thời..."
	rm -f *.aux *.log *.lof *.lot *.toc *.out *.fls *.fdb_latexmk *.synctex.gz
	rm -f contents/*.aux contents_tuyetthu/*.aux
	@echo "✅ Xóa xong!"

# Xóa tất cả (bao gồm PDF)
clean-all: clean
	@echo "🗑️  Xóa file PDF..."
	rm -f main.pdf main_tuyetthu.pdf ngoc_tin.pdf tuyet_thu.pdf
	@echo "✅ Xóa xong!"

# Hiển thị hướng dẫn
help:
	@echo "📖 Hướng dẫn sử dụng Makefile"
	@echo ""
	@echo "Lệnh có sẵn:"
	@echo "  make build          - Biên dịch 2 bản báo cáo"
	@echo "  make build-verbose  - Biên dịch với output chi tiết"
	@echo "  make clean          - Xóa file tạm thời"
	@echo "  make clean-all      - Xóa file tạm thời + PDF"
	@echo "  make help           - Hiển thị hướng dẫn này"
	@echo ""
	@echo "Ví dụ:"
	@echo "  make build          # Biên dịch cả hai báo cáo"
	@echo "  make clean          # Dọn dẹp file tạm"
