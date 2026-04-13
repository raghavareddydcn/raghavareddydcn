import React from 'react'
import { BrowserRouter as Router, Routes, Route, Navigate } from 'react-router-dom'
import { authService } from './services/authService'
import '../styles/App.css'

// Pages
const Dashboard = () => <div className="page"><h1>Dashboard</h1><p>Welcome to Money Broker Platform</p></div>
const PaymentPage = () => <div className="page"><h1>Make Payment</h1></div>
const TransactionsPage = () => <div className="page"><h1>Transaction History</h1></div>
const LoginPage = () => <div className="page"><h1>Login</h1></div>

function App() {
  const isAuthenticated = authService.isAuthenticated()

  return (
    <Router>
      <div className="app">
        <nav className="navbar">
          <div className="nav-brand">💰 Money Broker</div>
          <div className="nav-links">
            {isAuthenticated && (
              <>
                <a href="/">Dashboard</a>
                <a href="/payment">Payment</a>
                <a href="/transactions">Transactions</a>
                <button onClick={() => { authService.logout(); window.location.href = '/login' }} className="logout-btn">
                  Logout
                </button>
              </>
            )}
          </div>
        </nav>

        <main className="main-content">
          <Routes>
            <Route path="/login" element={isAuthenticated ? <Navigate to="/" /> : <LoginPage />} />
            <Route path="/" element={isAuthenticated ? <Dashboard /> : <Navigate to="/login" />} />
            <Route path="/payment" element={isAuthenticated ? <PaymentPage /> : <Navigate to="/login" />} />
            <Route path="/transactions" element={isAuthenticated ? <TransactionsPage /> : <Navigate to="/login" />} />
          </Routes>
        </main>

        <footer className="footer">
          <p>&copy; 2026 Money Broker Platform. All rights reserved.</p>
        </footer>
      </div>
    </Router>
  )
}

export default App
