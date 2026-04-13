# React Frontend Service

Money Broker Web UI built with React 18, TypeScript, and Vite.

## Features

- User authentication
- Real-time commission calculation
- Payment processing
- Transaction history
- Responsive design
- Modern UI with Tailwind CSS concepts

## Setup

```bash
# Install dependencies
npm install

# Run development server
npm run dev

# Build for production
npm run build
```

## Environment Variables

Create `.env.local`:
```
REACT_APP_API_URL=http://localhost:8080/api
REACT_APP_COMMISSION_PERCENTAGE=2
REACT_APP_COMMISSION_FIXED=50
```

## Project Structure

- `src/components/` - React components
- `src/pages/` - Page components
- `src/services/` - API services (authService, paymentService, walletService)
- `src/types/` - TypeScript interfaces
- `src/styles/` - CSS files

## API Integration

All API calls are made through the services in `src/services/`:
- `authService.ts` - Authentication
- `paymentService.ts` - Payment processing
- `walletService.ts` - Wallet management
