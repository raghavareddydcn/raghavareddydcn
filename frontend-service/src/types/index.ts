// Types for Money Broker App

export interface UserProfile {
  id: string
  email: string
  name: string
  avatar?: string
  createdAt: string
}

export interface PaymentFormData {
  amount: number
  description: string
  recipientEmail: string
}

export interface CommissionSettings {
  percentageRate: number
  fixedAmount: number
  minAmount: number
  maxAmount: number
}

export interface ApiError {
  message: string
  code: string
  status: number
}
