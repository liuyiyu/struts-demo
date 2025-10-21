import React from 'react';
import { BrowserRouter as Router, Routes, Route } from 'react-router-dom';
import Header from './components/Header';
import Footer from './components/Footer';
import UserList from './components/UserList';
import UserForm from './components/UserForm';

// Home component (converted from index.jsp)
const Home = () => {
  return (
    <div className="container">
      <h2>Welcome to User Management System</h2>

      <p>This is a modern React application demonstrating:</p>
      <ul>
        <li><strong>Spring Boot Framework</strong> - REST API backend</li>
        <li><strong>React Components</strong> - Modern frontend with hooks</li>
        <li><strong>RESTful Services</strong> - JSON-based API communication</li>
        <li><strong>In-Memory H2 Database</strong> - Data persistence with JPA</li>
      </ul>

      <div style={{ margin: '30px 0' }}>
        <h3>Features</h3>
        <ul>
          <li>User management (Create, Read, Update, Delete)</li>
          <li>Form validation (client and server-side)</li>
          <li>REST API integration with Spring Boot</li>
          <li>Responsive web design</li>
          <li>Modern React patterns with hooks</li>
        </ul>
      </div>

      <div style={{ margin: '30px 0' }}>
        <h3>Quick Start</h3>
        <p>Click on "User List" to view all users or "Add User" to create a new user.</p>
        <a href="/users" className="btn">View Users</a>
        <a href="/users/new" className="btn" style={{ marginLeft: '10px' }}>Add New User</a>
      </div>

      <div style={{ 
        margin: '30px 0', 
        padding: '15px', 
        backgroundColor: '#e7f3ff', 
        borderLeft: '4px solid #2196F3' 
      }}>
        <h4>Technology Stack</h4>
        <p>
          This application was successfully migrated from <strong>Struts + JSP</strong> to{' '}
          <strong>Spring Boot + React</strong>. The backend provides REST APIs while the frontend 
          uses modern React patterns for a seamless user experience.
        </p>
      </div>
    </div>
  );
};

const App = () => {
  return (
    <Router>
      <div className="App">
        <Header />
        <main>
          <Routes>
            <Route path="/" element={<Home />} />
            <Route path="/users" element={<UserList />} />
            <Route path="/users/new" element={<UserForm />} />
            <Route path="/users/edit/:id" element={<UserForm />} />
          </Routes>
        </main>
        <Footer />
      </div>
    </Router>
  );
};

export default App;