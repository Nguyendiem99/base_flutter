# Base Flutter Project (Clean Architecture, Multi-Environment)

## Cấu trúc tổng thể dự án theo Clean Architecture

```
lib/
├── app.dart                 # Entry point khởi tạo app
├── config.dart              # Base config, đa môi trường, dùng dotenv
├── main_dev.dart            # Khởi tạo app cho môi trường DEV
├── main_uat.dart            # Khởi tạo app cho môi trường UAT
├── main_prod.dart           # Khởi tạo app cho môi trường PROD
│
├── core/                    # Tầng nền tảng: base class, tiện ích chung, DI, constants
│   ├── base/                # BaseViewModel, BaseRepository, BaseService...
│   ├── network/             # Quản lý API, http client, interceptor...
│   ├── services/            # Service dùng chung (navigation, dialog, storage...)
│   ├── utils/               # Tiện ích chung: extensions, convert, validator...
│   ├── constants/           # Định nghĩa hằng số toàn app: routes, asset, keys...
│   └── di/                  # Dependency injection setup
│
├── data/                    # Tầng data: làm việc với API, local storage, mapping
│   ├── remote/              # Làm việc với API
│   │   ├── api/             # Định nghĩa endpoint, api-client
│   │   └── response/        # DTO, response model trả về từ server
│   ├── local/               # Lưu trữ cục bộ: SharedPref, SQflite, file...
│   ├── repository/          # Implement repository pattern từ domain
│   ├── datasource/         # Định nghĩa datasource abstract (remote/local)
│   └── mapper/             # Chuyển đổi (mapping) giữa response <-> entity
│
├── domain/                  # Tầng business logic thuần, độc lập infrastructure
│   ├── entity/              # Entity nghiệp vụ thuần, không phụ thuộc tầng dưới
│   └── repository/          # Định nghĩa interface repository
│
├── presentation/            # Tầng UI, ViewModel, Route, Widget, Provider
│   ├── viewmodels/          # Logic & state tương ứng mỗi màn hình/module
│   ├── views/               # Giao diện UI, phân chia theo module
│   │   ├── home/            # Ví dụ: mỗi màn hình = 1 folder
│   │   └── common/          # Widget dùng chung cho toàn app
│   ├── routes/              # Định nghĩa điều hướng (route name, generator...)
│   ├── widgets/             # Widget phụ trợ dùng ở nhiều views
│   ├── providers/        # Provider/MobX, state management
│   └── di/                  # Dependency injection cho presentation
│
└── generated/               # File auto-generated (by tool/build_runner...)
```

## Nguyên tắc và vai trò từng tầng

### **Core Layer**
- **Vai trò**: Tầng nền tảng, chứa các thành phần dùng chung toàn app
- **Chứa**: Base class, utilities, constants, DI setup, network configuration
- **Nguyên tắc**: Không phụ thuộc vào bất kỳ tầng nào khác

### **Domain Layer** 
- **Vai trò**: Tầng business logic thuần, độc lập hoàn toàn với infrastructure
- **Chứa**: Entity, Repository interface, UseCase (nếu có)
- **Nguyên tắc**: Không biết gì về data source, UI, framework cụ thể

### **Data Layer**
- **Vai trò**: Tầng truy cập dữ liệu, mapping, implement repository
- **Chứa**: API client, local storage, repository implementation, mapper
- **Nguyên tắc**: Implement interface từ domain, xử lý mapping DTO ↔ Entity

### **Presentation Layer**
- **Vai trò**: Tầng giao diện người dùng, quản lý state UI
- **Chứa**: ViewModel, View, Widget, Route, Provider
- **Nguyên tắc**: Chỉ giao tiếp với domain layer, không biết về data layer

## Luồng dữ liệu (Data Flow)

```
UI (View) → ViewModel → UseCase → Repository → DataSource → API/Local
                ↓
            Domain Entity ← Repository ← DataSource ← API Response
```

## Hướng dẫn phát triển

### **Thêm tính năng mới:**
1. **Domain**: Tạo Entity, Repository interface
2. **Data**: Implement Repository, tạo API client, mapper
3. **Presentation**: Tạo ViewModel, View, route
4. **Core**: Thêm base class, utility nếu cần

### **Dependency Rule:**
- **Core** ← **Domain** ← **Data** ← **Presentation**
- Tầng trong không phụ thuộc tầng ngoài
- Chỉ có thể gọi vào tầng trong, không được gọi ra ngoài

### **Testing Strategy:**
- **Unit Test**: Domain layer (Entity, UseCase)
- **Integration Test**: Data layer (Repository, API)
- **Widget Test**: Presentation layer (View, ViewModel)

## Cấu hình đa môi trường

### **Quy trình cấu hình:**
- Dùng package [flutter_dotenv](https://pub.dev/packages/flutter_dotenv) để quản lý biến môi trường động cho từng flavor
- Tất cả config đặc thù môi trường (API_URL, SECRET, APP_NAME,...) đặt trong file .env tương ứng
- Tự động lấy qua getter ở BaseConfig

### **Files cấu hình:**
- `.env.dev`, `.env.uat`, `.env.prod`: Các file biến môi trường
- `main_dev.dart`, `main_uat.dart`, `main_prod.dart`: File khởi tạo app tương ứng
- `config.dart`: Base config với getter lấy từ env

### **Ghi chú:**
- Chạy đúng config theo flavor bằng cách gọi đúng file main và tạo/chỉ định .env tương ứng
- Luôn load dotenv trước khi sử dụng bất kỳ property nào lấy từ env trong config

---
_Tài liệu này cập nhật liên tục theo chuẩn Clean Architecture. Thành viên mới chỉ cần đọc cấu trúc và nguyên tắc là có thể phát triển module mới đúng chuẩn._