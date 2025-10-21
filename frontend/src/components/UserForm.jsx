import React, { useState, useEffect } from 'react';
import { useNavigate, useParams } from 'react-router-dom';
import { userService } from '../services/userService';

const UserForm = () => {
  const navigate = useNavigate();
  const { id } = useParams();
  const isEdit = Boolean(id);

  const [user, setUser] = useState({
    firstName: '',
    lastName: '',
    email: '',
    phone: ''
  });

  const [errors, setErrors] = useState({});
  const [loading, setLoading] = useState(false);
  const [message, setMessage] = useState('');

  useEffect(() => {
    if (isEdit) {
      fetchUser();
    }
  }, [id, isEdit]);

  const fetchUser = async () => {
    try {
      setLoading(true);
      const userData = await userService.getUserById(id);
      setUser(userData);
    } catch (err) {
      setErrors({ general: 'Failed to load user data.' });
      console.error('Error fetching user:', err);
    } finally {
      setLoading(false);
    }
  };

  const handleInputChange = (e) => {
    const { name, value } = e.target;
    setUser(prev => ({
      ...prev,
      [name]: value
    }));
    
    // Clear error for this field when user starts typing
    if (errors[name]) {
      setErrors(prev => ({
        ...prev,
        [name]: ''
      }));
    }
  };

  const validateForm = () => {
    const newErrors = {};

    if (!user.firstName.trim()) {
      newErrors.firstName = 'First name is required';
    }

    if (!user.lastName.trim()) {
      newErrors.lastName = 'Last name is required';
    }

    if (!user.email.trim()) {
      newErrors.email = 'Email is required';
    } else if (!/\S+@\S+\.\S+/.test(user.email)) {
      newErrors.email = 'Email is invalid';
    }

    setErrors(newErrors);
    return Object.keys(newErrors).length === 0;
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    
    if (!validateForm()) {
      return;
    }

    try {
      setLoading(true);
      
      if (isEdit) {
        await userService.updateUser(id, user);
        setMessage('User updated successfully!');
      } else {
        await userService.createUser(user);
        setMessage('User created successfully!');
      }
      
      // Navigate back to user list after 1 second
      setTimeout(() => {
        navigate('/users');
      }, 1000);
      
    } catch (err) {
      if (err.response && err.response.data) {
        // Handle validation errors from backend
        if (typeof err.response.data === 'object') {
          setErrors(err.response.data);
        } else {
          setErrors({ general: err.response.data.message || 'An error occurred' });
        }
      } else {
        setErrors({ general: 'Failed to save user. Please try again.' });
      }
      console.error('Error saving user:', err);
    } finally {
      setLoading(false);
    }
  };

  const handleCancel = () => {
    navigate('/users');
  };

  if (loading && isEdit && !user.firstName) {
    return (
      <div className="container">
        <h2>Loading...</h2>
      </div>
    );
  }

  return (
    <div className="container">
      <h2>{isEdit ? 'Edit User' : 'Add New User'}</h2>

      {message && (
        <div className="message">{message}</div>
      )}

      {errors.general && (
        <div className="error">{errors.general}</div>
      )}

      <form onSubmit={handleSubmit}>
        <div className="form-group">
          <label htmlFor="firstName">First Name *</label>
          <input
            type="text"
            id="firstName"
            name="firstName"
            value={user.firstName}
            onChange={handleInputChange}
            placeholder="Enter first name"
            required
          />
          {errors.firstName && <div className="error">{errors.firstName}</div>}
        </div>

        <div className="form-group">
          <label htmlFor="lastName">Last Name *</label>
          <input
            type="text"
            id="lastName"
            name="lastName"
            value={user.lastName}
            onChange={handleInputChange}
            placeholder="Enter last name"
            required
          />
          {errors.lastName && <div className="error">{errors.lastName}</div>}
        </div>

        <div className="form-group">
          <label htmlFor="email">Email *</label>
          <input
            type="email"
            id="email"
            name="email"
            value={user.email}
            onChange={handleInputChange}
            placeholder="Enter email address"
            required
          />
          {errors.email && <div className="error">{errors.email}</div>}
        </div>

        <div className="form-group">
          <label htmlFor="phone">Phone</label>
          <input
            type="text"
            id="phone"
            name="phone"
            value={user.phone}
            onChange={handleInputChange}
            placeholder="Enter phone number"
          />
          {errors.phone && <div className="error">{errors.phone}</div>}
        </div>

        <div style={{ marginTop: '20px' }}>
          <button 
            type="submit" 
            className="btn"
            disabled={loading}
          >
            {loading ? 'Saving...' : (isEdit ? 'Update User' : 'Create User')}
          </button>
          <button 
            type="button" 
            className="btn" 
            onClick={handleCancel}
            style={{ marginLeft: '10px', backgroundColor: '#6c757d' }}
          >
            Cancel
          </button>
        </div>
      </form>
    </div>
  );
};

export default UserForm;