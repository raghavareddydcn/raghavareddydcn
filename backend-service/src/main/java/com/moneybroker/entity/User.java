package com.moneybroker.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

@Entity
@Table(name = "users")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class User {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(unique = true, nullable = false)
    private String email;

    @Column(nullable = false)
    private String password;

    @Column(nullable = false)
    private String name;

    private String phone;

    private String address;

    @Column(columnDefinition = "DECIMAL(18,2) DEFAULT 0.00")
    private Double balance = 0.0;

    @Column(nullable = false)
    private LocalDateTime registeredAt = LocalDateTime.now();

    private LocalDateTime lastLogin;

    @Column(columnDefinition = "boolean DEFAULT true")
    private Boolean active = true;
}
