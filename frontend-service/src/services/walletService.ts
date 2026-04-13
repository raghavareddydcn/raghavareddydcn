// Wallet Service
import api from './authService'

export interface Wallet {
  id: string
  balance: number
  currency: string
  lastUpdated: string
}

export interface WalletTransaction {
  id: string
  type: 'CREDIT' | 'DEBIT'
  amount: number
  description: string
  timestamp: string
  balanceAfter: number
}

export const walletService = {
  async getBalance(): Promise<Wallet> {
    const response = await api.get('/wallet/balance')
    return response.data
  },

  async getTransactions(limit = 20, offset = 0) {
    const response = await api.get(`/wallet/transactions?limit=${limit}&offset=${offset}`)
    return response.data
  },

  async addFunds(amount: number) {
    const response = await api.post('/wallet/add-funds', { amount })
    return response.data
  },

  async withdrawFunds(amount: number) {
    const response = await api.post('/wallet/withdraw', { amount })
    return response.data
  },
}

export default walletService
