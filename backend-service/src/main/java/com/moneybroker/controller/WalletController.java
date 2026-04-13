package com.moneybroker.controller;

import com.moneybroker.dto.ApiResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/wallet")
@RequiredArgsConstructor
@CrossOrigin(origins = {"http://localhost:3000", "http://localhost:3001"})
public class WalletController {

    @GetMapping("/balance")
    public ResponseEntity<ApiResponse<Map<String, Object>>> getBalance() {
        try {
            Authentication auth = SecurityContextHolder.getContext().getAuthentication();
            
            Map<String, Object> data = new HashMap<>();
            data.put("balance", 10000.0); // Mock balance
            data.put("currency", "INR");
            data.put("lastUpdated", java.time.LocalDateTime.now());
            
            return ResponseEntity.ok(ApiResponse.success(data, "Balance retrieved successfully"));
        } catch (Exception e) {
            return ResponseEntity.ok(ApiResponse.error(e.getMessage()));
        }
    }

    @GetMapping("/transactions")
    public ResponseEntity<ApiResponse<Map<String, Object>>> getTransactions() {
        try {
            Map<String, Object> data = new HashMap<>();
            data.put("transactions", new Object[]{});
            data.put("total", 0);
            
            return ResponseEntity.ok(ApiResponse.success(data, "Transactions retrieved successfully"));
        } catch (Exception e) {
            return ResponseEntity.ok(ApiResponse.error(e.getMessage()));
        }
    }
}
