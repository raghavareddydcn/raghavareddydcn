package com.moneybroker.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

@Entity
@Table(name = "transactions")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Transaction {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @Column(nullable = false, columnDefinition = "DECIMAL(18,2)")
    private Double amount;

    @Column(nullable = false, columnDefinition = "DECIMAL(18,2)")
    private Double commission;

    @Column(columnDefinition = "DECIMAL(18,2)")
    private Double totalAmount;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private TransactionStatus status = TransactionStatus.PENDING;

    @Column(length = 4)
    private String cardLast4;

    private String cardHolder;

    private String description;

    @Column(nullable = false)
    private LocalDateTime timestamp = LocalDateTime.now();

    @Column(name = "recipient_email")
    private String recipientEmail;

    public enum TransactionStatus {
        PENDING, COMPLETED, FAILED, CANCELLED
    }
}
