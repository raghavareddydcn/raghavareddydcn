package com.moneybroker.service;

import com.moneybroker.dto.ProcessPaymentRequest;
import com.moneybroker.entity.Transaction;
import com.moneybroker.entity.User;
import com.moneybroker.repository.TransactionRepository;
import com.moneybroker.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
@Transactional
public class PaymentService {
    private final TransactionRepository transactionRepository;
    private final UserRepository userRepository;
    private final CommissionService commissionService;

    public Transaction processPayment(ProcessPaymentRequest request) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        User user = userRepository.findByEmail(auth.getName())
                .orElseThrow(() -> new RuntimeException("User not found"));

        // Calculate commission
        var commissionResult = commissionService.calculateCommission(request.getAmount());

        // Create transaction
        Transaction transaction = new Transaction();
        transaction.setUser(user);
        transaction.setAmount(request.getAmount());
        transaction.setCommission(commissionResult.getTotalCommission());
        transaction.setTotalAmount(commissionResult.getTotalAmount());
        transaction.setCardLast4(request.getCardNumber().substring(request.getCardNumber().length() - 4));
        transaction.setCardHolder(request.getCardHolder());
        transaction.setDescription(request.getDescription());
        transaction.setRecipientEmail(request.getRecipientEmail());
        transaction.setStatus(Transaction.TransactionStatus.COMPLETED);

        // Deduct from user balance (in real scenario, would integrate with payment gateway)
        user.setBalance(user.getBalance() - commissionResult.getTotalAmount());
        userRepository.save(user);

        return transactionRepository.save(transaction);
    }

    public Page<Transaction> getTransactionHistory(int page, int size) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        User user = userRepository.findByEmail(auth.getName())
                .orElseThrow(() -> new RuntimeException("User not found"));

        Pageable pageable = PageRequest.of(page, size);
        return transactionRepository.findByUserOrderByTimestampDesc(user, pageable);
    }

    public Transaction getTransaction(Long id) {
        return transactionRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Transaction not found"));
    }
}
