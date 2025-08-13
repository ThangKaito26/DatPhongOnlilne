<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebDatPhong.aspx.cs" Inherits="DatPhongOnline.WebDatPhong" %>
<!-- WebDatPhong.aspx: Trang đặt phòng trực tuyến cho khách, gồm phần giới thiệu, danh sách phòng mẫu và form gửi yêu cầu -->

<!DOCTYPE html>
<html lang="vi">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đặt Phòng Khách Sạn Sang Trọng - The Grand Hotel</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #fdfaf6;
        }
        .font-playfair {
            font-family: 'Playfair Display', serif;
        }
        .hero-bg {
            background-image: url('https://images.unsplash.com/photo-1566073771259-6a8506099945?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80');
            background-size: cover;
            background-position: center;
        }
        .btn-primary-hotel {
            background-color: #c09a74;
            color: white;
            transition: background-color 0.3s ease;
        }
        .btn-primary-hotel:hover {
            background-color: #a8805c;
        }
        .text-gold {
            color: #c09a74;
        }
        .border-gold {
            border-color: #c09a74;
        }
        .section-title::after {
            content: '';
            display: block;
            width: 60px;
            height: 3px;
            background-color: #c09a74;
            margin: 8px auto 0;
        }
        input[type="date"]::-webkit-calendar-picker-indicator {
            cursor: pointer;
            opacity: 0.6;
        }
        input[type="date"]::-webkit-calendar-picker-indicator:hover {
            opacity: 1;
        }
    </style>
