# Báo Cáo Thực Tập Tốt Nghiệp - Đại Học Sài Gòn

Dự án LaTeX cho báo cáo thực tập tốt nghiệp tại Trường Đại Học Sài Gòn.

## 📁 Cấu Trúc Thư Mục

```
.
├── main.tex                 # File chính - điểm khởi đầu
├── contents/                # Nội dung các chương
│   ├── chuong1.tex         # Chương 1
│   ├── chuong2.tex         # Chương 2
│   ├── chuong3.tex         # Chương 3
│   ├── chuong4.tex         # Chương 4
│   ├── chuong5.tex         # Chương 5
│   ├── nhatky.tex          # Nhật ký thực tập
│   ├── ketluan.tex         # Kết luận
│   └── viettat.tex         # Viết tắt
├── assets/                  # Hình ảnh, logo, tài nguyên
│   ├── Logo-DH-Sai-Gon-SGU.png
│   ├── clean_arch_*.png
│   └── lexi_ui.png
├── build/                   # Thư mục build (tạo file PDF)
├── LATEX_GUIDE.md          # Hướng dẫn chi tiết
├── README.md               # File này
└── .gitignore              # Bỏ qua file tạm thời

```

## 🚀 Cách Sử Dụng

### 1. Biên Dịch (Compile)

Sử dụng **XeLaTeX** (hỗ trợ font Times New Roman + tiếng Việt):

```bash
xelatex main.tex
```

**Quy tắc "Chạy 3 lần":** Khi thêm mục lục, danh sách hình ảnh hoặc tài liệu tham khảo mới, chạy lệnh trên 2-3 lần liên tiếp để cập nhật số trang chính xác.

### 2. Thêm Chương Mới

1. Tạo file mới trong `contents/`, ví dụ: `chuong6.tex`
2. Bắt đầu bằng:
   ```latex
   \chapter{Tên Chương}
   
   Nội dung chương...
   ```
3. Thêm vào `main.tex`:
   ```latex
   \include{contents/chuong6}
   ```

### 3. Chèn Hình Ảnh

```latex
\begin{figure}[htbp]
    \centering
    \includegraphics[width=0.8\textwidth]{assets/ten_hinh.png}
    \caption{Mô tả hình ảnh}
    \label{fig:ten_dinh_danh}
\end{figure}
```

Trích dẫn: `Hình \ref{fig:ten_dinh_danh}`

### 4. Chèn Bảng

