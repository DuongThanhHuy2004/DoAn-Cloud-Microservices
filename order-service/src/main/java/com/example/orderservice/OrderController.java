package com.example.orderservice;

import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Arrays;
import java.util.List;

@RestController
@RequestMapping("/api/orders")
@CrossOrigin(origins = "*") // Mở khóa CORS cho Frontend gọi
public class OrderController {

    @GetMapping
    public List<String> getOrders() {
        return Arrays.asList(
                "Mã ĐH: ORD-001 | Sản phẩm: Laptop Dell XPS | Trạng thái: Đang giao",
                "Mã ĐH: ORD-002 | Sản phẩm: Bàn phím cơ Keychron | Trạng thái: Đã thanh toán"
        );
    }
}