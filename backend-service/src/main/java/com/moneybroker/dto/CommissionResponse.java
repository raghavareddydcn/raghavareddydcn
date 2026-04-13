package com.moneybroker.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class CommissionResponse {
    private Double amount;
    private Double commissionPercentage;
    private Double commissionFixed;
    private Double totalCommission;
    private Double totalAmount;
    private Double netAmount;
}