Sử dụng [Tables Generator](https://www.tablesgenerator.com/) để tạo code bảng nhanh chóng.

## 📝 Định Dạng Cơ Bản

- **In đậm:** `\textbf{văn bản}`
- **In nghiêng:** `\textit{văn bản}`
- **Gạch chân:** `\underline{văn bản}`
- **Danh sách không đánh số:**
  ```latex
  \begin{itemize}
      \item Ý thứ nhất
      \item Ý thứ hai
  \end{itemize}
  ```
- **Danh sách có đánh số:** Dùng `enumerate`

## 📚 Tài Liệu Tham Khảo

Thêm tài liệu tham khảo trong `main.tex`:

```latex
\begin{thebibliography}{99}
    \bibitem{key1} Tên tác giả, \textit{Tên sách}, Năm.
\end{thebibliography}
```

Trích dẫn: `\cite{key1}`

## 🔧 Cấu Hình

- **Font:** Times New Roman, 13pt
- **Khoảng cách:** 1.5 dòng
- **Lề:** Trái 3.5cm, phải 2cm, trên/dưới 2cm
- **Ngôn ngữ:** Tiếng Việt

## � Cấu Trúc Báo Cáo Tiêu Chuẩn

### Thứ Tự Các Phần

1. **Trang Bìa** - Thông tin cơ bản (tự động tạo)
2. **Lời Cảm Ơn** - Cảm ơn người hướng dẫn, công ty
3. **Mục Lục** - Tự động tạo từ `\chapter` và `\section`
4. **Danh Sách Hình Ảnh** - Tự động tạo từ `\caption`
5. **Danh Sách Bảng** - Tự động tạo từ bảng
6. **Viết Tắt** - Giải thích các từ viết tắt
7. **Nội Dung Chính** - Các chương (Chương 1-5)
8. **Kết Luận** - Tóm tắt và đánh giá
9. **Tài Liệu Tham Khảo** - Danh sách nguồn
10. **Phụ Lục** - Thông tin bổ sung (nếu có)

### Cấu Trúc Chương

Mỗi chương nên có:
- **Giới thiệu** - Nêu rõ nội dung chương
- **Các phần chính** - Chia thành `\section` và `\subsection`
- **Kết luận chương** - Tóm tắt điểm chính

### Cấu Trúc Nội Dung Chương 1 (Giới Thiệu)

```
Chương 1: GIỚI THIỆU
├── 1.1 Giới thiệu công ty thực tập
│   ├── Logo công ty + Caption
│   ├── Thông tin cơ bản (tên, địa chỉ, website)
│   ├── Giới thiệu chung
│   ├── Hành trình phát triển
│   ├── Cơ cấu tổ chức
│   └── Các đơn vị đối tác
├── 1.2 Nhiệm vụ thực tập
│   ├── Thông tin chương trình
│   ├── Giới thiệu chương trình First Cloud AI Journey
│   ├── Nội dung và nhiệm vụ thực tập
│   ├── Dự án thực tế (Lexi)
│   └── Kết quả đạt được
└── 1.3 Kết luận chương 1
```

### Cấu Trúc Nội Dung Chương 2 (Quá Trình Thực Tập)

```
Chương 2: QUÁ TRÌNH THỰC TẬP
├── 2.1 Giới thiệu
├── 2.2 Quy trình làm việc tại AWS Vietnam
├── 2.3 Công nghệ và công cụ sử dụng
├── 2.4 Quá trình phát triển dự án Lexi
└── 2.5 Kết luận chương
```

### Cấu Trúc Nội Dung Chương 3 (Kết Quả Thực Tập)

```
Chương 3: KẾT QUẢ THỰC TẬP
├── 3.1 Giới thiệu
├── 3.2 Sản phẩm hoàn thành
├── 3.3 Đánh giá kết quả
├── 3.4 Bài học và kinh nghiệm
└── 3.5 Kết luận chương
```

### Cấu Trúc Nội Dung Chương 4 (Kết Luận và Kiến Nghị)

```
Chương 4: KẾT LUẬN VÀ KIẾN NGHỊ
├── 4.1 Kết luận
│   ├── Về kiến thức và kỹ năng
│   ├── Về sản phẩm
│   └── Về môi trường thực tập
├── 4.2 Kiến nghị
│   ├── Đối với AWS Vietnam
│   ├── Đối với nhà trường
│   └── Đối với sinh viên
└── 4.3 Lời kết
```

## 📐 Quy Tắc Viết Báo Cáo

### Quy Tắc Chung

1. **Không chèn hình ảnh kiến trúc trong Chương 1** - Chỉ dùng logo công ty với caption
2. **Mỗi hình ảnh phải có caption** - Mô tả rõ ràng, ngắn gọn
3. **Mỗi hình ảnh phải có label** - Để tham chiếu: `\label{fig:ten_dinh_danh}`
4. **Tham chiếu hình ảnh** - Dùng `Hình \ref{fig:ten_dinh_danh}` thay vì "hình trên"
5. **Tham chiếu bảng** - Dùng `Bảng \ref{tab:ten_dinh_danh}`

### Quy Tắc Định Dạng

- **Tiêu đề chương:** `\chapter{TÊN CHƯƠNG}` (tự động in hoa)
- **Tiêu đề mục:** `\section{Tên Mục}` (cấp 1)
- **Tiêu đề mục con:** `\subsection{Tên Mục Con}` (cấp 2)
- **Tiêu đề mục con cấp 3:** `\subsubsection{Tên Mục Con Cấp 3}`
- **Không dùng `\subsubsubsection`** - Tối đa 3 cấp

### Quy Tắc Danh Sách

- **Danh sách không đánh số:** Dùng `itemize` cho các ý không liên quan thứ tự
- **Danh sách có đánh số:** Dùng `enumerate` cho các bước, quy trình
- **Danh sách mô tả:** Dùng `\noindent\textbf{Tiêu đề:}` cho các mục có giải thích

### Quy Tắc Danh Mục Thuật Ngữ và Từ Viết Tắt

- **Sử dụng bảng không có border** - Dùng `tabularx` với `@{}` để loại bỏ khoảng cách
- **Không dùng `\toprule`, `\midrule`, `\bottomrule`** - Bảng không có kẻ
- **Sử dụng dấu `:`** - Cách giữa thuật ngữ và giải thích bằng dấu `:`
- **Căn chỉnh:** Cột 1 (thuật ngữ) căn trái, cột 2 (giải thích) tự động xuống dòng

**Ví dụ:**
```latex
\chapter*{Danh mục các từ viết tắt}
\addcontentsline{toc}{chapter}{DANH MỤC CÁC TỪ VIẾT TẮT}

\begin{table}[H]
    \centering
    \begin{tabularx}{\textwidth}{@{}lX@{}}
        AWS & : Amazon Web Services \\
        IAM & : Identity and Access Management \\
        API & : Application Programming Interface \\
    \end{tabularx}
\end{table}
```

### Quy Tắc Hình Ảnh

```latex
\begin{figure}[H]  % H = Here (chèn tại vị trí này)
    \centering
    \includegraphics[width=0.8\textwidth]{assets/ten_hinh.png}
    \caption{Mô tả hình ảnh - ngắn gọn, rõ ràng}
    \label{fig:ten_dinh_danh}
\end{figure}
```

- **Chiều rộng:** 0.4-0.5 cho logo, 0.8-0.9 cho sơ đồ/kiến trúc
- **Caption:** Bắt đầu bằng danh từ, không dấu chấm cuối
- **Label:** Dùng `fig:` prefix cho hình, `tab:` cho bảng

### Quy Tắc Bảng

```latex
\begin{table}[H]
    \centering
    \caption{Mô tả bảng}
    \label{tab:ten_dinh_danh}
    \begin{tabular}{|c|c|c|}
        \hline
        Cột 1 & Cột 2 & Cột 3 \\
        \hline
        ...
    \end{tabular}
\end{table}
```

### Quy Tắc Viết Nội Dung

1. **Tránh dòng trống liên tiếp** - Tối đa 1 dòng trống giữa các đoạn
2. **Sử dụng `\noindent` trước danh sách** - Dòng giới thiệu trước `itemize` hoặc `enumerate` nên dùng `\noindent` để không thụt lề
3. **Hạn chế dùng `\textbf{}` (bold)** - Chỉ dùng cho tiêu đề hoặc khi thực sự cần thiết (nhấn mạnh quan trọng)
4. **Sử dụng `\url{}`** - Cho các liên kết web
5. **Sử dụng `\cite{}`** - Cho tài liệu tham khảo
6. **Tránh viết tắt không giải thích** - Giải thích lần đầu tiên sử dụng
7. **Tránh lặp từ và motif** - Không lặp lại cùng một cấu trúc câu hoặc từ ngữ trong các đoạn liên tiếp
8. **Tránh dùng dấu ngoặc () để bổ sung từ tiếng Anh** - Nếu là thuật ngữ chuyên ngành, ghi thẳng ra không cần giải thích trong ngoặc
9. **Thuật ngữ chuyên ngành** - Ghi trực tiếp mà không cần dấu ngoặc hoặc giải thích (ví dụ: "Serverless", "Infrastructure as Code", "CI/CD pipeline")

**Ví dụ:**
```latex
% ❌ Sai - Lặp từ, dùng ngoặc
Chương trình thực tập được thực hiện dưới hình thức Workforce Bootcamp 
(First Cloud AI Journey). Chương trình này được thực hiện tại AWS Vietnam.

% ✅ Đúng - Tránh lặp, không dùng ngoặc
Chương trình thực tập được thực hiện dưới hình thức Workforce Bootcamp 
– First Cloud AI Journey tại AWS Vietnam.

% ❌ Sai - Dùng ngoặc để giải thích thuật ngữ
Em đã thực hành triển khai các dịch vụ như Lambda (hàm không máy chủ), 
API Gateway (cổng API), DynamoDB (cơ sở dữ liệu NoSQL).

% ✅ Đúng - Ghi trực tiếp thuật ngữ
Em đã thực hành triển khai các dịch vụ như Lambda, API Gateway, DynamoDB.
```

### Quy Tắc Biên Dịch

- **Chạy 3 lần XeLaTeX** khi thêm mục lục, danh sách hình, hoặc tài liệu tham khảo mới
- **Xóa file tạm thời** (`.aux`, `.log`, `.toc`) nếu gặp lỗi: `make clean`
- **Kiểm tra lỗi** trong file `.log` nếu PDF không tạo được

## �📖 Xem Thêm

- [LATEX_GUIDE.md](LATEX_GUIDE.md) - Hướng dẫn chi tiết
- [Overleaf LaTeX Tutorial](https://www.overleaf.com/learn)

---

**Chúc bạn hoàn thành báo cáo thành công! 🎓**
