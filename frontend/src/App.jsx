import { useState } from 'react'
//mport reactLogo from './assets/react.svg'
//import viteLogo from '/vite.svg'
import {BrowserRouter, Routes, Route} from 'react-router-dom'
import './App.css'
import HomePage from './pages/HomePage/HomePage'
import { LoginPage } from './pages/LoginPage/LoginPage'

function App() {

  return (
    <BrowserRouter>
      <Routes>
        <Route path='/' element={<HomePage/>}></Route>
        <Route path='/iniciar-sesion' element={<LoginPage/>}></Route>
      </Routes>
    </BrowserRouter>
  )
}

export default App
