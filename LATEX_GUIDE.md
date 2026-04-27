# Hướng dẫn Viết và Biên dịch LaTeX (Báo cáo Thực tập SGU)

Chào mừng bạn đến với thế giới của LaTeX! Dưới đây là những hướng dẫn cơ bản để bạn hoàn thành bản báo cáo tại Đại học Sài Gòn một cách chuyên nghiệp nhất.

---

## 1. Cách Biên dịch (Compile)

Vì chúng ta sử dụng font **Times New Roman** và tiếng Việt, bạn **phải** sử dụng trình biên dịch **XeLaTeX**.

### Cách chạy lệnh từ Terminal:
Mở terminal tại thư mục `docs/` và chạy lệnh sau:
```bash
xelatex main.tex
```

> [!IMPORTANT]
> **Quy tắc "Chạy 3 lần":** Khi bạn thêm mục lục, danh sách hình ảnh hoặc tài liệu tham khảo mới, bạn nên chạy lệnh trên 2-3 lần liên tiếp. LaTeX cần lần chạy đầu để ghi nhận các mục mới và các lần sau để cập nhật số trang chính xác vào mục lục.

---

## 2. Cấu trúc Dự án (Folder Structure)

Chúng ta đã chia nhỏ dự án để dễ quản lý:
- `main.tex`: File "tổng tư lệnh". Bạn khai báo gói lệnh và gọi các chương ở đây.
- `contents/`: Thư mục chứa các file `.tex` cho từng chương (ví dụ: `chuong1.tex`, `chuong2.tex`).
- `logo.png`: Logo trường SGU dùng cho trang bìa.

---

## 3. Hướng dẫn Viết nội dung

### 3.1. Thêm một chương mới
1. Tạo file mới trong thư mục `contents/`, ví dụ: `chuong2.tex`.
2. Viết nội dung bắt đầu bằng lệnh `\chapter{Tên chương}`.
3. Mở file `main.tex`, tìm đến phần nội dung chính và thêm dòng:
   ```latex
   \include{contents/chuong2}
   ```

### 3.2. Các lệnh định dạng cơ bản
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
- **Danh sách có đánh số:** Dùng môi trường `enumerate` thay cho `itemize`.

### 3.3. Chèn hình ảnh (Cực kỳ quan trọng)
Để chèn hình, bạn dùng đoạn code sau:
```latex
\begin{figure}[htbp]
    \centering
    \includegraphics[width=0.8\textwidth]{duong_dan_anh.png}
    \caption{Tên hình ảnh hiển thị trong danh mục hình}
    \label{fig:ten_dinh_danh}
\end{figure}
```
*Lưu ý: Sau đó bạn có thể trích dẫn hình này bằng lệnh `Hình \ref{fig:ten_dinh_danh}`.*

### 3.4. Chèn bảng biểu
Dùng công cụ trực tuyến [Tables Generator](https://www.tablesgenerator.com/) để tạo code bảng nhanh chóng, sau đó dán vào LaTeX.

---

## 4. Tài liệu tham khảo (Bibliography)

Hiện tại chúng ta đang dùng cách đơn giản nhất:
```latex
\begin{thebibliography}{99}
    \bibitem{key1} Tên tác giả, \textit{Tên sách/bài viết}, Năm.
\end{thebibliography}
```
Để trích dẫn trong văn bản, bạn dùng lệnh `\cite{key1}`.

---

Chúc bạn có một kỳ thực tập thành công và bản báo cáo đạt điểm cao!
