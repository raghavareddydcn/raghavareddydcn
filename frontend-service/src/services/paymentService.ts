// Payment Service
import api from './authService'

export interface ProcessPaymentRequest {
  amount: number
  cardNumber: string
  cardHolder: string
  expiryDate: string
  cvv: string
}

export interface Transaction {
  id: string
  amount: number
  commission: number
  totalAmount: number
  status: 'PENDING' | 'COMPLETED' | 'FAILED'
  timestamp: string
  cardLast4: string
}

export interface CommissionResponse {
  amount: number
  commissionPercentage: number
  commissionFixed: number
  totalCommission: number
  netAmount: number
}

export const paymentService = {
  async processPayment(payment: ProcessPaymentRequest) {
    const response = await api.post('/payments/process', payment)
    return response.data
  },

  async getTransactionHistory(limit = 10, offset = 0) {
    const response = await api.get(`/payments/history?limit=${limit}&offset=${offset}`)
    return response.data
  },

  async calculateCommission(amount: number): Promise<CommissionResponse> {
    const response = await api.post('/payments/calculate-commission', { amount })
    return response.data
  },

  async getTransaction(id: string): Promise<Transaction> {
    const response = await api.get(`/payments/${id}`)
    return response.data
  },
}

export default paymentService
