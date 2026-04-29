---
title: "Đề án dự án"
date: "2026-04-28"
weight: 2
chapter: false
pre: " <b> 2. </b> "
---

## Đề án dự án: Lexi - Nền tảng luyện nói tiếng Anh tích hợp trí tuệ nhân tạo

---

### Mục lục
- [Tóm tắt dự án](#tóm-tắt-dự-án)
- [Tuyên bố vấn đề và Giải pháp](#tuyên-bố-vấn-đề-và-giải-pháp)
- [Kiến trúc giải pháp](#kiến-trúc-giải-pháp)
- [Chiến lược triển khai](#chiến-lược-triển-khai)
- [Dự toán ngân sách](#dự-toán-ngân-sách)
- [Đánh giá rủi ro](#đánh-giá-rủi-ro)
- [Kết quả mong đợi](#kết quả-mong-đợi)

---

### Tóm tắt dự án

**Lexi** là một nền tảng luyện nói tiếng Anh hiệu năng cao được thiết kế để loại bỏ "nỗi sợ nói" thông qua các cuộc hội thoại tự nhiên, thời gian thực với gia sư AI. Khác với các ứng dụng truyền thống, Lexi-BE được xây dựng trên kiến trúc **AWS Serverless** hoàn chỉnh, tích hợp **Trí tuệ nhân tạo tạo sinh** để xử lý **Turn-by-Turn Analysis**, bộ nhớ dài hạn **AgentCore Memory** và hệ thống **Spaced Repetition System (SRS)** để cá nhân hóa việc ghi nhớ từ vựng.

Nền tảng cung cấp lớp định danh chuẩn sản xuất thông qua **Amazon Cognito**, xử lý âm thanh độ trễ thấp qua **WebSocket API Gateway** và phân tích người học thông minh bằng **Amazon Bedrock**.

---

### Tuyên bố vấn đề và Giải pháp

#### Vấn đề hiện tại
*   **Thiếu môi trường thực hành:** Tìm kiếm gia sư là con người thường tốn kém và bị giới hạn bởi thời gian.
*   **AI thiếu bộ nhớ dài hạn:** Các hệ thống AI hiện tại thiếu khả năng ghi nhớ lỗi sai của người dùng qua các phiên học, dẫn đến việc lặp lại các chỉ dẫn cũ.
*   **Nội dung thiếu linh hoạt:** Tài liệu học tập tĩnh không thể thích ứng với trình độ thực tế theo khung CEFR (A1-C2) của người học.
*   **Sự mai một vốn từ:** Từ vựng mới dễ bị lãng quên do thiếu cơ chế ôn tập có cấu trúc.

#### Giải pháp đề xuất
Lexi giải quyết các thách thức này thông qua bốn trụ cột cốt lõi:
1.  **Tương tác nhập vai:** Giao tiếp giọng nói song công thời gian thực qua **WebSockets**.
2.  **Formative Assessment:** Phản hồi song ngữ Anh - Việt tức thì cho từng lượt nói, chỉ ra các lỗi ngữ pháp và phát âm.
3.  **Cá nhân hóa dài hạn:** Sử dụng **Bedrock AgentCore Memory** để theo dõi các mẫu lỗi sai của người học trong vòng 365 ngày.
4.  **Phát triển thích ứng:** Hệ thống Flashcard dựa trên SRS đảm bảo từ vựng được ôn tập vào thời điểm tối ưu để ghi nhớ.

---

### Kiến trúc giải pháp

Kiến trúc được thiết kế theo mô hình hướng sự kiện và không máy chủ, tối ưu hóa cho độ trễ dưới một giây trong vòng lặp "Giọng nói - AI - Giọng nói".

#### 1. Danh mục công nghệ chi tiết

| Thành phần | Công nghệ sử dụng | Chi tiết |
| :--- | :--- | :--- |
| **Giao diện** | **Next.js 15** | App Router, Tailwind CSS, Zustand để quản lý trạng thái. |
| **Định danh** | **Amazon Cognito** | User Pool hỗ trợ Google OAuth và Identity Pool cho STS credentials. |
| **Tính toán** | **AWS Lambda** | Runtime Python 3.12 điều phối logic nghiệp vụ và các dịch vụ AI. |
| **Giao tiếp Real-time** | **API Gateway** | REST cho quản lý hồ sơ; WebSocket cho truyền phát âm thanh. |
| **Bộ não AI** | **Amazon Bedrock** | Nova Micro cho suy luận độ trễ thấp và AgentCore cho bộ nhớ. |
| **Xử lý giọng nói** | **Transcribe & Polly** | STT thời gian thực và Neural TTS cho tương tác sống động. |
| **Lưu trữ** | **DynamoDB & S3** | NoSQL cho siêu dữ liệu; S3 để lưu trữ tệp âm thanh. |

#### 2. Quy trình AWS (Ghi chú sơ đồ kiến trúc)
> **[Sơ đồ kiến trúc: Chèn sơ đồ chi tiết thể hiện sự tương tác giữa WebSocket API, Lambda Orchestrator, Bedrock AgentCore và DynamoDB User Profiles.]**

1.  **Xác thực:** Người dùng đăng nhập qua **Cognito** và nhận JWT. Pre Sign-Up Lambda liên kết các tài khoản mạng xã hội.
2.  **Kết nối:** Giao diện thiết lập kết nối **WebSocket**. **Identity Pool** cung cấp quyền tạm thời cho **Transcribe**.
3.  **Xử lý thời gian thực:** Các phân đoạn âm thanh được truyền đến **Transcribe**. Văn bản được gửi qua WebSocket đến **Lambda**.
4.  **Vòng lặp trí tuệ:** Lambda gọi **Bedrock Nova Micro** để tạo phản hồi. **AgentCore** truy xuất và cập nhật các mẫu lỗi của người dùng.
5.  **Đầu ra:** Văn bản của AI được chuyển đổi bởi **Polly** và truyền ngược lại máy khách.

---

### Chiến lược triển khai

Việc triển khai dự án tập trung vào tính sẵn sàng cao và bảo mật thông qua bốn module cốt lõi:

#### Định danh và Bảo mật
*   **Federated Identity:** Tự động liên kết tài khoản mạng xã hội (Google) và tài khoản hệ thống thông qua **Pre Sign-Up Lambda Triggers**.
*   **Thắt chặt bảo mật:** Triển khai **AWS WAF** để giới hạn lưu lượng và **IAM Least Privilege** để kiểm soát quyền truy cập dịch vụ AI.

#### Điều phối và Tính toán
*   **ConversationOrchestrator:** Hàm Lambda trung tâm quản lý ngữ cảnh hội thoại có trạng thái.
*   **Tối ưu hiệu suất:** Sử dụng **Provisioned Concurrency** cho các triggers quan trọng để loại bỏ độ trễ Cold Start.

#### Trí tuệ và Bộ nhớ
*   **Turn-by-Turn Analysis:** Phân tích bất đồng bộ từng lượt hội thoại để xác định các điểm cải thiện về ngữ pháp và từ vựng.
*   **AgentCore Memory:** Cửa sổ trượt 365 ngày lưu trữ các mẫu lỗi và tiến trình học tập riêng biệt của từng người dùng.

#### Luồng xử lý giọng nói
*   **Speech-to-Text (STT):** Truyền phát thời gian thực hỗ trợ từ vựng tùy chỉnh để nhận diện tốt hơn các thuật ngữ chuyên môn.
*   **Text-to-Speech (TTS):** Sử dụng giọng nói thần kinh chất lượng cao để duy trì sự tương tác của người học.

---

### Dự toán ngân sách

Dựa trên dự báo quy mô **1.000 người dùng hoạt động hàng tháng (MAU)** với trung bình 10 phiên học (10 phút mỗi phiên) mỗi tháng.

| Dịch vụ AWS | Thành phần / Cơ sở sử dụng | Chi phí (USD/tháng) |
| :--- | :--- | :--- |
| **Amazon Bedrock** | Nova Micro (Token Đầu vào/Đầu ra) | $15.50 |
| **Amazon Transcribe** | Real-time Streaming ($0.024/phút) | $2,400.00 |
| **Amazon Polly** | Ký tự thần kinh ($16.00/1 triệu) | $40.00 |
| **AWS Lambda** | Số lượng yêu cầu và GB-giây | $22.50 |
| **Amazon API Gateway** | Tin nhắn WebSocket và Thời gian kết nối | $18.50 |
| **Amazon DynamoDB** | On-Demand WRU/RRU và Lưu trữ | $12.00 |
| **Amazon Cognito** | 50.000 MAU đầu tiên (Free Tier) | $0.00 |
| **Khác (S3, CloudWatch)** | Lưu trữ, Nhật ký và Chỉ số hệ thống | $15.00 |
| **TỔNG CHI PHÍ ƯỚC TÍNH** | | **~$2,523.50** |

*(Lưu ý: Chi phí dựa trên biểu giá tại vùng Singapore hoặc Bắc Virginia. Transcribe là yếu tố chiếm chi phí chính đối với các ứng dụng giọng nói quy mô lớn.)*

---

### Đánh giá rủi ro

| Rủi ro | Tác động | Chiến lược giảm thiểu |
| :--- | :--- | :--- |
| **Độ trễ (>3 giây)** | Cao | Sử dụng xử lý **Async** cho lưu trữ bộ nhớ và tối ưu hóa vùng triển khai. |
| **Vượt ngân sách** | Trung bình | Triển khai **Rate Limiting** trên API Gateway và thiết lập hạn mức sử dụng cho từng người dùng. |
| **STT sai lệch** | Trung bình | Triển khai **Fallback handling** và cung cấp giao diện sửa văn bản thủ công cho người dùng. |
| **Rò rỉ bảo mật** | Cao | Sử dụng **AWS Secrets Manager**, mã hóa KMS và kiểm tra định kỳ chính sách IAM. |

---

### Kết quả mong đợi
Một cộng sự luyện nói AI chuẩn sản xuất, mang lại hành trình học tập cá nhân hóa và dài hạn. Bằng cách kết hợp **AgentCore Memory** với xử lý giọng nói Real-time, Lexi thiết lập tiêu chuẩn mới cho giáo dục ngôn ngữ trên nền tảng AWS.