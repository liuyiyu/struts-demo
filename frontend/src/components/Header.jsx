import React from 'react';
import { Link } from 'react-router-dom';

const Header = () => {
  return (
    <>
      <div className="header">
        <div className="container">
          <h1>User Management System</h1>
          <p>Spring Boot + React Application</p>
        </div>
      </div>
      <div className="nav">
        <div className="container">
          <Link to="/">Home</Link>
          <Link to="/users">User List</Link>
          <Link to="/users/new">Add User</Link>
        </div>
      </div>
    </>
  );
};

export default Header;