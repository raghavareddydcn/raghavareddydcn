package com.moneybroker.controller;

import com.moneybroker.dto.ApiResponse;
import com.moneybroker.dto.CommissionResponse;
import com.moneybroker.dto.ProcessPaymentRequest;
import com.moneybroker.entity.Transaction;
import com.moneybroker.service.CommissionService;
import com.moneybroker.service.PaymentService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/payments")
@RequiredArgsConstructor
@CrossOrigin(origins = {"http://localhost:3000", "http://localhost:3001"})
public class PaymentController {

    private final PaymentService paymentService;
    private final CommissionService commissionService;

    @PostMapping("/process")
    public ResponseEntity<ApiResponse<Map<String, Object>>> processPayment(@RequestBody ProcessPaymentRequest request) {
        try {
            Transaction transaction = paymentService.processPayment(request);
            
            Map<String, Object> responseData = new HashMap<>();
            responseData.put("id", transaction.getId());
            responseData.put("amount", transaction.getAmount());
            responseData.put("commission", transaction.getCommission());
            responseData.put("totalAmount", transaction.getTotalAmount());
            responseData.put("status", transaction.getStatus());
            responseData.put("timestamp", transaction.getTimestamp());
            responseData.put("cardLast4", transaction.getCardLast4());

            return ResponseEntity.status(HttpStatus.CREATED)
                    .body(ApiResponse.success(responseData, "Payment processed successfully"));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                    .body(ApiResponse.error(e.getMessage()));
        }
    }

    @GetMapping("/history")
    public ResponseEntity<ApiResponse<Page<Transaction>>> getTransactionHistory(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {
        try {
            Page<Transaction> transactions = paymentService.getTransactionHistory(page, size);
            return ResponseEntity.ok(ApiResponse.success(transactions, "Transactions retrieved successfully"));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                    .body(ApiResponse.error(e.getMessage()));
        }
    }

    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<Transaction>> getTransaction(@PathVariable Long id) {
        try {
            Transaction transaction = paymentService.getTransaction(id);
            return ResponseEntity.ok(ApiResponse.success(transaction, "Transaction retrieved successfully"));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(ApiResponse.error(e.getMessage()));
        }
    }

    @PostMapping("/calculate-commission")
    public ResponseEntity<ApiResponse<CommissionResponse>> calculateCommission(
            @RequestBody Map<String, Double> request) {
        try {
            Double amount = request.get("amount");
            if (amount == null) {
                return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                        .body(ApiResponse.error("Amount is required"));
            }

            CommissionResponse commission = commissionService.calculateCommission(amount);
            return ResponseEntity.ok(ApiResponse.success(commission, "Commission calculated successfully"));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                    .body(ApiResponse.error(e.getMessage()));
        }
    }
}