</head>
<body class="text-gray-700">

    <!-- Header -->
    <header class="bg-white shadow-lg sticky top-0 z-50">
        <div class="container mx-auto px-6 py-4 flex justify-between items-center">
            <a href="#" class="font-playfair text-3xl font-bold text-gray-800">The Grand Hotel</a>
            <nav class="hidden md:flex space-x-6 items-center">
                <a href="#top" class="text-gray-600 hover:text-gold transition-colors scroll-to-top">Trang Chủ</a>
                <a href="#booking-form-section" class="text-gray-600 hover:text-gold transition-colors">Đặt Phòng</a>
                <a href="#rooms" class="text-gray-600 hover:text-gold transition-colors">Phòng Nghỉ</a>
                <a href="#booking-form-section" class="btn-primary-hotel px-6 py-2 rounded-md font-semibold">Đặt Ngay</a>
            </nav>
            <button id="mobileMenuButton" class="md:hidden text-gray-700 focus:outline-none">
                <i class="fas fa-bars text-2xl"></i>
            </button>
        </div>
        <!-- Mobile Menu -->
        <div id="mobileMenu" class="hidden md:hidden bg-white shadow-lg">
            <a href="#top" class="block px-6 py-3 text-gray-600 hover:bg-gray-100 hover:text-gold scroll-to-top">Trang Chủ</a>
            <a href="#booking-form-section" class="block px-6 py-3 text-gray-600 hover:bg-gray-100 hover:text-gold">Đặt Phòng</a>
            <a href="#rooms" class="block px-6 py-3 text-gray-600 hover:bg-gray-100 hover:text-gold">Phòng Nghỉ</a>
            <a href="#amenities" class="block px-6 py-3 text-gray-600 hover:bg-gray-100 hover:text-gold">Tiện Nghi</a>
            <a href="#contact" class="block px-6 py-3 text-gray-600 hover:bg-gray-100 hover:text-gold">Liên Hệ</a>
            <a href="#booking-form-section" class="block px-6 py-3 text-white bg-gold hover:bg-gold-dark font-semibold text-center">Đặt Ngay</a>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="hero-bg h-[calc(100vh-80px)] min-h-[500px] flex items-center justify-center text-white relative">
        <div class="absolute inset-0 bg-black opacity-40"></div>
        <div class="text-center z-10 p-6">
            <h1 class="font-playfair text-5xl md:text-7xl font-bold mb-6">Trải Nghiệm Kỳ Nghỉ Đẳng Cấp</h1>
            <p class="text-xl md:text-2xl mb-10 max-w-2xl mx-auto">Khám phá sự sang trọng và tiện nghi vượt trội tại The Grand Hotel, nơi mọi chi tiết được chăm chút tỉ mỉ.</p>
            <a href="#booking-form-section" class="btn-primary-hotel px-10 py-4 rounded-lg text-lg font-semibold uppercase tracking-wider">
                Đặt Phòng Ngay
            </a>
        </div>
    </section>

    <!-- About Hotel Section -->
    <section class="py-16 md:py-24 bg-white">
        <div class="container mx-auto px-6">
            <h2 class="font-playfair text-4xl font-bold text-center text-gray-800 mb-4 section-title">Về The Grand Hotel</h2>
            <p class="text-center text-gray-600 mb-12 max-w-2xl mx-auto">Khám phá không gian sang trọng và đẳng cấp tại trung tâm thành phố, nơi hội tụ của sự tinh tế và phong cách sống thượng lưu.</p>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-12 items-center">
                <div class="space-y-6">
                    <div class="relative">
                        <img src="https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80" alt="The Grand Hotel Exterior" class="rounded-lg shadow-lg w-full">
                        <img src="https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80" alt="The Grand Hotel Interior" class="rounded-lg shadow-lg w-2/3 absolute -bottom-10 -right-10 border-8 border-white">
                    </div>
                </div>
                
                <div class="space-y-6 md:pl-6">
                    <div>
                        <h3 class="text-2xl font-semibold text-gray-800 mb-4">Di Sản Kiến Trúc</h3>
                        <p class="text-gray-600">Được xây dựng từ năm 1995, The Grand Hotel là biểu tượng của sự sang trọng và đẳng cấp. Với kiến trúc độc đáo kết hợp giữa phong cách cổ điển và hiện đại, khách sạn mang đến không gian nghỉ dưỡng tuyệt vời.</p>
                    </div>
                    
                    <div>
                        <h3 class="text-2xl font-semibold text-gray-800 mb-4">Vị Trí Đắc Địa</h3>
                        <p class="text-gray-600">Tọa lạc tại trung tâm thành phố, The Grand Hotel là điểm đến lý tưởng cho cả khách du lịch và doanh nhân. Từ đây, quý khách có thể dễ dàng tiếp cận các địa điểm mua sắm, giải trí và văn phòng kinh doanh.</p>
                    </div>
                    
                    <div>
                        <h3 class="text-2xl font-semibold text-gray-800 mb-4">Cam Kết Chất Lượng</h3>
                        <p class="text-gray-600">Với đội ngũ nhân viên chuyên nghiệp và tận tâm, chúng tôi cam kết mang đến cho quý khách những trải nghiệm lưu trú đáng nhớ với tiêu chuẩn phục vụ 5 sao quốc tế.</p>
                    </div>

                    <div class="grid grid-cols-3 gap-6 mt-8">
                        <div class="text-center">
                            <div class="text-3xl font-bold text-gold mb-2">150+</div>
                            <p class="text-gray-600 text-sm">Phòng Nghỉ</p>
                        </div>
                        <div class="text-center">
                            <div class="text-3xl font-bold text-gold mb-2">4.8/5</div>
                            <p class="text-gray-600 text-sm">Đánh Giá</p>
                        </div>
                        <div class="text-center">
                            <div class="text-3xl font-bold text-gold mb-2">28+</div>
                            <p class="text-gray-600 text-sm">Năm Kinh Nghiệm</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Booking Form Section -->
    <section id="booking-form-section" class="py-16 md:py-24 bg-white">
        <div class="container mx-auto px-6">
            <h2 class="font-playfair text-4xl font-bold text-center text-gray-800 mb-4 section-title">Đặt Phòng Trực Tuyến</h2>
            <p class="text-center text-gray-600 mb-12 max-w-xl mx-auto">Nhanh chóng và dễ dàng lựa chọn không gian nghỉ dưỡng hoàn hảo cho bạn và người thân.</p>
            
            <form id="form1" runat="server" class="max-w-3xl mx-auto bg-gray-50 p-8 md:p-12 rounded-xl shadow-2xl">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
                    <div>
                        <label for="fullName" class="block text-sm font-medium text-gray-700 mb-1">Họ và Tên</label>
                        <asp:TextBox ID="txtHoTen" runat="server" CssClass="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-gold focus:border-gold transition-shadow"></asp:TextBox>
                    </div>
                    <div>
                        <label for="email" class="block text-sm font-medium text-gray-700 mb-1">Địa chỉ Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-gold focus:border-gold transition-shadow"></asp:TextBox>
                    </div>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
                    <div>
                        <label for="phone" class="block text-sm font-medium text-gray-700 mb-1">Số Điện Thoại</label>
                        <asp:TextBox ID="txtSDT" runat="server" CssClass="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-gold focus:border-gold transition-shadow"></asp:TextBox>
                    </div>
                    <div>
                        <label for="roomType" class="block text-sm font-medium text-gray-700 mb-1">Loại Phòng</label>
                        <asp:DropDownList ID="ddlLoaiPhong" runat="server" CssClass="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-gold focus:border-gold transition-shadow bg-white">
                            <asp:ListItem Text="Chọn loại phòng" Value="" />
                            <asp:ListItem Text="Phòng Standard" Value="LP001" />
                            <asp:ListItem Text="Phòng Deluxe" Value="LP002" />
                            <asp:ListItem Text="Phòng Suite" Value="LP003" />
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
                    <div>
                        <label for="checkInDate" class="block text-sm font-medium text-gray-700 mb-1">Ngày Nhận Phòng</label>
                        <asp:TextBox ID="txtNgayCheckIn" runat="server" TextMode="Date" CssClass="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-gold focus:border-gold transition-shadow"></asp:TextBox>
                    </div>
                    <div>
                        <label for="checkOutDate" class="block text-sm font-medium text-gray-700 mb-1">Ngày Trả Phòng</label>
                        <asp:TextBox ID="txtNgayCheckOut" runat="server" TextMode="Date" CssClass="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-gold focus:border-gold transition-shadow"></asp:TextBox>
                    </div>
                </div>

                <div class="mb-4">
                    <label for="txtCCCD" class="block font-semibold mb-2">CCCD/CMND <span class="text-red-500">*</span></label>
                    <asp:TextBox ID="txtCCCD" runat="server" CssClass="w-full px-4 py-2 border rounded" MaxLength="20" />
                </div>

                <div class="mb-6">
                    <div>
                        <label for="numAdults" class="block text-sm font-medium text-gray-700 mb-1">Số Người</label>
                        <asp:TextBox ID="txtSoNguoi" runat="server" TextMode="Number" CssClass="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-gold focus:border-gold transition-shadow"></asp:TextBox>
                    </div>
                </div>

                <div>
                    <asp:Button ID="btnDatPhong" runat="server" Text="GỬI YÊU CẦU ĐẶT PHÒNG" CssClass="w-full btn-primary-hotel px-8 py-4 rounded-lg text-lg font-semibold uppercase tracking-wider hover:shadow-xl transform hover:-translate-y-0.5 transition-all" OnClick="btnDatPhong_Click" />
                </div>
                
                <asp:Label ID="lblThongBao" runat="server" CssClass="mt-4 text-center block" Visible="false"></asp:Label>
            </form>
        </div>
    </section>

    <!-- Rooms Preview Section -->
    <section id="rooms" class="py-16 md:py-24 bg-fdfaf6">
        <div class="container mx-auto px-6">
            <h2 class="font-playfair text-4xl font-bold text-center text-gray-800 mb-4 section-title">Không Gian Nghỉ Dưỡng</h2>
            <p class="text-center text-gray-600 mb-12 max-w-xl mx-auto">Mỗi phòng nghỉ tại The Grand Hotel là một tác phẩm nghệ thuật, kết hợp hài hòa giữa nét cổ điển và tiện nghi hiện đại.</p>
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
                <!-- Room Card 1 -->
                <div class="bg-white rounded-xl shadow-xl overflow-hidden transform hover:scale-105 transition-transform duration-300">
                    <img src="images/rooms/deluxe/room1.jpg" alt="Phòng Deluxe" class="w-full h-64 object-cover">
                    <div class="p-6">
                        <h3 class="font-playfair text-2xl font-semibold text-gray-800 mb-2">Phòng Deluxe Tinh Tế</h3>
                        <p class="text-gray-600 mb-4 text-sm">Không gian rộng rãi với cửa sổ lớn nhìn ra thành phố, trang bị đầy đủ tiện nghi cao cấp.</p>
                        <p class="text-lg font-semibold text-gold mb-1">Từ 800.000 VNĐ/đêm</p>
                        <div class="flex justify-between items-center mt-3">
                            
                            <a href="#booking-form-section" class="btn-primary-hotel px-4 py-2 rounded-md text-sm font-semibold">Đặt ngay</a>
                        </div>
                    </div>
                </div>
                <!-- Room Card 2 -->
                <div class="bg-white rounded-xl shadow-xl overflow-hidden transform hover:scale-105 transition-transform duration-300">
                    <img src="images/rooms/suite/room1.jpg" alt="Phòng Suite" class="w-full h-64 object-cover">
                    <div class="p-6">
                        <h3 class="font-playfair text-2xl font-semibold text-gray-800 mb-2">Phòng Suite Hạng Sang</h3>
                        <p class="text-gray-600 mb-4 text-sm">Trải nghiệm sự xa hoa tột đỉnh với phòng khách riêng, bồn tắm jacuzzi và dịch vụ quản gia.</p>
                        <p class="text-lg font-semibold text-gold mb-1">Từ 1.200.000 VNĐ/đêm</p>
                        <div class="flex justify-between items-center mt-3">
                            
                            <a href="#booking-form-section" class="btn-primary-hotel px-4 py-2 rounded-md text-sm font-semibold">Đặt ngay</a>
                        </div>
                    </div>
                </div>
                <!-- Room Card 3 -->
                <div class="bg-white rounded-xl shadow-xl overflow-hidden transform hover:scale-105 transition-transform duration-300">
                    <img src="images/rooms/standard/room1.jpg" alt="Phòng Standard" class="w-full h-64 object-cover">
                    <div class="p-6">
                        <h3 class="font-playfair text-2xl font-semibold text-gray-800 mb-2">Phòng Standard Kết Nối</h3>
                        <p class="text-gray-600 mb-4 text-sm">Không gian lý tưởng cho gia đình với hai phòng ngủ liền kề, phòng tắm riêng và khu vực sinh hoạt chung.</p>
                        <p class="text-lg font-semibold text-gold mb-1">Từ 500.000 VNĐ/đêm</p>
                        <div class="flex justify-between items-center mt-3">
                            <a href="#booking-form-section" class="btn-primary-hotel px-4 py-2 rounded-md text-sm font-semibold">Đặt ngay</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="bg-gray-800 text-gray-300 py-16">
        <div class="container mx-auto px-6">
            <div class="grid grid-cols-1 md:grid-cols-3 gap-12">
                <div>
                    <h4 class="font-playfair text-2xl font-semibold text-white mb-4">The Grand Hotel</h4>
                    <p class="text-sm mb-4">Nơi sự sang trọng gặp gỡ sự thoải mái, mang đến cho bạn những trải nghiệm nghỉ dưỡng không thể nào quên.</p>
                    <div class="flex space-x-4">
                        <a href="#" class="text-gray-400 hover:text-white transition-colors"><i class="fab fa-facebook-f text-xl"></i></a>
                        <a href="#" class="text-gray-400 hover:text-white transition-colors"><i class="fab fa-instagram text-xl"></i></a>
                        <a href="#" class="text-gray-400 hover:text-white transition-colors"><i class="fab fa-youtube text-xl"></i></a>
                    </div>
                </div>
                <div>
                    <h5 class="text-lg font-semibold text-white mb-4">Liên Kết Nhanh</h5>
                    <ul class="space-y-2">
                        <li><a href="#" class="hover:text-gold transition-colors text-sm">Về Chúng Tôi</a></li>
                        <li><a href="#rooms" class="hover:text-gold transition-colors text-sm">Các Loại Phòng</a></li>
                        <li><a href="#" class="hover:text-gold transition-colors text-sm">Thư Viện Ảnh</a></li>
                        <li><a href="#" class="hover:text-gold transition-colors text-sm">Chính Sách</a></li>
                        <li><a href="#" class="hover:text-gold transition-colors text-sm">Liên Hệ</a></li>
                    </ul>
                </div>
                <div>
                    <h5 class="text-lg font-semibold text-white mb-4">Thông Tin Liên Hệ</h5>
                    <ul class="space-y-3 text-sm">
                        <li class="flex items-start">
                            <i class="fas fa-map-marker-alt mt-1 mr-3 text-gold"></i>
                            <span>123 Đường ABC, Quận XYZ, Thành phố HCM</span>
                        </li>
                        <li class="flex items-center">
                            <i class="fas fa-phone-alt mr-3 text-gold"></i>
                            <span>(+84) 28 3812 3456</span>
                        </li>
                        <li class="flex items-center">
                            <i class="fas fa-envelope mr-3 text-gold"></i>
                            <span>contact@thegrandhotel.com.vn</span>
                        </li>
                    </ul>
                </div>
            </div>
            <div class="mt-12 border-t border-gray-700 pt-8 text-center text-sm">
                <p>&copy; 2023 The Grand Hotel. </p>
            </div>
        </div>
    </footer>

    <script>
        // Mobile menu toggle
        const mobileMenuButton = document.getElementById('mobileMenuButton');
        const mobileMenu = document.getElementById('mobileMenu');
        if (mobileMenuButton && mobileMenu) {
            mobileMenuButton.addEventListener('click', () => {
                mobileMenu.classList.toggle('hidden');
            });
        }

        // Scroll to top functionality
        document.querySelectorAll('.scroll-to-top').forEach(link => {
            link.addEventListener('click', function(e) {
                e.preventDefault();
                window.scrollTo({
                    top: 0,
                    behavior: 'smooth'
                });
                // Close mobile menu if open
                if (mobileMenu && !mobileMenu.classList.contains('hidden')) {
                    mobileMenu.classList.add('hidden');
                }
            });
        });

        // Smooth scroll for anchor links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const targetId = this.getAttribute('href');
                const targetElement = document.querySelector(targetId);
                if (targetElement) {
                    targetElement.scrollIntoView({
                        behavior: 'smooth'
                    });
                    // Close mobile menu if open after clicking a link
                    if (!mobileMenu.classList.contains('hidden')) {
                        mobileMenu.classList.add('hidden');
                    }
                }
            });
        });

        // Set min date for check-in and check-out
        const today = new Date().toISOString().split('T')[0];
        const checkInDateInput = document.getElementById('<%= txtNgayCheckIn.ClientID %>');
        const checkOutDateInput = document.getElementById('<%= txtNgayCheckOut.ClientID %>');

        if (checkInDateInput) {
            checkInDateInput.setAttribute('min', today);
            checkInDateInput.addEventListener('change', function() {
                if (checkOutDateInput) {
                    checkOutDateInput.setAttribute('min', this.value);
                    if (checkOutDateInput.value && checkOutDateInput.value < this.value) {
                        checkOutDateInput.value = this.value;
                    }
                }
            });
        }
        if (checkOutDateInput && checkInDateInput) {
             checkOutDateInput.setAttribute('min', checkInDateInput.value || today);
        }
    </script>

</body>
</html>
