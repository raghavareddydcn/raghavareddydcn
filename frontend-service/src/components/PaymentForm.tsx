import React, { useState, useEffect } from 'react'
import { paymentService, CommissionResponse } from '../services/paymentService'
import '../styles/payment.css'

interface PaymentFormProps {
  onSuccess?: () => void
}

export const PaymentForm: React.FC<PaymentFormProps> = ({ onSuccess }) => {
  const [amount, setAmount] = useState('')
  const [commission, setCommission] = useState<CommissionResponse | null>(null)
  const [cardNumber, setCardNumber] = useState('')
  const [cardHolder, setCardHolder] = useState('')
  const [expiryDate, setExpiryDate] = useState('')
  const [cvv, setCvv] = useState('')
  const [isLoading, setIsLoading] = useState(false)
  const [error, setError] = useState('')
  const [success, setSuccess] = useState('')

  // Calculate commission on amount change
  useEffect(() => {
    if (amount && parseFloat(amount) > 0) {
      const calculateCommission = async () => {
        try {
          const result = await paymentService.calculateCommission(parseFloat(amount))
          setCommission(result)
        } catch (err) {
          console.error('Failed to calculate commission', err)
        }
      }
      calculateCommission()
    } else {
      setCommission(null)
    }
  }, [amount])

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError('')
    setSuccess('')
    setIsLoading(true)

    try {
      await paymentService.processPayment({
        amount: parseFloat(amount),
        cardNumber,
        cardHolder,
        expiryDate,
        cvv,
      })
      setSuccess('Payment processed successfully!')
      setAmount('')
      setCardNumber('')
      setCardHolder('')
      setExpiryDate('')
      setCvv('')
      onSuccess?.()
    } catch (err: any) {
      setError(err.response?.data?.message || 'Payment failed')
    } finally {
      setIsLoading(false)
    }
  }

  return (
    <div className="payment-container">
      <h2>Process Payment</h2>

      {error && <div className="alert alert-error">{error}</div>}
      {success && <div className="alert alert-success">{success}</div>}

      <form className="payment-form" onSubmit={handleSubmit}>
        {/* Amount Section */}
        <fieldset>
          <legend>Payment Amount</legend>
          <div className="form-group">
            <label htmlFor="amount">Amount (₹)</label>
            <input
              id="amount"
              type="number"
              value={amount}
              onChange={(e) => setAmount(e.target.value)}
              placeholder="Enter amount"
              required
              min="0"
              step="0.01"
              disabled={isLoading}
            />
          </div>
        </fieldset>

        {/* Commission Preview */}
        {commission && (
          <div className="commission-preview">
            <h3>Commission Breakdown</h3>
            <div className="commission-details">
              <p>
                <span>Base Amount:</span>
                <strong>₹{commission.amount.toFixed(2)}</strong>
              </p>
              <p>
                <span>Commission ({commission.commissionPercentage}% + ₹{commission.commissionFixed}):</span>
                <strong className="highlight">₹{commission.totalCommission.toFixed(2)}</strong>
              </p>
              <p className="total">
                <span>Total to Pay:</span>
                <strong>₹{commission.totalAmount?.toFixed(2) || (commission.amount + commission.totalCommission).toFixed(2)}</strong>
              </p>
            </div>
          </div>
        )}

        {/* Card Details Section */}
        <fieldset>
          <legend>Card Details</legend>
          
          <div className="form-group">
            <label htmlFor="cardNumber">Card Number</label>
            <input
              id="cardNumber"
              type="text"
              value={cardNumber}
              onChange={(e) => setCardNumber(e.target.value.replace(/\s/g, '').slice(0, 16))}
              placeholder="1234 5678 9012 3456"
              required
              maxLength={16}
              disabled={isLoading}
            />
          </div>

          <div className="form-group">
            <label htmlFor="cardHolder">Card Holder Name</label>
            <input
              id="cardHolder"
              type="text"
              value={cardHolder}
              onChange={(e) => setCardHolder(e.target.value)}
              placeholder="John Doe"
              required
              disabled={isLoading}
            />
          </div>

          <div className="form-row">
            <div className="form-group">
              <label htmlFor="expiryDate">Expiry Date</label>
              <input
                id="expiryDate"
                type="text"
                value={expiryDate}
                onChange={(e) => setExpiryDate(e.target.value)}
                placeholder="MM/YY"
                required
                maxLength={5}
                disabled={isLoading}
              />
            </div>

            <div className="form-group">
              <label htmlFor="cvv">CVV</label>
              <input
                id="cvv"
                type="password"
                value={cvv}
                onChange={(e) => setCvv(e.target.value)}
                placeholder="123"
                required
                maxLength={4}
                disabled={isLoading}
              />
            </div>
          </div>
        </fieldset>

        <button type="submit" className="btn-primary" disabled={isLoading || !amount}>
          {isLoading ? 'Processing...' : 'Process Payment'}
        </button>
      </form>
    </div>
  )
}
