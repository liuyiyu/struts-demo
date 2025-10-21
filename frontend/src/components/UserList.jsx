import React, { useState, useEffect } from 'react';
import { Link } from 'react-router-dom';
import { userService } from '../services/userService';

const UserList = () => {
  const [users, setUsers] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [message, setMessage] = useState('');

  useEffect(() => {
    fetchUsers();
  }, []);

  const fetchUsers = async () => {
    try {
      setLoading(true);
      const data = await userService.getAllUsers();
      setUsers(data);
      setError(null);
    } catch (err) {
      setError('Failed to fetch users. Please try again.');
      console.error('Error fetching users:', err);
    } finally {
      setLoading(false);
    }
  };

  const handleDelete = async (userId, userName) => {
    if (window.confirm(`Are you sure you want to delete user ${userName}?`)) {
      try {
        await userService.deleteUser(userId);
        setMessage(`User ${userName} deleted successfully.`);
        // Refresh the user list
        fetchUsers();
        // Clear message after 3 seconds
        setTimeout(() => setMessage(''), 3000);
      } catch (err) {
        setError('Failed to delete user. Please try again.');
        console.error('Error deleting user:', err);
      }
    }
  };

  if (loading) {
    return (
      <div className="container">
        <h2>User Management</h2>
        <p>Loading users...</p>
      </div>
    );
  }

  return (
    <div className="container">
      <h2>User Management</h2>

      {message && (
        <div className="message">{message}</div>
      )}

      {error && (
        <div className="error">{error}</div>
      )}

      <div style={{ marginBottom: '20px' }}>
        <Link to="/users/new" className="btn">Add New User</Link>
      </div>

      {users.length > 0 ? (
        <table className="table">
          <thead>
            <tr>
              <th>ID</th>
              <th>First Name</th>
              <th>Last Name</th>
              <th>Email</th>
              <th>Phone</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            {users.map(user => (
              <tr key={user.id}>
                <td>{user.id}</td>
                <td>{user.firstName}</td>
                <td>{user.lastName}</td>
                <td>{user.email}</td>
                <td>{user.phone || 'N/A'}</td>
                <td>
                  <Link 
                    to={`/users/edit/${user.id}`} 
                    className="btn"
                    style={{ marginRight: '10px' }}
                  >
                    Edit
                  </Link>
                  <button 
                    onClick={() => handleDelete(user.id, `${user.firstName} ${user.lastName}`)}
                    className="btn btn-danger"
                  >
                    Delete
                  </button>
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      ) : (
        <div style={{ padding: '20px', textAlign: 'center', color: '#666' }}>
          <p>No users found. <Link to="/users/new">Add the first user</Link>.</p>
        </div>
      )}
    </div>
  );
};

export default UserList;