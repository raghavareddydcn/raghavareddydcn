package com.moneybroker.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ProcessPaymentRequest {
    private Double amount;
    private String cardNumber;
    private String cardHolder;
    private String expiryDate;
    private String cvv;
    private String description;
    private String recipientEmail;
}
