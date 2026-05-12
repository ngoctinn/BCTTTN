# Hướng Dẫn Format LaTeX Chuẩn Báo Cáo KLTN

## 📋 Tổng Quan

Báo cáo KLTN của bạn đã được chuẩn hóa theo tiêu chuẩn của các trường đại học Việt Nam. Dưới đây là hướng dẫn chi tiết về format và cách sử dụng.

## 🎯 Các Packages Chính Được Sử Dụng

### 1. **Cơ Bản**
- `fontspec` - Hỗ trợ font Times New Roman
- `babel` + `babelprovide` - Hỗ trợ tiếng Việt
- `geometry` - Cấu hình lề (3.5cm trái, 2cm phải, 2cm trên dưới)
- `setspace` - Cấu hình khoảng cách dòng (1.5 dòng)
- `indentfirst` - Thụt đầu dòng cho đoạn đầu tiên

### 2. **Định Dạng Trang**
- `fancyhdr` - Tùy chỉnh header/footer
- `hyperref` - Tạo liên kết trong PDF
- `bookmark` - Tạo bookmark trong PDF

### 3. **Nội Dung**
- `graphicx` - Chèn hình ảnh
- `amsmath`, `amssymb` - Công thức toán học
- `listings` - Hiển thị code
- `float`, `caption`, `subcaption` - Quản lý hình ảnh và bảng
- `booktabs` - Tạo bảng đẹp
- `tikz` - Vẽ hình

## 📐 Cấu Hình Format

### Font và Kích Thước
- **Font chính**: Times New Roman, 13pt
- **Khoảng cách dòng**: 1.5 dòng
- **Thụt đầu dòng**: 1.27cm

### Lề Trang
```
Trái: 3.5cm
Phải: 2.0cm
Trên: 2.0cm
Dưới: 2.0cm
```

### Tiêu Đề
- **Chương (Chapter)**: UPPERCASE, 14pt, đậm, căn giữa
- **Mục 1 (Section)**: 13pt, đậm
- **Mục 2 (Subsection)**: 13pt, đậm
- **Mục 3 (Subsubsection)**: 13pt, đậm, nghiêng

## 📝 Cách Sử Dụng

### 1. Tạo Chương Mới
```latex
\chapter{TÊN CHƯƠNG}

\section{Mục 1}
Nội dung...

\subsection{Mục 1.1}
Nội dung...

\subsubsection{Mục 1.1.1}
Nội dung...
```

### 2. Chèn Hình Ảnh
```latex
\begin{figure}[h]
    \centering
    \includegraphics[width=0.8\textwidth]{path/to/image.png}
    \caption{Mô tả hình ảnh}
    \label{fig:label_name}
\end{figure}
```

### 3. Tạo Bảng
```latex
\begin{table}[h]
    \centering
    \caption{Mô tả bảng}
    \begin{tabular}{|c|c|c|}
        \hline
        Cột 1 & Cột 2 & Cột 3 \\
        \hline
        Dữ liệu 1 & Dữ liệu 2 & Dữ liệu 3 \\
        \hline
    \end{tabular}
    \label{tab:label_name}
\end{table}
```

### 4. Chèn Code
```latex
\begin{lstlisting}[language=Python, caption=Mô tả code]
def hello():
    print("Hello World")
\end{lstlisting}
```

### 5. Tham Chiếu
```latex
Như được trình bày trong Hình \ref{fig:label_name}...
Theo Bảng \ref{tab:label_name}...
Xem \cite{aws_docs}...
```

## 📚 Cấu Trúc Báo Cáo

```
main.tex (file chính)
├── Trang bìa
├── Lời cảm ơn
├── Lời cam đoan
├── Mục lục (TOC)
├── Danh sách hình ảnh (LOF)
├── Danh sách bảng (LOT)
├── Viết tắt (contents/viettat.tex)
├── Mô đạn (contents/modan.tex)
├── Chương 1-5 (contents/chuong1-5.tex)
├── Nhật ký (contents/nhatky.tex)
├── Kết luận (contents/ketluan.tex)
└── Tài liệu tham khảo
```

## 🔨 Lệnh Build

### Build báo cáo
```bash
make build
```

### Build với output chi tiết
```bash
make build-verbose
```

### Xóa file tạm
```bash
make clean
```

### Xóa tất cả (bao gồm PDF)
```bash
make clean-all
```

## ✅ Kiểm Tra Format

Sau khi biên dịch, kiểm tra:
- ✓ Trang bìa có logo và thông tin đúng
- ✓ Mục lục được tạo tự động
- ✓ Danh sách hình ảnh và bảng
- ✓ Số trang đúng
- ✓ Tài liệu tham khảo đầy đủ
- ✓ Không có lỗi LaTeX

## 🎨 Định Dạng Văn Bản

### In Đậm
```latex
\textbf{Văn bản đậm}
```

### In Nghiêng
```latex
\textit{Văn bản nghiêng}
```

### In Đậm + Nghiêng
```latex
\textbf{\textit{Văn bản đậm nghiêng}}
```

### Danh Sách Không Thứ Tự
```latex
\begin{itemize}
    \item Mục 1
    \item Mục 2
    \item Mục 3
\end{itemize}
```

### Danh Sách Có Thứ Tự
```latex
\begin{enumerate}
    \item Mục 1
    \item Mục 2
    \item Mục 3
\end{enumerate}
```

## 📖 Tài Liệu Tham Khảo

Thêm tài liệu tham khảo trong `main.tex`:

```latex
\bibitem{key_name} Tác giả, \textit{Tiêu đề}, 
Nhà xuất bản, Năm.
```

Tham chiếu trong văn bản:
```latex
Theo \cite{key_name}...
```

## 🐛 Khắc Phục Lỗi Thường Gặp

### Lỗi: "Undefined control sequence"
- Kiểm tra xem package có được import không
- Kiểm tra tên lệnh có đúng không

### Lỗi: "File not found"
- Kiểm tra đường dẫn file
- Đảm bảo file tồn tại

### Cảnh báo: "Underfull \hbox"
- Bình thường, không ảnh hưởng đến kết quả
- Có thể sửa bằng cách thêm `\sloppy` hoặc điều chỉnh từ

### Cảnh báo: "Label may have changed"
- Biên dịch lại 2-3 lần để cập nhật tham chiếu

## 💡 Mẹo Hữu Ích

1. **Luôn biên dịch 3 lần** để cập nhật TOC, LOF, LOT
2. **Sử dụng `\label` và `\ref`** thay vì gõ số trang thủ công
3. **Giữ code sạch** với indentation đúng
4. **Sử dụng comment** để tổ chức code
5. **Backup thường xuyên** trước khi thay đổi lớn

## 📞 Hỗ Trợ

Nếu gặp vấn đề:
1. Kiểm tra file log: `main.log`
2. Tìm kiếm lỗi trên Google hoặc TeX Stack Exchange
3. Xem lại LATEX_GUIDE.md gốc

---

**Cập nhật lần cuối**: Tháng 4 năm 2026
**Phiên bản**: 2.0 (Chuẩn hóa KLTN)
