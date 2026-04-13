package com.moneybroker.service;

import com.moneybroker.dto.CommissionResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class CommissionService {

    @Value("${commission.percentage:2.0}")
    private Double commissionPercentage;

    @Value("${commission.fixed:50}")
    private Double commissionFixed;

    @Value("${commission.min:50}")
    private Double commissionMin;

    @Value("${commission.max:5000}")
    private Double commissionMax;

    public CommissionResponse calculateCommission(Double amount) {
        // Calculate percentage-based commission
        Double percentageCommission = (amount * commissionPercentage) / 100;

        // Total commission is percentage + fixed
        Double totalCommission = percentageCommission + commissionFixed;

        // Apply min and max limits
        if (totalCommission < commissionMin) {
            totalCommission = commissionMin;
        }
        if (totalCommission > commissionMax) {
            totalCommission = commissionMax;
        }

        Double totalAmount = amount + totalCommission;

        return new CommissionResponse(
                amount,
                commissionPercentage,
                commissionFixed,
                totalCommission,
                totalAmount,
                amount // net amount is the same as amount before commission
        );
    }
}
